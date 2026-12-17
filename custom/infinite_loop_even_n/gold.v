module _gold (
    input  wire clock,
    input  wire reset,
    input  wire start_port,

    input  wire [31:0] b,
    input  wire [31:0] n,

    output wire done_port,
    output wire [31:0] return_port,

	// Memory interface
    input  wire [127:0] M_Rdata_ram,
    input  wire [3:0]   M_DataRdy,

    input  wire [3:0]   Min_oe_ram,
    input  wire [3:0]   Min_we_ram,
    input  wire [127:0] Min_addr_ram,
    input  wire [127:0] Min_Wdata_ram,
    input  wire [23:0]  Min_data_ram_size,

    output wire [3:0]   Mout_oe_ram,
    output wire [3:0]   Mout_we_ram,
    output wire [127:0] Mout_addr_ram,
    output wire [127:0] Mout_Wdata_ram,
    output wire [23:0]  Mout_data_ram_size
);

    localparam IDLE       = 3'd0;
    localparam READ       = 3'd1;
    localparam WAIT_READ  = 3'd2;
    localparam WRITE      = 3'd3;
    localparam WAIT_WRITE = 3'd4;
    localparam DONE       = 3'd5;

    reg [2:0]  state    = IDLE;
    reg [31:0] i        = 32'd0;
    reg [31:0] rd_val   = 32'd0;

    // ---------------- read helper ----------------
    wire        read_start = (state == READ);
    wire        read_done;
    wire [31:0] read_ret;

    wire [3:0]   rd_oe, rd_we;
    wire [127:0] rd_addr, rd_wdata;
    wire [23:0]  rd_size;

    mri_read_int read_helper (
        .clock(clock), .reset(reset),
        .start_port(read_start),
        .base(b), .index(i),
        .M_Rdata_ram(M_Rdata_ram), .M_DataRdy(M_DataRdy),
        .done_port(read_done), .return_port(read_ret),
        .Mout_oe_ram(rd_oe), .Mout_we_ram(rd_we),
        .Mout_addr_ram(rd_addr), .Mout_Wdata_ram(rd_wdata),
        .Mout_data_ram_size(rd_size)
    );

    // ---------------- write helper ----------------
    wire        write_start = (state == WRITE);
    wire        write_done;
    wire [31:0] write_value = rd_val + 32'd1;

    wire [3:0]   wr_oe, wr_we;
    wire [127:0] wr_addr, wr_wdata;
    wire [23:0]  wr_size;

    mwi__write_int write_helper (
        .clock(clock), .reset(reset),
        .start_port(write_start),
        .base(b), .index(i), .value(write_value),
        .done_port(write_done),
        .M_Rdata_ram(M_Rdata_ram), .M_DataRdy(M_DataRdy),
        .Min_oe_ram(Min_oe_ram), .Min_we_ram(Min_we_ram),
        .Min_addr_ram(Min_addr_ram), .Min_Wdata_ram(Min_Wdata_ram),
        .Min_data_ram_size(Min_data_ram_size),
        .Mout_oe_ram(wr_oe), .Mout_we_ram(wr_we),
        .Mout_addr_ram(wr_addr), .Mout_Wdata_ram(wr_wdata),
        .Mout_data_ram_size(wr_size)
    );

    // ---------------- memory port arbitration ----------------
    // one memory port, two helpers: the FSM state picks the owner
    wire sel_rd = (state == READ) || (state == WAIT_READ);

    assign Mout_oe_ram        = sel_rd ? rd_oe    : wr_oe;
    assign Mout_we_ram        = sel_rd ? rd_we    : wr_we;
    assign Mout_addr_ram      = sel_rd ? rd_addr  : wr_addr;
    assign Mout_Wdata_ram     = sel_rd ? rd_wdata : wr_wdata;
    assign Mout_data_ram_size = sel_rd ? rd_size  : wr_size;

    // ---------------- loop controller ----------------
    always @(posedge clock) begin
        if (reset == 1'b0) begin
            state    <= IDLE;
            i        <= 32'd0;
            rd_val   <= 32'd0;
        end else begin
            case (state)
                IDLE: if (start_port) begin
                    i        <= 32'd0;
                    state    <= (n == 32'd0) ? DONE : READ;
                end

                READ:      state <= WAIT_READ;

                WAIT_READ: if (read_done) begin
                    rd_val <= read_ret;      // t = b[i]
                    state  <= WRITE;
                end

                WRITE:     state <= WAIT_WRITE;

                WAIT_WRITE: if (write_done) begin   // b[i] = t + 1
                    // infinite loop when n is even
                    if (i == n - 32'd1)
                        state <= DONE;
                    else begin
                        i     <= i + 32'd2;
                        state <= READ;
                    end
                end

                DONE:      state <= IDLE;
                default:   state <= IDLE;
            endcase
        end
    end

    assign return_port = 32'd1;
    assign done_port   = (state == DONE);

endmodule
