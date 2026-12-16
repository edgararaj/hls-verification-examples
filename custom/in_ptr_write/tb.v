module tb(
    input clock,
    input start,
);

  reg reset = 1'b0;
  always @(posedge clock) reset <= 1'b1;

  wire done_g, done_r;
  wire [31:0] ret_g, ret_r;

  wire [3:0] we_d, we_g;
  wire [127:0] wd_d, wd_g;

  reg [127:0] final_wd_g = 128'b0;
  reg [127:0] final_wd_d = 128'b0;

  _spec spec (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_g),
    .return_port(ret_g),

    .M_Rdata_ram(128'b0),
    .M_DataRdy(4'b0000),

    .Min_oe_ram(4'b0),
    .Min_we_ram(4'b0),
    .Min_addr_ram(128'b0),
    .Min_Wdata_ram(128'b0),
    .Min_data_ram_size(24'b0),

    .Mout_we_ram(we_g),
    .Mout_Wdata_ram(wd_g)
  );

  _gold gold (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_r),
    .return_port(ret_r),
    .Mout_we_ram(we_d),
    .Mout_Wdata_ram(wd_d)
  );

  integer i;

  always @(posedge clock) begin
      for (i = 0; i < 4; i = i + 1) begin
          if (we_g[i])
              final_wd_g[i*32 +: 32] <= wd_g[i*32 +: 32];

          if (we_d[i])
              final_wd_d[i*32 +: 32] <= wd_d[i*32 +: 32];
      end
  end

  always @(posedge clock) begin
    if (done_g && done_r) begin
        assert(final_wd_g == final_wd_d);
        assert(ret_g == ret_r);
    end
  end

endmodule

