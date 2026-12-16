module tb(
    input clock,
    input start,
    input [31:0] n
);

  reg reset = 1'b0;
  always @(posedge clock) reset <= 1'b1;

  wire done_g, done_r;
  wire [31:0] ret_g, ret_r;

  always @(posedge clock) begin
	  assume($stable(n));
  end

  _spec spec (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_g),
    .n(n),
    .return_port(ret_g)
  );

  _gold gold (
    .clock(clock),
    .reset(reset),
    .start_port(start),
    .done_port(done_r),
    .n(n),
    .return_port(ret_r)
  );

  always @(*) begin
    if (done_g && done_r)
      assert(ret_g == ret_r);
  end

endmodule

