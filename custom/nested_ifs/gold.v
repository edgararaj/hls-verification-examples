module _gold (
  input  wire        clock, reset, start_port,
  output wire        done_port,
  input  wire [31:0] c1, c2, a, b, c, d,
  output wire [31:0] return_port
);
  reg [31:0] t1 = 32'd0;
  always @(*) begin
      if (c1 != 32'd0) begin
        if (c2 != 32'd0) t1  <= a + b;   // t1 = a + b
        else             t1  <= c * d;   // t1 = c * d
      end else           t1  <= c * d;   // t1 = c * d
  end

  assign done_port   = 1'b1;
  assign return_port = t1;
endmodule

