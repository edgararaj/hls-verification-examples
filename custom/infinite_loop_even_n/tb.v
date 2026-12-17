module tb(
    input clock,
    input start,
    input wire [31:0] b,
    input wire [31:0] n
);

  reg reset = 1'b0;
  always @(posedge clock) reset <= 1'b1;

  wire done_g, done_r;
  wire [31:0] ret_g, ret_r;

  wire [3:0] we_d, we_g;
  wire [127:0] wd_d, wd_g;
  wire [127:0] ad_g, ad_d;

  always @(posedge clock) begin
    assume($stable(b));
	  assume($stable(n));
    assume(n == 2);
  end

  _spec spec (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_g),
    .return_port(ret_g),

    .b(b),
    .n(n),

    .M_Rdata_ram(128'b0),
    .M_DataRdy(4'b0000),

    .Min_oe_ram(4'b0),
    .Min_we_ram(4'b0),
    .Min_addr_ram(128'b0),
    .Min_Wdata_ram(128'b0),
    .Min_data_ram_size(24'b0),

    .Mout_we_ram(we_g),
    .Mout_Wdata_ram(wd_g),
    .Mout_addr_ram(ad_g)
  );

  _gold gold (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_r),
    .return_port(ret_r),

    .b(b),
    .n(n),

    .M_Rdata_ram(128'b0),
    .M_DataRdy(4'b0000),

    .Min_oe_ram(4'b0),
    .Min_we_ram(4'b0),
    .Min_addr_ram(128'b0),
    .Min_Wdata_ram(128'b0),
    .Min_data_ram_size(24'b0),

    .Mout_we_ram(we_d),
    .Mout_Wdata_ram(wd_d),
    .Mout_addr_ram(ad_d)
  );

  // Memory Checker: Checks if there is any address in which both memory values differ.

  (* anyconst *) reg [31:0] chk_addr; // symbolic address to observe (constant for the whole run)

  reg [31:0] mem_g = 0, mem_d = 0;

  integer i;
  always @(posedge clock) begin
    for (i = 0; i < 4; i = i + 1) begin
      if (we_g[i] && ad_g[i*32 +: 32] == chk_addr) begin
        mem_g <= wd_g[i*32 +: 32];
      end
      if (we_d[i] && ad_d[i*32 +: 32] == chk_addr) begin
        mem_d <= wd_d[i*32 +: 32];
      end
    end
  end

  always @(posedge clock) begin
    cover(done_r);
    cover(done_g);
    if (done_g && done_r) begin
      assert(mem_g == mem_d);
      assert(ret_g == ret_r);
    end
  end

endmodule

