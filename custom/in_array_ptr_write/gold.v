module _gold (
    input wire clock,
    input wire reset,
    input wire start_port,

    input wire [31:0] b,
    input wire [31:0] n,

    output wire done_port,
    output wire [31:0] return_port,

	// Memory interface
    input wire [127:0] M_Rdata_ram,
    input wire [3:0] M_DataRdy,

    input wire [3:0] Min_oe_ram,
    input wire [3:0] Min_we_ram,
    input wire [127:0] Min_addr_ram,
    input wire [127:0] Min_Wdata_ram,
    input wire [23:0] Min_data_ram_size,

    output wire [3:0] Mout_oe_ram,
    output wire [3:0] Mout_we_ram,
    output wire [127:0] Mout_addr_ram,
    output wire [127:0] Mout_Wdata_ram,
    output wire [23:0] Mout_data_ram_size
);

    localparam IDLE       = 2'd0;
    localparam WRITE      = 2'd1;
    localparam WAIT_WRITE = 2'd2;
    localparam DONE       = 2'd3;

    reg [1:0] state = IDLE;

    reg [31:0] i        = 32'd0;

    // Memory write helper interface
    wire write_start;
    wire write_done;
    wire [31:0] write_value;

    assign write_start = (state == WRITE);
    assign write_value = i + 32'd1;

    // Bambu-generated memory write module
    mwi__write_int write_helper (
        .clock(clock),
        .reset(reset),
        .start_port(write_start),

        .base(b),
        .index(i),
        .value(write_value),

        .done_port(write_done),

        .M_Rdata_ram(M_Rdata_ram),
        .M_DataRdy(M_DataRdy),

        .Min_oe_ram(Min_oe_ram),
        .Min_we_ram(Min_we_ram),
        .Min_addr_ram(Min_addr_ram),
        .Min_Wdata_ram(Min_Wdata_ram),
        .Min_data_ram_size(Min_data_ram_size),

        .Mout_oe_ram(Mout_oe_ram),
        .Mout_we_ram(Mout_we_ram),
        .Mout_addr_ram(Mout_addr_ram),
        .Mout_Wdata_ram(Mout_Wdata_ram),
        .Mout_data_ram_size(Mout_data_ram_size)
    );

    // Loop controller
    always @(posedge clock) begin
        if (reset == 1'b0) begin
            state    <= IDLE;
            i        <= 32'd0;
        end
        else begin
            case (state)

                IDLE: begin
                    if (start_port) begin
                        i        <= 32'd0;

                        if (n == 32'd0)
                            state <= DONE;
                        else
                            state <= WRITE;
                    end
                end

                WRITE: begin
                    state <= WAIT_WRITE;
                end

                WAIT_WRITE: begin
                    if (write_done) begin
                        if (i >= n - 32'd1) begin
                            state <= DONE;
                        end
                        else begin
                            i     <= i + 32'd1;
                            state <= WRITE;
                        end
                    end
                end

                DONE: begin
                    state <= IDLE;
                end

                default: begin
                    state <= IDLE;
                end

            endcase
        end
    end

    // C function return value
    assign return_port = 32'd1;

    assign done_port = (state == DONE);

endmodule

