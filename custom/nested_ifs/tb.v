module tb(input clock, input start, input [31:0] c1, c2, a, b, c, d);

  reg reset = 1'b0;

  always @(posedge clock) reset <= 1'b1;

  wire done_g, done_r;
  wire [31:0] ret_g, ret_r;

  always @(posedge clock) begin
	  assume($stable(c1));
	  assume($stable(c2));
	  assume($stable(a));
	  assume($stable(b));
	  assume($stable(c));
	  assume($stable(d));
  end

  _spec spec (.clock(clock), .reset(reset), .start_port(start),
                  .c1(c1), .c2(c2), .a(a), .b(b), .c(c), .d(d),
                  .done_port(done_g), .return_port(ret_g));
  _gold gold (.clock(clock), .reset(reset), .start_port(start),
                  .c1(c1), .c2(c2), .a(a), .b(b), .c(c), .d(d),
                  .done_port(done_r), .return_port(ret_r));

  always @(*) begin
    if (done_g && done_r)
      assert(ret_g == ret_r);
  end

endmodule

