//------------------------------------------------------------------------------
// shift64RightJamming
//------------------------------------------------------------------------------
module shift64RightJamming_gold (
    input  wire        [63:0] a,
    input  wire signed [31:0] count,
    output reg         [63:0] z
);

    always @* begin
        if (count == 0) begin
            z = a;
        end
        else if (count < 64) begin
            z = (a >> count) | ((a << ((-count) & 63)) != 0);
        end
        else begin
            z = (a != 0);
        end
    end

endmodule


//------------------------------------------------------------------------------
// packFloat64
//------------------------------------------------------------------------------
module packFloat64_gold (
    input  wire               zSign,
    input  wire signed [31:0] zExp,
    input  wire        [63:0] zSig,
    output wire        [63:0] result
);

    assign result = ({63'd0, zSign} << 63) + ({32'd0, zExp} << 52) + zSig;

endmodule


//------------------------------------------------------------------------------
// roundAndPackFloat64
//------------------------------------------------------------------------------
module roundAndPackFloat64_gold (
	input wire clock,
	input wire reset,
	input wire start_port,
    input  wire               zSign,
    input  wire signed [31:0] zExp_in,
    input  wire        [63:0] zSig_in,

    output wire        done_port,
    output wire        [63:0] return_port
);

    localparam float_round_nearest_even = 0;
    localparam float_round_to_zero      = 1;
    localparam float_round_up           = 2;
    localparam float_round_down         = 3;

    reg signed [31:0] zExp;
    reg        [63:0] zSig, sum;
    reg signed [31:0] roundingMode;
    reg               roundNearestEven;
    reg signed [31:0] roundIncrement, roundBits;
    reg               overflow, subnormal;

    wire [63:0] shiftedSig, infinity, packed_;

    shift64RightJamming_gold u_shift (
        .a     (zSig_in),
        .count (-zExp_in),
        .z     (shiftedSig)
    );

    packFloat64_gold u_packInfinity (
        .zSign  (zSign),
        .zExp   (32'sh7FF),
        .zSig   (64'd0),
        .result (infinity)
    );

    packFloat64_gold u_packResult (
        .zSign  (zSign),
        .zExp   (zExp),
        .zSig   (zSig),
        .result (packed_)
    );

    always @* begin
        zExp = zExp_in;
        zSig = zSig_in;

        roundingMode = float_round_nearest_even;
        roundNearestEven = (roundingMode == float_round_nearest_even);
        roundIncrement = 'h200;

        if (!roundNearestEven) begin
            if (roundingMode == float_round_to_zero) begin
                roundIncrement = 0;
            end
            else begin
                roundIncrement = 'h3FF;
                if (zSign) begin
                    if (roundingMode == float_round_up)
                        roundIncrement = 0;
                end
                else begin
                    if (roundingMode == float_round_down)
                        roundIncrement = 0;
                end
            end
        end

        roundBits = zSig & 'h3FF;
        sum = zSig + roundIncrement;

        overflow  = (zExp_in[15:0] >= 16'h7FD) &&
                    ((zExp_in > 32'sh7FD) || ((zExp_in == 32'sh7FD) && sum[63]));
        subnormal = (zExp_in[15:0] >= 16'h7FD) && (zExp_in < 0);

        if (subnormal) begin
            zSig = shiftedSig;
            zExp = 0;
            roundBits = zSig & 'h3FF;
        end

        zSig = (zSig + roundIncrement) >> 10;
        zSig = zSig & ~(((roundBits ^ 'h200) == 0) & roundNearestEven);
        if (zSig == 0)
            zExp = 0;
    end

	assign done_port = 1;
    assign return_port = overflow ? infinity - (roundIncrement == 0) : packed_;
endmodule


//------------------------------------------------------------------------------
// extract helpers
//------------------------------------------------------------------------------
module extractFloat64Frac_gold (
    input  wire [63:0] a,
    output wire [63:0] z
);
    assign z = a & 64'h000FFFFFFFFFFFFF;
endmodule


module extractFloat64Exp_gold (
    input  wire        [63:0] a,
    output wire signed [31:0] z
);
    assign z = {21'd0, a[62:52]};
endmodule


module extractFloat64Sign_gold (
    input  wire [63:0] a,
    output wire        z
);
    assign z = a[63];
endmodule


//------------------------------------------------------------------------------
// countLeadingZeros64
//------------------------------------------------------------------------------
module countLeadingZeros64_gold (
    input  wire        [63:0] a,
    output reg  signed [31:0] count
);
    integer i;
    reg     found;

    always @* begin
        count = 64;
        found = 1'b0;
        for (i = 63; i >= 0; i = i - 1) begin
            if (!found && a[i]) begin
                count = 63 - i;
                found = 1'b1;
            end
        end
    end
endmodule


//------------------------------------------------------------------------------
// propagateFloat64NaN  (SoftFloat 2b / CHStone semantics)
//------------------------------------------------------------------------------
module propagateFloat64NaN_gold (
    input  wire [63:0] a,
    input  wire [63:0] b,
    output reg  [63:0] result
);
    reg aIsNaN, aIsSignalingNaN, bIsNaN, bIsSignalingNaN;
    reg [63:0] aq, bq;

    always @* begin
        aIsNaN          = (a[62:52] == 11'h7FF) && (a[51:0] != 0);
        aIsSignalingNaN = (a[62:51] == 12'hFFE) && (a[50:0] != 0);
        bIsNaN          = (b[62:52] == 11'h7FF) && (b[51:0] != 0);
        bIsSignalingNaN = (b[62:51] == 12'hFFE) && (b[50:0] != 0);
        aq = a | 64'h0008000000000000;
        bq = b | 64'h0008000000000000;
        result = bIsSignalingNaN ? bq :
                 aIsSignalingNaN ? aq :
                 bIsNaN          ? bq : aq;
    end
endmodule


//------------------------------------------------------------------------------
// normalizeRoundAndPackFloat64
//------------------------------------------------------------------------------
module normalizeRoundAndPackFloat64_gold (
    input  wire               clock,
    input  wire               reset,
    input  wire               start_port,
    input  wire               zSign,
    input  wire signed [31:0] zExp,
    input  wire        [63:0] zSig,

    output wire               done_port,
    output wire        [63:0] return_port
);
    wire signed [31:0] clz;
    wire signed [31:0] shiftCount = clz - 1;

    countLeadingZeros64_gold u_clz (
        .a     (zSig),
        .count (clz)
    );

    roundAndPackFloat64_gold u_round (
        .clock       (clock),
        .reset       (reset),
        .start_port  (start_port),
        .zSign       (zSign),
        .zExp_in     (zExp - shiftCount),
        .zSig_in     (zSig << shiftCount),
        .done_port   (done_port),
        .return_port (return_port)
    );
endmodule


//------------------------------------------------------------------------------
// addFloat64Sigs
//------------------------------------------------------------------------------
module addFloat64Sigs_gold (
    input  wire        clock,
    input  wire        reset,
    input  wire        start_port,
    input  wire [63:0] a,
    input  wire [63:0] b,
    input  wire        zSign,

    output wire        done_port,
    output wire [63:0] return_port
);
    wire [63:0]        aFrac, bFrac;
    wire signed [31:0] aExp, bExp;

    extractFloat64Frac_gold u_aFrac (.a(a), .z(aFrac));
    extractFloat64Exp_gold  u_aExp  (.a(a), .z(aExp));
    extractFloat64Frac_gold u_bFrac (.a(b), .z(bFrac));
    extractFloat64Exp_gold  u_bExp  (.a(b), .z(bExp));

    wire signed [31:0] expDiff = aExp - bExp;
    wire [63:0]        aSig0   = aFrac << 9;
    wire [63:0]        bSig0   = bFrac << 9;

    // shift of bSig (expDiff > 0)
    wire [63:0]        bShiftIn = bSig0 | ((bExp != 0) ? 64'h2000000000000000 : 64'd0);
    wire signed [31:0] bShiftCnt = (bExp == 0) ? (expDiff - 1) : expDiff;
    wire [63:0]        bShifted;

    shift64RightJamming_gold u_shB (
        .a(bShiftIn), .count(bShiftCnt), .z(bShifted)
    );

    // shift of aSig (expDiff < 0)
    wire [63:0]        aShiftIn = aSig0 | ((aExp != 0) ? 64'h2000000000000000 : 64'd0);
    wire signed [31:0] aShiftCnt = (aExp == 0) ? (-expDiff - 1) : (-expDiff);
    wire [63:0]        aShifted;

    shift64RightJamming_gold u_shA (
        .a(aShiftIn), .count(aShiftCnt), .z(aShifted)
    );

    // helpers for early returns
    wire [63:0] nanResult, infinity, zeroSum;

    propagateFloat64NaN_gold u_nan (.a(a), .b(b), .result(nanResult));

    packFloat64_gold u_packInf (
        .zSign(zSign), .zExp(32'sh7FF), .zSig(64'd0), .result(infinity)
    );

    packFloat64_gold u_packZero (
        .zSign(zSign), .zExp(32'sd0), .zSig((aSig0 + bSig0) >> 9), .result(zeroSum)
    );

    reg                early;
    reg         [63:0] earlyVal;
    reg  signed [31:0] zExp, rExp;
    reg         [63:0] aSig, bSig, zSig, rSig;

    always @* begin
        early    = 1'b0;
        earlyVal = 64'd0;
        aSig     = aSig0;
        bSig     = bSig0;
        zExp     = 0;
        zSig     = 0;
        rExp     = 0;
        rSig     = 0;

        if (0 < expDiff) begin
            if (aExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = (aSig0 != 0) ? nanResult : a;
            end
            else begin
                bSig = bShifted;
                zExp = aExp;
            end
        end
        else if (expDiff < 0) begin
            if (bExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = (bSig0 != 0) ? nanResult : infinity;
            end
            else begin
                aSig = aShifted;
                zExp = bExp;
            end
        end
        else begin
            if (aExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = ((aSig0 | bSig0) != 0) ? nanResult : a;
            end
            else if (aExp == 0) begin
                early    = 1'b1;
                earlyVal = zeroSum;
            end
            else begin
                zSig = 64'h4000000000000000 + aSig0 + bSig0;
                zExp = aExp;
                rSig = zSig;
                rExp = zExp;
            end
        end

        if (!early && expDiff != 0) begin
            aSig = aSig | 64'h2000000000000000;
            zSig = (aSig + bSig) << 1;
            zExp = zExp - 1;
            if (zSig[63]) begin
                zSig = aSig + bSig;
                zExp = zExp + 1;
            end
            rSig = zSig;
            rExp = zExp;
        end
    end

    wire        rp_done;
    wire [63:0] rp_result;

    roundAndPackFloat64_gold u_round (
        .clock       (clock),
        .reset       (reset),
        .start_port  (start_port),
        .zSign       (zSign),
        .zExp_in     (rExp),
        .zSig_in     (rSig),
        .done_port   (rp_done),
        .return_port (rp_result)
    );

    assign done_port   = early ? 1'b1 : rp_done;
    assign return_port = early ? earlyVal : rp_result;
endmodule


//------------------------------------------------------------------------------
// subFloat64Sigs
//------------------------------------------------------------------------------
module subFloat64Sigs_gold (
    input  wire        clock,
    input  wire        reset,
    input  wire        start_port,
    input  wire [63:0] a,
    input  wire [63:0] b,
    input  wire        zSign,

    output wire        done_port,
    output wire [63:0] return_port
);
    localparam float_round_down = 3;
    localparam signed [31:0] roundingMode = 0;   // nearest even, as in roundAndPack gold
    localparam [63:0] float64_default_nan = 64'h7FFFFFFFFFFFFFFF;

    wire [63:0]        aFrac, bFrac;
    wire signed [31:0] aExp, bExp;

    extractFloat64Frac_gold u_aFrac (.a(a), .z(aFrac));
    extractFloat64Exp_gold  u_aExp  (.a(a), .z(aExp));
    extractFloat64Frac_gold u_bFrac (.a(b), .z(bFrac));
    extractFloat64Exp_gold  u_bExp  (.a(b), .z(bExp));

    wire signed [31:0] expDiff = aExp - bExp;
    wire [63:0]        aSig0   = aFrac << 10;
    wire [63:0]        bSig0   = bFrac << 10;

    // aExpBigger: shift bSig
    wire [63:0]        bShiftIn  = bSig0 | ((bExp != 0) ? 64'h4000000000000000 : 64'd0);
    wire signed [31:0] bShiftCnt = (bExp == 0) ? (expDiff - 1) : expDiff;
    wire [63:0]        bShifted;

    shift64RightJamming_gold u_shB (
        .a(bShiftIn), .count(bShiftCnt), .z(bShifted)
    );

    // bExpBigger: shift aSig
    wire [63:0]        aShiftIn  = aSig0 | ((aExp != 0) ? 64'h4000000000000000 : 64'd0);
    wire signed [31:0] aShiftCnt = (aExp == 0) ? (-expDiff - 1) : (-expDiff);
    wire [63:0]        aShifted;

    shift64RightJamming_gold u_shA (
        .a(aShiftIn), .count(aShiftCnt), .z(aShifted)
    );

    // helpers
    wire [63:0] nanResult, infinityNeg, zeroResult;

    propagateFloat64NaN_gold u_nan (.a(a), .b(b), .result(nanResult));

    packFloat64_gold u_packInfNeg (
        .zSign(~zSign), .zExp(32'sh7FF), .zSig(64'd0), .result(infinityNeg)
    );

    packFloat64_gold u_packZero (
        .zSign(roundingMode == float_round_down), .zExp(32'sd0), .zSig(64'd0),
        .result(zeroResult)
    );

    reg                early;
    reg         [63:0] earlyVal;
    reg                nSign;
    reg  signed [31:0] nExp;
    reg         [63:0] nSig;

    always @* begin
        early    = 1'b0;
        earlyVal = 64'd0;
        nSign    = zSign;
        nExp     = 0;
        nSig     = 0;

        if (0 < expDiff) begin                       // aExpBigger
            if (aExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = (aSig0 != 0) ? nanResult : a;
            end
            else begin
                nSig = (aSig0 | 64'h4000000000000000) - bShifted;
                nExp = aExp - 1;
            end
        end
        else if (expDiff < 0) begin                  // bExpBigger
            if (bExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = (bSig0 != 0) ? nanResult : infinityNeg;
            end
            else begin
                nSig  = (bSig0 | 64'h4000000000000000) - aShifted;
                nExp  = bExp - 1;
                nSign = ~zSign;
            end
        end
        else begin                                   // equal exponents
            if (aExp == 32'sh7FF) begin
                early    = 1'b1;
                earlyVal = ((aSig0 | bSig0) != 0) ? nanResult : float64_default_nan;
            end
            else if (bSig0 < aSig0) begin            // aBigger
                nSig = aSig0 - bSig0;
                nExp = ((aExp == 0) ? 32'sd1 : aExp) - 1;
            end
            else if (aSig0 < bSig0) begin            // bBigger
                nSig  = bSig0 - aSig0;
                nExp  = ((aExp == 0) ? 32'sd1 : bExp) - 1;
                nSign = ~zSign;
            end
            else begin
                early    = 1'b1;
                earlyVal = zeroResult;
            end
        end
    end

    wire        nrp_done;
    wire [63:0] nrp_result;

    normalizeRoundAndPackFloat64_gold u_norm (
        .clock       (clock),
        .reset       (reset),
        .start_port  (start_port),
        .zSign       (nSign),
        .zExp        (nExp),
        .zSig        (nSig),
        .done_port   (nrp_done),
        .return_port (nrp_result)
    );

    assign done_port   = early ? 1'b1 : nrp_done;
    assign return_port = early ? earlyVal : nrp_result;
endmodule


//------------------------------------------------------------------------------
// float64_add
//------------------------------------------------------------------------------
module float64_add_gold (
    input  wire        clock,
    input  wire        reset,
    input  wire        start_port,
    input  wire [63:0] a,
    input  wire [63:0] b,

    output wire        done_port,
    output wire [63:0] return_port
);
    wire aSign, bSign;

    extractFloat64Sign_gold u_aSign (.a(a), .z(aSign));
    extractFloat64Sign_gold u_bSign (.a(b), .z(bSign));

    wire        add_done, sub_done;
    wire [63:0] add_result, sub_result;

    addFloat64Sigs_gold u_add (
        .clock(clock), .reset(reset), .start_port(start_port),
        .a(a), .b(b), .zSign(aSign),
        .done_port(add_done), .return_port(add_result)
    );

    subFloat64Sigs_gold u_sub (
        .clock(clock), .reset(reset), .start_port(start_port),
        .a(a), .b(b), .zSign(aSign),
        .done_port(sub_done), .return_port(sub_result)
    );

    assign done_port   = (aSign == bSign) ? add_done   : sub_done;
    assign return_port = (aSign == bSign) ? add_result : sub_result;
endmodule