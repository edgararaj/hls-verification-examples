module tb (
    input clock,
    input start,

    input  zSign,
    input  [63:0] a,
    input  [63:0] b,
);

    reg reset = 1'b0;

    always @(posedge clock)
        reset <= 1'b1;

    wire done_d, done_g;
    wire busy_g, accept_g;

    wire [3:0] oe_d, oe_g;
    wire [3:0] we_d, we_g;

    wire [127:0] addr_d, addr_g;
    wire [255:0] wd_d, wd_g;

    wire [27:0] sz_d, sz_g;

    wire [63:0] result_d, result_g;
    wire [7:0] flags_d, flags_g;

    // Input constraints
    always @(posedge clock) begin
        assume($stable(zSign));
        assume($stable(a));
        assume($stable(b));
    end

    // DUT
    float64_add dut (
        .clock(clock),
        .reset(reset),
        .start_port(start),

        .a(a),
        .b(b),

        .done_port(done_d),
        .return_port(result_d)
    );

    // GOLD
    float64_add_gold gold (
        .clock(clock),
        .reset(reset),
        .start_port(start),

        .a(a),
        .b(b),

        .done_port(done_g),
        .return_port(result_g),
    );

    // Equivalence checks
    always @(*) begin
        if (done_d && done_g) begin
			assert(result_d == result_g);
		end
    end

endmodule

