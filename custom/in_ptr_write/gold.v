module _gold (
    input  wire         clock,
    input  wire         reset,
    input  wire         start_port,
    output wire         done_port,
    output wire [3:0]   Mout_we_ram,
    output wire [127:0] Mout_Wdata_ram,
    output wire [31:0]  return_port,
);

  assign Mout_we_ram = 4'b0001;
  assign Mout_Wdata_ram = 128'd1;

  assign done_port   = 1'b1;
  assign return_port = 16'd2;
endmodule

