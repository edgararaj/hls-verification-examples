// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-17T13:00:55
// Bambu executed with: /tmp/.mount_bambu-JRPaS5/usr/bin/bambu --top-fname=float64_add --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/CHStone/dfadd/softfloat.c 
// 
// Send any bug to: panda-info@polimi.it
// ************************************************************************
// The following text holds for all the components tagged with PANDA_LGPLv3.
// They are all part of the BAMBU/PANDA IP LIBRARY.
// This library is free software; you can redistribute it and/or
// modify it under the terms of the GNU Lesser General Public
// License as published by the Free Software Foundation; either
// version 3 of the License, or (at your option) any later version.
// 
// This library is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
// Lesser General Public License for more details.
// 
// You should have received a copy of the GNU Lesser General Public
// License along with the PandA framework; see the files COPYING.LIB
// If not, see <http://www.gnu.org/licenses/>.
// ************************************************************************


`ifdef __ICARUS__
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VERILATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef MODEL_TECH
  `define _SIM_HAVE_CLOG2
`endif
`ifdef VCS
  `define _SIM_HAVE_CLOG2
`endif
`ifdef NCVERILOG
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_SIMULATOR
  `define _SIM_HAVE_CLOG2
`endif
`ifdef XILINX_ISIM
  `define _SIM_HAVE_CLOG2
`endif

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>, Christian Pilato <christian.pilato@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module constant_value(out1);
  parameter BITSIZE_out1=1,
    value=1'b0;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = value;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module register_SE(clock,
  reset,
  in1,
  wenable,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input wenable;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock)
    if (wenable)
      reg_out1 <= in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module register_STD(clock,
  reset,
  in1,
  wenable,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input [BITSIZE_in1-1:0] in1;
  input wenable;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  reg [BITSIZE_out1-1:0] reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock)
    reg_out1 <= in1;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ARRAY_1D_STD_DISTRAM_NN_SDS(clock,
  reset,
  in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  out1,
  sel_LOAD,
  sel_STORE,
  S_oe_ram,
  S_we_ram,
  S_addr_ram,
  S_Wdata_ram,
  Sin_Rdata_ram,
  Sout_Rdata_ram,
  S_data_ram_size,
  Sin_DataRdy,
  Sout_DataRdy,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_S_oe_ram=1, PORTSIZE_S_oe_ram=2,
    BITSIZE_S_we_ram=1, PORTSIZE_S_we_ram=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_S_addr_ram=1, PORTSIZE_S_addr_ram=2,
    BITSIZE_S_Wdata_ram=8, PORTSIZE_S_Wdata_ram=2,
    BITSIZE_Sin_Rdata_ram=8, PORTSIZE_Sin_Rdata_ram=2,
    BITSIZE_Sout_Rdata_ram=8, PORTSIZE_Sout_Rdata_ram=2,
    BITSIZE_S_data_ram_size=1, PORTSIZE_S_data_ram_size=2,
    BITSIZE_Sin_DataRdy=1, PORTSIZE_Sin_DataRdy=2,
    BITSIZE_Sout_DataRdy=1, PORTSIZE_Sout_DataRdy=2,
    MEMORY_INIT_file="array.mem",
    n_elements=1,
    data_size=32,
    address_space_begin=0,
    address_space_rangesize=4,
    BUS_PIPELINED=1,
    PRIVATE_MEMORY=0,
    READ_ONLY_MEMORY=0,
    USE_SPARSE_MEMORY=1,
    ALIGNMENT=32,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input clock;
  input reset;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_S_oe_ram-1:0] S_oe_ram;
  input [PORTSIZE_S_we_ram-1:0] S_we_ram;
  input [(PORTSIZE_S_addr_ram*BITSIZE_S_addr_ram)+(-1):0] S_addr_ram;
  input [(PORTSIZE_S_Wdata_ram*BITSIZE_S_Wdata_ram)+(-1):0] S_Wdata_ram;
  input [(PORTSIZE_Sin_Rdata_ram*BITSIZE_Sin_Rdata_ram)+(-1):0] Sin_Rdata_ram;
  input [(PORTSIZE_S_data_ram_size*BITSIZE_S_data_ram_size)+(-1):0] S_data_ram_size;
  input [PORTSIZE_Sin_DataRdy-1:0] Sin_DataRdy;
  input [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  input [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  input [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  input [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  input [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  input [(PORTSIZE_proxy_in4r*BITSIZE_proxy_in4r)+(-1):0] proxy_in4r;
  input [(PORTSIZE_proxy_in4w*BITSIZE_proxy_in4w)+(-1):0] proxy_in4w;
  input [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  input [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_Sout_Rdata_ram*BITSIZE_Sout_Rdata_ram)+(-1):0] Sout_Rdata_ram;
  output [PORTSIZE_Sout_DataRdy-1:0] Sout_DataRdy;
  output [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  
  `ifndef _SIM_HAVE_CLOG2
      function integer log2;
        input integer value;
        integer temp_value;
        begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
        end
      endfunction
  `endif
  parameter n_byte_on_databus = ALIGNMENT/8;
  parameter nbit_addr_r = BITSIZE_in2r > BITSIZE_proxy_in2r ? BITSIZE_in2r : BITSIZE_proxy_in2r;
  parameter nbit_addr_w = BITSIZE_in2w > BITSIZE_proxy_in2w ? BITSIZE_in2w : BITSIZE_proxy_in2w;
  `ifdef _SIM_HAVE_CLOG2
    localparam nbit_read_addr = n_elements == 1 ? 1 : $clog2(n_elements);
    localparam nbits_byte_offset = n_byte_on_databus<=1 ? 0 : $clog2(n_byte_on_databus);
  `else
    localparam nbit_read_addr = n_elements == 1 ? 1 : log2(n_elements);
    localparam nbits_byte_offset = n_byte_on_databus<=1 ? 0 : log2(n_byte_on_databus);
  `endif
  parameter max_n_writes = PORTSIZE_sel_STORE;
  parameter max_n_reads = PORTSIZE_sel_LOAD;
  
  wire [max_n_writes-1:0] bram_write;
  
  wire [nbit_read_addr*max_n_reads-1:0] memory_addr_a_r;
  wire [nbit_read_addr*max_n_writes-1:0] memory_addr_a_w;
  
  wire [data_size*max_n_writes-1:0] din_value_aggregated;
  wire [data_size*max_n_reads-1:0] dout_a;
  wire [nbit_addr_r*max_n_reads-1:0] tmp_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] tmp_addr_w;
  wire [nbit_addr_r*max_n_reads-1:0] relative_addr_r;
  wire [nbit_addr_w*max_n_writes-1:0] relative_addr_w;
  integer index2;
  
  reg [data_size-1:0] memory [0:n_elements-1] /* synthesis syn_ramstyle = "no_rw_check" */;
  
  initial
  begin
    $readmemb(MEMORY_INIT_file,memory,0,n_elements-1);
  end
  
  generate
  genvar ind2_r;
  for (ind2_r=0; ind2_r<max_n_reads; ind2_r=ind2_r+1)
    begin : Lind2_r
      assign tmp_addr_r[(ind2_r+1)*nbit_addr_r-1:ind2_r*nbit_addr_r] = (proxy_sel_LOAD[ind2_r] && proxy_in4r[ind2_r]) ? proxy_in2r[(ind2_r+1)*BITSIZE_proxy_in2r-1:ind2_r*BITSIZE_proxy_in2r] : in2r[(ind2_r+1)*BITSIZE_in2r-1:ind2_r*BITSIZE_in2r];
    end
  endgenerate
  
  generate
  genvar ind2_w;
  for (ind2_w=0; ind2_w<max_n_writes; ind2_w=ind2_w+1)
    begin : Lind2_w
      assign tmp_addr_w[(ind2_w+1)*nbit_addr_w-1:ind2_w*nbit_addr_w] = (proxy_sel_STORE[ind2_w] && proxy_in4w[ind2_w]) ? proxy_in2w[(ind2_w+1)*BITSIZE_proxy_in2w-1:ind2_w*BITSIZE_proxy_in2w] : in2w[(ind2_w+1)*BITSIZE_in2w-1:ind2_w*BITSIZE_in2w];
    end
  endgenerate
  
  generate
  genvar i6_r;
    for (i6_r=0; i6_r<max_n_reads; i6_r=i6_r+1)
    begin : L6_r
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r] = tmp_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r];
      else
        assign relative_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r] = tmp_addr_r[(i6_r+1)*nbit_addr_r-1:i6_r*nbit_addr_r]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i6_w;
    for (i6_w=0; i6_w<max_n_writes; i6_w=i6_w+1)
    begin : L6_w
      if(USE_SPARSE_MEMORY==1)
        assign relative_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w] = tmp_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w];
      else
        assign relative_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w] = tmp_addr_w[(i6_w+1)*nbit_addr_w-1:i6_w*nbit_addr_w]-address_space_begin;
    end
  endgenerate
  
  generate
  genvar i7_r;
    for (i7_r=0; i7_r<max_n_reads; i7_r=i7_r+1)
    begin : L7_A_r
      if (n_elements==1)
        assign memory_addr_a_r[(i7_r+1)*nbit_read_addr-1:i7_r*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_r[(i7_r+1)*nbit_read_addr-1:i7_r*nbit_read_addr] = relative_addr_r[nbit_read_addr+nbits_byte_offset-1+i7_r*nbit_addr_r:nbits_byte_offset+i7_r*nbit_addr_r];
    end
  endgenerate
  
  generate
  genvar i7_w;
    for (i7_w=0; i7_w<max_n_writes; i7_w=i7_w+1)
    begin : L7_A_w
      if (n_elements==1)
        assign memory_addr_a_w[(i7_w+1)*nbit_read_addr-1:i7_w*nbit_read_addr] = {nbit_read_addr{1'b0}};
      else
        assign memory_addr_a_w[(i7_w+1)*nbit_read_addr-1:i7_w*nbit_read_addr] = relative_addr_w[nbit_read_addr+nbits_byte_offset-1+i7_w*nbit_addr_w:nbits_byte_offset+i7_w*nbit_addr_w];
    end
  endgenerate
  
  generate
  genvar i14;
    for (i14=0; i14<max_n_writes; i14=i14+1)
    begin : L14
      assign din_value_aggregated[(i14+1)*data_size-1:i14*data_size] = (proxy_sel_STORE[i14] && proxy_in4w[i14]) ? proxy_in1[(i14+1)*BITSIZE_proxy_in1-1:i14*BITSIZE_proxy_in1] : in1[(i14+1)*BITSIZE_in1-1:i14*BITSIZE_in1];
    end
  endgenerate
  
  generate
  genvar i11;
    for (i11=0; i11<max_n_reads; i11=i11+1)
    begin : asynchronous_read
      assign dout_a[data_size*i11+:data_size] = memory[memory_addr_a_r[nbit_read_addr*i11+:nbit_read_addr]];
    end
  endgenerate
  
  generate if(READ_ONLY_MEMORY==0)
    always @(posedge clock)
    begin
      for (index2=0; index2<max_n_writes; index2=index2+1)
      begin
        if(bram_write[index2])
          memory[memory_addr_a_w[nbit_read_addr*index2+:nbit_read_addr]] <= din_value_aggregated[data_size*index2+:data_size];
      end
    end
  endgenerate
  
  generate
  genvar i21;
    for (i21=0; i21<max_n_writes; i21=i21+1)
    begin : L21
        assign bram_write[i21] = (sel_STORE[i21] && in4w[i21]) || (proxy_sel_STORE[i21] && proxy_in4w[i21]);
    end
  endgenerate
  
  generate
  genvar i20;
    for (i20=0; i20<max_n_reads; i20=i20+1)
    begin : L20
      assign out1[(i20+1)*BITSIZE_out1-1:i20*BITSIZE_out1] = dout_a[(i20+1)*data_size-1:i20*data_size];
      assign proxy_out1[(i20+1)*BITSIZE_proxy_out1-1:i20*BITSIZE_proxy_out1] = dout_a[(i20+1)*data_size-1:i20*data_size];
    end
  endgenerate
  assign Sout_Rdata_ram =Sin_Rdata_ram;
  assign Sout_DataRdy = Sin_DataRdy;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module UUdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){1'b0}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2020-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_extract_bit_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output out1;
  assign out1 = (in1 >> in2)&1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module lut_expr_FU(in1,
  in2,
  in3,
  in4,
  in5,
  in6,
  in7,
  in8,
  in9,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input in2;
  input in3;
  input in4;
  input in5;
  input in6;
  input in7;
  input in8;
  input in9;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  reg[7:0] cleaned_in0;
  wire [7:0] in0;
  wire[BITSIZE_in1-1:0] shifted_s;
  assign in0 = {in9, in8, in7, in6, in5, in4, in3, in2};
  generate
    genvar i0;
    for (i0=0; i0<8; i0=i0+1)
    begin : L0
          always @(*)
          begin
             if (in0[i0] == 1'b1)
                cleaned_in0[i0] = 1'b1;
             else
                cleaned_in0[i0] = 1'b0;
          end
    end
  endgenerate
  assign shifted_s = in1 >> cleaned_in0;
  assign out1[0] = shifted_s[0];
  generate
     if(BITSIZE_out1 > 1)
       assign out1[BITSIZE_out1-1:1] = 0;
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module addr_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module read_cond_FU(in1,
  out1);
  parameter BITSIZE_in1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output out1;
  assign out1 = in1 != {BITSIZE_in1{1'b0}};
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module multi_read_cond_FU(in1,
  out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_out1=1;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module UIdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){1'b0}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module IUdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){in1[BITSIZE_in1-1]}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module gt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 > in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module lshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 <<< in2[arg2_bitsize-1:0];
    else
      assign out1 = in1 <<< in2;
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module rshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 >>> (in2[arg2_bitsize-1:0]);
    else
      assign out1 = in1 >>> in2;
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_and_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 & in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2016-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_ior_concat_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1,
    OFFSET_PARAMETER=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  localparam nbit_out = BITSIZE_out1 > OFFSET_PARAMETER ? BITSIZE_out1 : 1+OFFSET_PARAMETER;
  wire [nbit_out-1:0] tmp_in1;
  wire [OFFSET_PARAMETER-1:0] tmp_in2;
  generate
    if(BITSIZE_in1 >= nbit_out)
      assign tmp_in1=in1[nbit_out-1:0];
    else
      assign tmp_in1={{(nbit_out-BITSIZE_in1){1'b0}},in1};
  endgenerate
  generate
    if(BITSIZE_in2 >= OFFSET_PARAMETER)
      assign tmp_in2=in2[OFFSET_PARAMETER-1:0];
    else
      assign tmp_in2={{(OFFSET_PARAMETER-BITSIZE_in2){1'b0}},in2};
  endgenerate
  assign out1 = {tmp_in1[nbit_out-1:OFFSET_PARAMETER] , tmp_in2};
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_ior_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 | in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_bit_xor_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 ^ in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_cond_expr_FU(in1,
  in2,
  in3,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_in3=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  input [BITSIZE_in3-1:0] in3;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != 0 ? in2 : in3;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_eq_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 == in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_lshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 << in2[arg2_bitsize-1:0];
    else
      assign out1 = in1 << in2;
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_lt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 < in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_minus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 - in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_ne_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 != in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_negate_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = -in1;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 + in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_pointer_plus_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    LSB_PARAMETER=-1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  wire [BITSIZE_out1-1:0] in1_tmp;
  wire [BITSIZE_out1-1:0] in2_tmp;
  assign in1_tmp = in1;
  assign in2_tmp = in2;generate if (BITSIZE_out1 > LSB_PARAMETER) assign out1[BITSIZE_out1-1:LSB_PARAMETER] = (in1_tmp[BITSIZE_out1-1:LSB_PARAMETER] + in2_tmp[BITSIZE_out1-1:LSB_PARAMETER]); else assign out1 = 0; endgenerate
  generate if (LSB_PARAMETER != 0 && BITSIZE_out1 > LSB_PARAMETER) assign out1[LSB_PARAMETER-1:0] = 0; endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_rshift_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PRECISION=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  `ifndef _SIM_HAVE_CLOG2
    function integer log2;
       input integer value;
       integer temp_value;
      begin
        temp_value = value-1;
        for (log2=0; temp_value>0; log2=log2+1)
          temp_value = temp_value>>1;
      end
    endfunction
  `endif
  `ifdef _SIM_HAVE_CLOG2
    localparam arg2_bitsize = $clog2(PRECISION);
  `else
    localparam arg2_bitsize = log2(PRECISION);
  `endif
  generate
    if(BITSIZE_in2 > arg2_bitsize)
      assign out1 = in1 >> (in2[arg2_bitsize-1:0]);
    else
      assign out1 = in1 >> in2;
  endgenerate

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module SPROXY_CTRLN(in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  sel_LOAD,
  sel_STORE,
  out1,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  output [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  output [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  output [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  output [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  output [PORTSIZE_proxy_in4r-1:0] proxy_in4r;
  output [PORTSIZE_proxy_in4w-1:0] proxy_in4w;
  output [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  output [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  
  wire [PORTSIZE_sel_LOAD-1:0] int_sel_LOAD;
  wire [PORTSIZE_sel_STORE-1:0] int_sel_STORE;
  assign int_sel_LOAD = sel_LOAD & in4r;
  assign int_sel_STORE = sel_STORE & in4w;
  generate
  genvar i0;
  for (i0=0; i0<PORTSIZE_out1; i0=i0+1)
    begin : L0
      assign out1[(i0+1)*BITSIZE_out1-1:i0*BITSIZE_out1] = proxy_out1[(i0+1)*BITSIZE_proxy_out1-1:i0*BITSIZE_proxy_out1];
    end
  endgenerate
  generate
  genvar i1;
  for (i1=0; i1<PORTSIZE_in1; i1=i1+1)
    begin : L1
      assign proxy_in1[(i1+1)*BITSIZE_proxy_in1-1:i1*BITSIZE_proxy_in1] = int_sel_STORE[i1] ? in1[(i1+1)*BITSIZE_in1-1:i1*BITSIZE_in1] : 0;
    end
  endgenerate
  generate
  genvar i2r;
  for (i2r=0; i2r<PORTSIZE_in2r; i2r=i2r+1)
    begin : L2r
      assign proxy_in2r[(i2r+1)*BITSIZE_proxy_in2r-1:i2r*BITSIZE_proxy_in2r] = int_sel_LOAD[i2r] ? in2r[(i2r+1)*BITSIZE_in2r-1:i2r*BITSIZE_in2r] : 0;
    end
  endgenerate
  
  generate
  genvar i2w;
  for (i2w=0; i2w<PORTSIZE_in2w; i2w=i2w+1)
    begin : L2w
      assign proxy_in2w[(i2w+1)*BITSIZE_proxy_in2w-1:i2w*BITSIZE_proxy_in2w] = int_sel_STORE[i2w] ? in2w[(i2w+1)*BITSIZE_in2w-1:i2w*BITSIZE_in2w] : 0;
    end
  endgenerate
  
  generate
  genvar i3r;
  for (i3r=0; i3r<PORTSIZE_in3r; i3r=i3r+1)
    begin : L3r
      assign proxy_in3r[(i3r+1)*BITSIZE_proxy_in3r-1:i3r*BITSIZE_proxy_in3r] = int_sel_LOAD[i3r] ? in3r[(i3r+1)*BITSIZE_in3r-1:i3r*BITSIZE_in3r] : 0;
    end
  endgenerate
  
  generate
  genvar i3w;
  for (i3w=0; i3w<PORTSIZE_in3w; i3w=i3w+1)
    begin : L3w
      assign proxy_in3w[(i3w+1)*BITSIZE_proxy_in3w-1:i3w*BITSIZE_proxy_in3w] = int_sel_STORE[i3w] ? in3w[(i3w+1)*BITSIZE_in3w-1:i3w*BITSIZE_in3w] : 0;
    end
  endgenerate
  
  assign proxy_in4r = int_sel_LOAD;
  assign proxy_in4w = int_sel_STORE;
  assign proxy_sel_LOAD = int_sel_LOAD;
  assign proxy_sel_STORE = int_sel_STORE;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2013-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module DPROXY_CTRLN(in1,
  in2r,
  in2w,
  in3r,
  in3w,
  in4r,
  in4w,
  sel_LOAD,
  sel_STORE,
  out1,
  proxy_in1,
  proxy_in2r,
  proxy_in2w,
  proxy_in3r,
  proxy_in3w,
  proxy_in4r,
  proxy_in4w,
  proxy_sel_LOAD,
  proxy_sel_STORE,
  proxy_out1);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2r=1, PORTSIZE_in2r=2,
    BITSIZE_in2w=1, PORTSIZE_in2w=2,
    BITSIZE_in3r=1, PORTSIZE_in3r=2,
    BITSIZE_in3w=1, PORTSIZE_in3w=2,
    BITSIZE_in4r=1, PORTSIZE_in4r=2,
    BITSIZE_in4w=1, PORTSIZE_in4w=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_proxy_in1=1, PORTSIZE_proxy_in1=2,
    BITSIZE_proxy_in2r=1, PORTSIZE_proxy_in2r=2,
    BITSIZE_proxy_in2w=1, PORTSIZE_proxy_in2w=2,
    BITSIZE_proxy_in3r=1, PORTSIZE_proxy_in3r=2,
    BITSIZE_proxy_in3w=1, PORTSIZE_proxy_in3w=2,
    BITSIZE_proxy_in4r=1, PORTSIZE_proxy_in4r=2,
    BITSIZE_proxy_in4w=1, PORTSIZE_proxy_in4w=2,
    BITSIZE_proxy_sel_LOAD=1, PORTSIZE_proxy_sel_LOAD=2,
    BITSIZE_proxy_sel_STORE=1, PORTSIZE_proxy_sel_STORE=2,
    BITSIZE_proxy_out1=1, PORTSIZE_proxy_out1=2;
  // IN
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2r*BITSIZE_in2r)+(-1):0] in2r;
  input [(PORTSIZE_in2w*BITSIZE_in2w)+(-1):0] in2w;
  input [(PORTSIZE_in3r*BITSIZE_in3r)+(-1):0] in3r;
  input [(PORTSIZE_in3w*BITSIZE_in3w)+(-1):0] in3w;
  input [PORTSIZE_in4r-1:0] in4r;
  input [PORTSIZE_in4w-1:0] in4w;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [(PORTSIZE_proxy_out1*BITSIZE_proxy_out1)+(-1):0] proxy_out1;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [(PORTSIZE_proxy_in1*BITSIZE_proxy_in1)+(-1):0] proxy_in1;
  output [(PORTSIZE_proxy_in2r*BITSIZE_proxy_in2r)+(-1):0] proxy_in2r;
  output [(PORTSIZE_proxy_in2w*BITSIZE_proxy_in2w)+(-1):0] proxy_in2w;
  output [(PORTSIZE_proxy_in3r*BITSIZE_proxy_in3r)+(-1):0] proxy_in3r;
  output [(PORTSIZE_proxy_in3w*BITSIZE_proxy_in3w)+(-1):0] proxy_in3w;
  output [PORTSIZE_proxy_in4r-1:0] proxy_in4r;
  output [PORTSIZE_proxy_in4w-1:0] proxy_in4w;
  output [PORTSIZE_proxy_sel_LOAD-1:0] proxy_sel_LOAD;
  output [PORTSIZE_proxy_sel_STORE-1:0] proxy_sel_STORE;
  
  SPROXY_CTRLN #(
    .BITSIZE_in1(BITSIZE_in1),
    .PORTSIZE_in1(PORTSIZE_in1),
    .BITSIZE_in2r(BITSIZE_in2r),
    .PORTSIZE_in2r(PORTSIZE_in2r),
    .BITSIZE_in2w(BITSIZE_in2w),
    .PORTSIZE_in2w(PORTSIZE_in2w),
    .BITSIZE_in3r(BITSIZE_in3r),
    .PORTSIZE_in3r(PORTSIZE_in3r),
    .BITSIZE_in3w(BITSIZE_in3w),
    .PORTSIZE_in3w(PORTSIZE_in3w),
    .BITSIZE_in4r(BITSIZE_in4r),
    .PORTSIZE_in4r(PORTSIZE_in4r),
    .BITSIZE_in4w(BITSIZE_in4w),
    .PORTSIZE_in4w(PORTSIZE_in4w),
    .BITSIZE_sel_LOAD(BITSIZE_sel_LOAD),
    .PORTSIZE_sel_LOAD(PORTSIZE_sel_LOAD),
    .BITSIZE_sel_STORE(BITSIZE_sel_STORE),
    .PORTSIZE_sel_STORE(PORTSIZE_sel_STORE),
    .BITSIZE_out1(BITSIZE_out1),
    .PORTSIZE_out1(PORTSIZE_out1),
    .BITSIZE_proxy_in1(BITSIZE_proxy_in1),
    .PORTSIZE_proxy_in1(PORTSIZE_proxy_in1),
    .BITSIZE_proxy_in2r(BITSIZE_proxy_in2r),
    .PORTSIZE_proxy_in2r(PORTSIZE_proxy_in2r),
    .BITSIZE_proxy_in2w(BITSIZE_proxy_in2w),
    .PORTSIZE_proxy_in2w(PORTSIZE_proxy_in2w),
    .BITSIZE_proxy_in3r(BITSIZE_proxy_in3r),
    .PORTSIZE_proxy_in3r(PORTSIZE_proxy_in3r),
    .BITSIZE_proxy_in3w(BITSIZE_proxy_in3w),
    .PORTSIZE_proxy_in3w(PORTSIZE_proxy_in3w),
    .BITSIZE_proxy_in4r(BITSIZE_proxy_in4r),
    .PORTSIZE_proxy_in4r(PORTSIZE_proxy_in4r),
    .BITSIZE_proxy_in4w(BITSIZE_proxy_in4w),
    .PORTSIZE_proxy_in4w(PORTSIZE_proxy_in4w),
    .BITSIZE_proxy_sel_LOAD(BITSIZE_proxy_sel_LOAD),
    .PORTSIZE_proxy_sel_LOAD(PORTSIZE_proxy_sel_LOAD),
    .BITSIZE_proxy_sel_STORE(BITSIZE_proxy_sel_STORE),
    .PORTSIZE_proxy_sel_STORE(PORTSIZE_proxy_sel_STORE),
    .BITSIZE_proxy_out1(BITSIZE_proxy_out1),
    .PORTSIZE_proxy_out1(PORTSIZE_proxy_out1)
  ) SPROXY_CTRLN_i0 (
    .out1(out1),
    .proxy_in1(proxy_in1),
    .proxy_in2r(proxy_in2r),
    .proxy_in2w(proxy_in2w),
    .proxy_in3r(proxy_in3r),
    .proxy_in3w(proxy_in3w),
    .proxy_in4r(proxy_in4r),
    .proxy_in4w(proxy_in4w),
    .proxy_sel_LOAD(proxy_sel_LOAD),
    .proxy_sel_STORE(proxy_sel_STORE),
    .in1(in1),
    .in2r(in2r),
    .in2w(in2w),
    .in3r(in3r),
    .in3w(in3w),
    .in4r(in4r),
    .in4w(in4w),
    .sel_LOAD(sel_LOAD),
    .sel_STORE(sel_STORE),
    .proxy_out1(proxy_out1)
  );

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module IIdata_converter_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  // OUT
  output signed [BITSIZE_out1-1:0] out1;
  generate
  if (BITSIZE_out1 <= BITSIZE_in1)
  begin
    assign out1 = in1[BITSIZE_out1-1:0];
  end
  else
  begin
    assign out1 = {{(BITSIZE_out1-BITSIZE_in1){in1[BITSIZE_in1-1]}},in1};
  end
  endgenerate
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module lt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input signed [BITSIZE_in1-1:0] in1;
  input signed [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 < in2;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_gt_expr_FU(in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1 > in2;
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>, Christian Pilato <christian.pilato@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module MUX_GATE(sel,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1;
  // IN
  input sel;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = sel ? in1 : in2;
endmodule

// Datapath RTL description for roundAndPackFloat64
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_roundAndPackFloat64(clock,
  reset,
  in_port_zSign,
  in_port_zExp,
  in_port_zSig,
  return_port,
  proxy_out1_428736,
  proxy_in1_428736,
  proxy_in2r_428736,
  proxy_in2w_428736,
  proxy_in3r_428736,
  proxy_in3w_428736,
  proxy_in4r_428736,
  proxy_in4w_428736,
  proxy_sel_LOAD_428736,
  proxy_sel_STORE_428736,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0,
  selector_MUX_31_gimple_return_FU_24_i0_0_0_0,
  selector_MUX_56_reg_0_0_0_0,
  selector_MUX_59_reg_11_0_0_0,
  selector_MUX_61_reg_13_0_0_0,
  selector_MUX_62_reg_14_0_0_0,
  selector_MUX_62_reg_14_0_0_1,
  selector_MUX_63_reg_15_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_roundAndPackFloat64_428528_429877,
  OUT_CONDITION_roundAndPackFloat64_428528_429900,
  OUT_MULTIIF_roundAndPackFloat64_428528_431877);
  parameter MEM_var_428736_428529=1024;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_zSign;
  input [31:0] in_port_zExp;
  input [63:0] in_port_zSig;
  input [127:0] proxy_out1_428736;
  input fuselector_DPROXY_CTRLN_0_i0_LOAD;
  input fuselector_DPROXY_CTRLN_0_i0_STORE;
  input selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0;
  input selector_MUX_31_gimple_return_FU_24_i0_0_0_0;
  input selector_MUX_56_reg_0_0_0_0;
  input selector_MUX_59_reg_11_0_0_0;
  input selector_MUX_61_reg_13_0_0_0;
  input selector_MUX_62_reg_14_0_0_0;
  input selector_MUX_62_reg_14_0_0_1;
  input selector_MUX_63_reg_15_0_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
  input wrenable_reg_15;
  input wrenable_reg_16;
  input wrenable_reg_2;
  input wrenable_reg_3;
  input wrenable_reg_4;
  input wrenable_reg_5;
  input wrenable_reg_6;
  input wrenable_reg_7;
  input wrenable_reg_8;
  input wrenable_reg_9;
  // OUT
  output [63:0] return_port;
  output [127:0] proxy_in1_428736;
  output [43:0] proxy_in2r_428736;
  output [43:0] proxy_in2w_428736;
  output [23:0] proxy_in3r_428736;
  output [23:0] proxy_in3w_428736;
  output [3:0] proxy_in4r_428736;
  output [3:0] proxy_in4w_428736;
  output [3:0] proxy_sel_LOAD_428736;
  output [3:0] proxy_sel_STORE_428736;
  output OUT_CONDITION_roundAndPackFloat64_428528_429877;
  output OUT_CONDITION_roundAndPackFloat64_428528_429900;
  output [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_431877;
  // Component and signal declarations
  wire [31:0] null_out_signal_DPROXY_CTRLN_0_i0_out1_1;
  wire [31:0] null_out_signal_DPROXY_CTRLN_0_i0_out1_2;
  wire [31:0] null_out_signal_DPROXY_CTRLN_0_i0_out1_3;
  wire [31:0] out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0;
  wire signed [1:0] out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_430037;
  wire [53:0] out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_430177;
  wire [31:0] out_MUX_0_DPROXY_CTRLN_0_i0_0_0_0;
  wire [63:0] out_MUX_31_gimple_return_FU_24_i0_0_0_0;
  wire [9:0] out_MUX_56_reg_0_0_0_0;
  wire [63:0] out_MUX_59_reg_11_0_0_0;
  wire [31:0] out_MUX_61_reg_13_0_0_0;
  wire [11:0] out_MUX_62_reg_14_0_0_0;
  wire [11:0] out_MUX_62_reg_14_0_0_1;
  wire [9:0] out_MUX_63_reg_15_0_0_0;
  wire signed [1:0] out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_430173;
  wire signed [31:0] out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_430114;
  wire signed [31:0] out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_430155;
  wire [5:0] out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_430010;
  wire [5:0] out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_430026;
  wire out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_430020;
  wire out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_430017;
  wire out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_429899;
  wire out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_430064;
  wire out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_429906;
  wire [9:0] out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_430059;
  wire out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_430048;
  wire out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_430045;
  wire [11:0] out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_430076;
  wire [9:0] out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_429873;
  wire out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_429876;
  wire out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_430034;
  wire out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_430031;
  wire [10:0] out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_430191;
  wire out_const_0;
  wire [6:0] out_const_1;
  wire [5:0] out_const_10;
  wire [10:0] out_const_11;
  wire [5:0] out_const_12;
  wire [5:0] out_const_13;
  wire [4:0] out_const_14;
  wire [7:0] out_const_15;
  wire [5:0] out_const_16;
  wire [10:0] out_const_17;
  wire [10:0] out_const_18;
  wire [9:0] out_const_19;
  wire [7:0] out_const_2;
  wire [62:0] out_const_20;
  wire [15:0] out_const_21;
  wire [31:0] out_const_22;
  wire [51:0] out_const_23;
  wire [11:0] out_const_3;
  wire out_const_4;
  wire [2:0] out_const_5;
  wire [3:0] out_const_6;
  wire [9:0] out_const_7;
  wire [3:0] out_const_8;
  wire [3:0] out_const_9;
  wire [11:0] out_conv_in_port_zExp_32_12;
  wire out_conv_in_port_zSign_32_1;
  wire [9:0] out_conv_out_const_0_1_10;
  wire [11:0] out_conv_out_const_0_1_12;
  wire [31:0] out_conv_out_const_11_11_32;
  wire [5:0] out_conv_out_const_1_7_6;
  wire out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_430116;
  wire out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_430157;
  wire out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_431276;
  wire out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_431355;
  wire out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_431883;
  wire out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_431889;
  wire [2:0] out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_431877;
  wire out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_429877;
  wire out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_429900;
  wire [9:0] out_reg_0_reg_0;
  wire out_reg_10_reg_10;
  wire [63:0] out_reg_11_reg_11;
  wire [9:0] out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [11:0] out_reg_14_reg_14;
  wire [9:0] out_reg_15_reg_15;
  wire [31:0] out_reg_16_reg_16;
  wire out_reg_1_reg_1;
  wire [63:0] out_reg_2_reg_2;
  wire [63:0] out_reg_3_reg_3;
  wire out_reg_4_reg_4;
  wire out_reg_5_reg_5;
  wire [5:0] out_reg_6_reg_6;
  wire [31:0] out_reg_7_reg_7;
  wire [10:0] out_reg_8_reg_8;
  wire out_reg_9_reg_9;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_429874;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_430056;
  wire [15:0] out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_429875;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_430810;
  wire [53:0] out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_429985;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_430029;
  wire [63:0] out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_429977;
  wire [63:0] out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_429981;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_429904;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_429960;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_429966;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_429908;
  wire [63:0] out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_430003;
  wire [31:0] out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_430042;
  wire [11:0] out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_430066;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_431345;
  wire out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_430119;
  wire out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_430166;
  wire out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_430169;
  wire out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_430137;
  wire out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_430179;
  wire out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_431855;
  wire out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_431835;
  wire out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_430110;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_429907;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_430061;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_430073;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_430776;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_430795;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_430806;
  wire [63:0] out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_430023;
  wire out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_430160;
  wire out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_430163;
  wire [31:0] out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_430014;
  wire [11:0] out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_430803;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_430758;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_430773;
  wire [53:0] out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_429990;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_430754;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_430771;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_430790;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_430798;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_430801;
  wire [63:0] out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_430007;
  wire [9:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [11:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [11:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [11:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  
  DPROXY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(4),
    .BITSIZE_in2r(11),
    .PORTSIZE_in2r(4),
    .BITSIZE_in2w(11),
    .PORTSIZE_in2w(4),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(4),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(4),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(4),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(4),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(4),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(4),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(4),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(4),
    .BITSIZE_proxy_in2r(11),
    .PORTSIZE_proxy_in2r(4),
    .BITSIZE_proxy_in2w(11),
    .PORTSIZE_proxy_in2w(4),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(4),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(4),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(4),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(4),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(4),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(4),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(4)) DPROXY_CTRLN_0_i0 (.out1({null_out_signal_DPROXY_CTRLN_0_i0_out1_3,
      null_out_signal_DPROXY_CTRLN_0_i0_out1_2,
      null_out_signal_DPROXY_CTRLN_0_i0_out1_1,
      out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0}),
    .proxy_in1(proxy_in1_428736),
    .proxy_in2r(proxy_in2r_428736),
    .proxy_in2w(proxy_in2w_428736),
    .proxy_in3r(proxy_in3r_428736),
    .proxy_in3w(proxy_in3w_428736),
    .proxy_in4r(proxy_in4r_428736),
    .proxy_in4w(proxy_in4w_428736),
    .proxy_sel_LOAD(proxy_sel_LOAD_428736),
    .proxy_sel_STORE(proxy_sel_STORE_428736),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      out_MUX_0_DPROXY_CTRLN_0_i0_0_0_0}),
    .in2r({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_8_reg_8}),
    .in2w({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_8_reg_8}),
    .in3r({6'b000000,
      6'b000000,
      6'b000000,
      out_conv_out_const_1_7_6}),
    .in3w({6'b000000,
      6'b000000,
      6'b000000,
      out_conv_out_const_1_7_6}),
    .in4r({1'b0,
      1'b0,
      1'b0,
      out_const_4}),
    .in4w({1'b0,
      1'b0,
      1'b0,
      out_const_4}),
    .sel_LOAD({1'b0,
      1'b0,
      1'b0,
      fuselector_DPROXY_CTRLN_0_i0_LOAD}),
    .sel_STORE({1'b0,
      1'b0,
      1'b0,
      fuselector_DPROXY_CTRLN_0_i0_STORE}),
    .proxy_out1(proxy_out1_428736));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_DPROXY_CTRLN_0_i0_0_0_0 (.out1(out_MUX_0_DPROXY_CTRLN_0_i0_0_0_0),
    .sel(selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_31_gimple_return_FU_24_i0_0_0_0 (.out1(out_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .sel(selector_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_429977));
  MUX_GATE #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) MUX_56_reg_0_0_0_0 (.out1(out_MUX_56_reg_0_0_0_0),
    .sel(selector_MUX_56_reg_0_0_0_0),
    .in1(out_reg_12_reg_12),
    .in2(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_429874));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_59_reg_11_0_0_0 (.out1(out_MUX_59_reg_11_0_0_0),
    .sel(selector_MUX_59_reg_11_0_0_0),
    .in1(in_port_zSig),
    .in2(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_431345));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_61_reg_13_0_0_0 (.out1(out_MUX_61_reg_13_0_0_0),
    .sel(selector_MUX_61_reg_13_0_0_0),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_429966));
  MUX_GATE #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) MUX_62_reg_14_0_0_0 (.out1(out_MUX_62_reg_14_0_0_0),
    .sel(selector_MUX_62_reg_14_0_0_0),
    .in1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in2(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3));
  MUX_GATE #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) MUX_62_reg_14_0_0_1 (.out1(out_MUX_62_reg_14_0_0_1),
    .sel(selector_MUX_62_reg_14_0_0_1),
    .in1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in2(out_MUX_62_reg_14_0_0_0));
  MUX_GATE #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) MUX_63_reg_15_0_0_0 (.out1(out_MUX_63_reg_15_0_0_0),
    .sel(selector_MUX_63_reg_15_0_0_0),
    .in1(out_reg_0_reg_0),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  UUdata_converter_FU #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_10));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_16_reg_16));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_conv_in_port_zExp_32_12));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_conv_out_const_0_1_12));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_conv_in_port_zExp_32_12));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_429960));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b101010)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(11),
    .value(MEM_var_428736_428529)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110100)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110110)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11111000)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b111111)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111100)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111101)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(10),
    .value(10'b1111111111)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b01000000)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b111111111110000000000000000000000000000000000000000000000000000)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(16),
    .value(16'b1111111111111111)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111111)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(52),
    .value(52'b1111111111111111111111111111111111111111111111111111)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b011111111101)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(10),
    .value(10'b1000000000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(12)) conv_in_port_zExp_32_12 (.out1(out_conv_in_port_zExp_32_12),
    .in1(in_port_zExp));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) conv_in_port_zSign_32_1 (.out1(out_conv_in_port_zSign_32_1),
    .in1(in_port_zSign));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(10)) conv_out_const_0_1_10 (.out1(out_conv_out_const_0_1_10),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(12)) conv_out_const_0_1_12 (.out1(out_conv_out_const_0_1_12),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_const_11_11_32 (.out1(out_conv_out_const_11_11_32),
    .in1(out_const_11));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_1_7_6 (.out1(out_conv_out_const_1_7_6),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_429873 (.out1(out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_429873),
    .in1(in_port_zSig));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_429874 (.out1(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_429874),
    .in1(out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_429873),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16)) fu_roundAndPackFloat64_428528_429875 (.out1(out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_429875),
    .in1(in_port_zExp),
    .in2(out_const_21));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429876 (.out1(out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_429876),
    .in1(out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_430110));
  read_cond_FU #(.BITSIZE_in1(1)) fu_roundAndPackFloat64_428528_429877 (.out1(out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_429877),
    .in1(out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_429876));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429899 (.out1(out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_429899),
    .in1(out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_430119));
  read_cond_FU #(.BITSIZE_in1(1)) fu_roundAndPackFloat64_428528_429900 (.out1(out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_429900),
    .in1(out_reg_1_reg_1));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_429904 (.out1(out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_429904),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_const_8));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429906 (.out1(out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_429906),
    .in1(out_conv_in_port_zSign_32_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_429907 (.out1(out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_429907),
    .in1(out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_429906),
    .in2(out_const_16));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_429908 (.out1(out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_429908),
    .in1(out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_429907),
    .in2(out_const_20));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_429960 (.out1(out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_429960),
    .in1(out_reg_13_reg_13),
    .in2(out_const_4));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_429966 (.out1(out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_429966),
    .in1(out_DPROXY_CTRLN_0_i0_DPROXY_CTRLN_0_i0),
    .in2(out_const_5));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_in3(6),
    .BITSIZE_out1(64),
    .OFFSET_PARAMETER(52)) fu_roundAndPackFloat64_428528_429977 (.out1(out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_429977),
    .in1(out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_430806),
    .in2(out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_430810),
    .in3(out_const_12));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_429981 (.out1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_429981),
    .in1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_429985),
    .in2(out_reg_3_reg_3));
  ui_bit_and_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(54),
    .BITSIZE_out1(54)) fu_roundAndPackFloat64_428528_429985 (.out1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_429985),
    .in1(out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_429990),
    .in2(out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_430177));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(54),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_429990 (.out1(out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_429990),
    .in1(out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_430776),
    .in2(out_const_9));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_430003 (.out1(out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_430003),
    .in1(out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_430007),
    .in2(out_reg_5_reg_5));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430007 (.out1(out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_430007),
    .in1(in_port_zSig),
    .in2(out_reg_6_reg_6));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_430010 (.out1(out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_430010),
    .in1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_430014));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_430014 (.out1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_430014),
    .in1(in_port_zExp));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430017 (.out1(out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_430017),
    .in1(out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_430020));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430020 (.out1(out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_430020),
    .in1(out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_430160));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430023 (.out1(out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_430023),
    .in1(in_port_zSig),
    .in2(out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_430026));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_430026 (.out1(out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_430026),
    .in1(out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_430029));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_430029 (.out1(out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_430029),
    .in1(in_port_zExp),
    .in2(out_const_16));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430031 (.out1(out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_430031),
    .in1(out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_430034));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430034 (.out1(out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_430034),
    .in1(out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_430163));
  IIdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) fu_roundAndPackFloat64_428528_430037 (.out1(out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_430037),
    .in1(out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_430173));
  ui_bit_xor_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_430042 (.out1(out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_430042),
    .in1(out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_430045),
    .in2(out_const_22));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430045 (.out1(out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_430045),
    .in1(out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_430048));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430048 (.out1(out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_430048),
    .in1(out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_430169));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_430056 (.out1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_430056),
    .in1(out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_430059),
    .in2(out_const_19));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_430059 (.out1(out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_430059),
    .in1(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_431345));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430061 (.out1(out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_430061),
    .in1(out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_430064),
    .in2(out_const_16));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430064 (.out1(out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_430064),
    .in1(out_conv_in_port_zSign_32_1));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_430066 (.out1(out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_430066),
    .in1(out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_430179),
    .in2(out_const_0),
    .in3(out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_430790));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430073 (.out1(out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_430073),
    .in1(out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_430076),
    .in2(out_const_12));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_430076 (.out1(out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_430076),
    .in1(out_reg_14_reg_14));
  ui_gt_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430110 (.out1(out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_430110),
    .in1(out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_429875),
    .in2(out_const_17));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_430114 (.out1(out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_430114),
    .in1(in_port_zExp));
  gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430116 (.out1(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_430116),
    .in1(out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_430114),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430119 (.out1(out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_430119),
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_429874),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430137 (.out1(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_430137),
    .in1(in_port_zExp),
    .in2(out_const_18));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_430155 (.out1(out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_430155),
    .in1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_430014));
  lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430157 (.out1(out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_430157),
    .in1(out_reg_7_reg_7),
    .in2(out_const_2));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430160 (.out1(out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_430160),
    .in1(out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_430023),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430163 (.out1(out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_430163),
    .in1(in_port_zSig),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430166 (.out1(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_430166),
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_430056),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430169 (.out1(out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_430169),
    .in1(out_reg_15_reg_15),
    .in2(out_const_7));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(2)) fu_roundAndPackFloat64_428528_430173 (.out1(out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_430173),
    .in1(out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_430042));
  IUdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(54)) fu_roundAndPackFloat64_428528_430177 (.out1(out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_430177),
    .in1(out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_430037));
  ui_eq_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_430179 (.out1(out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_430179),
    .in1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_429985),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) fu_roundAndPackFloat64_428528_430191 (.out1(out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_430191),
    .in1(out_conv_out_const_11_11_32));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430754 (.out1(out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_430754),
    .in1(in_port_zSig),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_roundAndPackFloat64_428528_430758 (.out1(out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_430758),
    .in1(out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_430754),
    .in2(out_const_4));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430771 (.out1(out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_430771),
    .in1(out_reg_11_reg_11),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_roundAndPackFloat64_428528_430773 (.out1(out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_430773),
    .in1(out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_430771),
    .in2(out_const_4));
  ui_lshift_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(4),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430776 (.out1(out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_430776),
    .in1(out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_430773),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430790 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_430790),
    .in1(out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_430073),
    .in2(out_const_12));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430795 (.out1(out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_430795),
    .in1(out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_430066),
    .in2(out_const_12));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430798 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_430798),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_429981),
    .in2(out_const_12));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430801 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_430801),
    .in1(out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_430795),
    .in2(out_const_12));
  ui_plus_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_430803 (.out1(out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_430803),
    .in1(out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_430798),
    .in2(out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_430801));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_430806 (.out1(out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_430806),
    .in1(out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_430803),
    .in2(out_const_12));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_roundAndPackFloat64_428528_430810 (.out1(out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_430810),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_429981),
    .in2(out_const_23));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_431276 (.out1(out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_431276),
    .in1(out_const_15),
    .in2(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_431855),
    .in3(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_430137),
    .in4(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_430116),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(1),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_431345 (.out1(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_431345),
    .in1(out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_430157),
    .in2(out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_430003),
    .in3(out_reg_4_reg_4));
  lut_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_431355 (.out1(out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_431355),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_431835),
    .in3(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_431855),
    .in4(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_430137),
    .in5(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_430116),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_roundAndPackFloat64_428528_431835 (.out1(out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_431835),
    .in1(in_port_zExp),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(6)) fu_roundAndPackFloat64_428528_431855 (.out1(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_431855),
    .in1(out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_430758),
    .in2(out_const_13));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(3)) fu_roundAndPackFloat64_428528_431877 (.out1(out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_431877),
    .in1({out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_431889,
      out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_431883,
      out_reg_9_reg_9}));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_431883 (.out1(out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_431883),
    .in1(out_const_6),
    .in2(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_430166),
    .in3(out_reg_10_reg_10),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_431889 (.out1(out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_431889),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_430166),
    .in3(out_reg_10_reg_10),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_56_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_429899),
    .wenable(wrenable_reg_1));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_431355),
    .wenable(wrenable_reg_10));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_59_reg_11_0_0_0),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_430056),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_61_reg_13_0_0_0),
    .wenable(wrenable_reg_13));
  register_SE #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_62_reg_14_0_0_1),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_63_reg_15_0_0_0),
    .wenable(wrenable_reg_15));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_429904),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_429908),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_430061),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_430031),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_430017),
    .wenable(wrenable_reg_5));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_430010),
    .wenable(wrenable_reg_6));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_430155),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_430191),
    .wenable(wrenable_reg_8));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_431276),
    .wenable(wrenable_reg_9));
  // io-signal post fix
  assign return_port = out_MUX_31_gimple_return_FU_24_i0_0_0_0;
  assign OUT_CONDITION_roundAndPackFloat64_428528_429877 = out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_429877;
  assign OUT_CONDITION_roundAndPackFloat64_428528_429900 = out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_429900;
  assign OUT_MULTIIF_roundAndPackFloat64_428528_431877 = out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_431877;

endmodule

// FSM based controller description for roundAndPackFloat64
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_roundAndPackFloat64(done_port,
  fuselector_DPROXY_CTRLN_0_i0_LOAD,
  fuselector_DPROXY_CTRLN_0_i0_STORE,
  selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0,
  selector_MUX_31_gimple_return_FU_24_i0_0_0_0,
  selector_MUX_56_reg_0_0_0_0,
  selector_MUX_59_reg_11_0_0_0,
  selector_MUX_61_reg_13_0_0_0,
  selector_MUX_62_reg_14_0_0_0,
  selector_MUX_62_reg_14_0_0_1,
  selector_MUX_63_reg_15_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_roundAndPackFloat64_428528_429877,
  OUT_CONDITION_roundAndPackFloat64_428528_429900,
  OUT_MULTIIF_roundAndPackFloat64_428528_431877,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_roundAndPackFloat64_428528_429877;
  input OUT_CONDITION_roundAndPackFloat64_428528_429900;
  input [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_431877;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_DPROXY_CTRLN_0_i0_LOAD;
  output fuselector_DPROXY_CTRLN_0_i0_STORE;
  output selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0;
  output selector_MUX_31_gimple_return_FU_24_i0_0_0_0;
  output selector_MUX_56_reg_0_0_0_0;
  output selector_MUX_59_reg_11_0_0_0;
  output selector_MUX_61_reg_13_0_0_0;
  output selector_MUX_62_reg_14_0_0_0;
  output selector_MUX_62_reg_14_0_0_1;
  output selector_MUX_63_reg_15_0_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_15;
  output wrenable_reg_16;
  output wrenable_reg_2;
  output wrenable_reg_3;
  output wrenable_reg_4;
  output wrenable_reg_5;
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [10:0] S_0 = 11'b00000000001,
    S_1 = 11'b00000000010,
    S_6 = 11'b00001000000,
    S_8 = 11'b00100000000,
    S_2 = 11'b00000000100,
    S_10 = 11'b10000000000,
    S_9 = 11'b01000000000,
    S_7 = 11'b00010000000,
    S_3 = 11'b00000001000,
    S_4 = 11'b00000010000,
    S_5 = 11'b00000100000;
  reg [10:0] _present_state=S_0, _next_state;
  reg done_port;
  reg fuselector_DPROXY_CTRLN_0_i0_LOAD;
  reg fuselector_DPROXY_CTRLN_0_i0_STORE;
  reg selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0;
  reg selector_MUX_31_gimple_return_FU_24_i0_0_0_0;
  reg selector_MUX_56_reg_0_0_0_0;
  reg selector_MUX_59_reg_11_0_0_0;
  reg selector_MUX_61_reg_13_0_0_0;
  reg selector_MUX_62_reg_14_0_0_0;
  reg selector_MUX_62_reg_14_0_0_1;
  reg selector_MUX_63_reg_15_0_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_15;
  reg wrenable_reg_16;
  reg wrenable_reg_2;
  reg wrenable_reg_3;
  reg wrenable_reg_4;
  reg wrenable_reg_5;
  reg wrenable_reg_6;
  reg wrenable_reg_7;
  reg wrenable_reg_8;
  reg wrenable_reg_9;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_0;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b0;
    fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b0;
    selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0 = 1'b0;
    selector_MUX_31_gimple_return_FU_24_i0_0_0_0 = 1'b0;
    selector_MUX_56_reg_0_0_0_0 = 1'b0;
    selector_MUX_59_reg_11_0_0_0 = 1'b0;
    selector_MUX_61_reg_13_0_0_0 = 1'b0;
    selector_MUX_62_reg_14_0_0_0 = 1'b0;
    selector_MUX_62_reg_14_0_0_1 = 1'b0;
    selector_MUX_63_reg_15_0_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_15 = 1'b0;
    wrenable_reg_16 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_9 = 1'b0;
    case (_present_state)
      S_0 :
        if(start_port == 1'b1)
        begin
          _next_state = S_1;
        end
        else
        begin
          _next_state = S_0;
        end
      S_1 :
        begin
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          if (OUT_CONDITION_roundAndPackFloat64_428528_429877 == 1'b1)
            begin
              _next_state = S_6;
            end
          else
            begin
              _next_state = S_2;
              wrenable_reg_10 = 1'b0;
              wrenable_reg_2 = 1'b0;
              wrenable_reg_4 = 1'b0;
              wrenable_reg_5 = 1'b0;
              wrenable_reg_6 = 1'b0;
              wrenable_reg_7 = 1'b0;
              wrenable_reg_9 = 1'b0;
            end
        end
      S_6 :
        begin
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          casez (OUT_MULTIIF_roundAndPackFloat64_428528_431877)
            3'b??1 :
              begin
                _next_state = S_3;
                wrenable_reg_11 = 1'b0;
                wrenable_reg_12 = 1'b0;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
            3'b?10 :
              begin
                _next_state = S_7;
                done_port = 1'b1;
                wrenable_reg_12 = 1'b0;
              end
            3'b100 :
              begin
                _next_state = S_8;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
            default:
              begin
                _next_state = S_2;
                wrenable_reg_11 = 1'b0;
                wrenable_reg_12 = 1'b0;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
          endcase
        end
      S_8 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          selector_MUX_56_reg_0_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          _next_state = S_9;
        end
      S_2 :
        begin
          selector_MUX_59_reg_11_0_0_0 = 1'b1;
          selector_MUX_62_reg_14_0_0_0 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          if (OUT_CONDITION_roundAndPackFloat64_428528_429900 == 1'b1)
            begin
              _next_state = S_7;
              done_port = 1'b1;
            end
          else
            begin
              _next_state = S_10;
              selector_MUX_59_reg_11_0_0_0 = 1'b0;
              selector_MUX_62_reg_14_0_0_0 = 1'b0;
              wrenable_reg_11 = 1'b0;
              wrenable_reg_14 = 1'b0;
              wrenable_reg_15 = 1'b0;
            end
        end
      S_10 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          selector_MUX_59_reg_11_0_0_0 = 1'b1;
          selector_MUX_61_reg_13_0_0_0 = 1'b1;
          selector_MUX_62_reg_14_0_0_1 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          _next_state = S_9;
        end
      S_9 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b1;
          selector_MUX_63_reg_15_0_0_0 = 1'b1;
          wrenable_reg_15 = 1'b1;
          _next_state = S_7;
          done_port = 1'b1;
        end
      S_7 :
        begin
          _next_state = S_0;
        end
      S_3 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_LOAD = 1'b1;
          wrenable_reg_16 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          fuselector_DPROXY_CTRLN_0_i0_STORE = 1'b1;
          selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0 = 1'b1;
          _next_state = S_5;
          done_port = 1'b1;
        end
      S_5 :
        begin
          selector_MUX_31_gimple_return_FU_24_i0_0_0_0 = 1'b1;
          _next_state = S_0;
        end
      default :
        begin
          _next_state = S_0;
        end
    endcase
  end
endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Marco Lattuada <marco.lattuada@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module flipflop_AR(clock,
  reset,
  in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input clock;
  input reset;
  input in1;
  // OUT
  output out1;
  
  reg reg_out1 =0;
  assign out1 = reg_out1;
  always @(posedge clock or negedge reset)
    if (reset == 1'b0)
      reg_out1 <= {BITSIZE_out1{1'b0}};
    else
      reg_out1 <= in1;
endmodule

// Top component for roundAndPackFloat64
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module roundAndPackFloat64(clock,
  reset,
  start_port,
  done_port,
  zSign,
  zExp,
  zSig,
  return_port,
  proxy_out1_428736,
  proxy_in1_428736,
  proxy_in2r_428736,
  proxy_in2w_428736,
  proxy_in3r_428736,
  proxy_in3w_428736,
  proxy_in4r_428736,
  proxy_in4w_428736,
  proxy_sel_LOAD_428736,
  proxy_sel_STORE_428736);
  parameter MEM_var_428736_428529=1024;
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] zSign;
  input [31:0] zExp;
  input [63:0] zSig;
  input [127:0] proxy_out1_428736;
  // OUT
  output done_port;
  output [63:0] return_port;
  output [127:0] proxy_in1_428736;
  output [43:0] proxy_in2r_428736;
  output [43:0] proxy_in2w_428736;
  output [23:0] proxy_in3r_428736;
  output [23:0] proxy_in3w_428736;
  output [3:0] proxy_in4r_428736;
  output [3:0] proxy_in4w_428736;
  output [3:0] proxy_sel_LOAD_428736;
  output [3:0] proxy_sel_STORE_428736;
  // Component and signal declarations
  wire OUT_CONDITION_roundAndPackFloat64_428528_429877;
  wire OUT_CONDITION_roundAndPackFloat64_428528_429900;
  wire [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_431877;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_DPROXY_CTRLN_0_i0_LOAD;
  wire fuselector_DPROXY_CTRLN_0_i0_STORE;
  wire [31:0] in_port_zExp_SIGI1;
  wire [31:0] in_port_zExp_SIGI2;
  wire [63:0] in_port_zSig_SIGI1;
  wire [63:0] in_port_zSig_SIGI2;
  wire [31:0] in_port_zSign_SIGI1;
  wire [31:0] in_port_zSign_SIGI2;
  wire selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0;
  wire selector_MUX_31_gimple_return_FU_24_i0_0_0_0;
  wire selector_MUX_56_reg_0_0_0_0;
  wire selector_MUX_59_reg_11_0_0_0;
  wire selector_MUX_61_reg_13_0_0_0;
  wire selector_MUX_62_reg_14_0_0_0;
  wire selector_MUX_62_reg_14_0_0_1;
  wire selector_MUX_63_reg_15_0_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_15;
  wire wrenable_reg_16;
  wire wrenable_reg_2;
  wire wrenable_reg_3;
  wire wrenable_reg_4;
  wire wrenable_reg_5;
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller_roundAndPackFloat64 Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0(selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0),
    .selector_MUX_31_gimple_return_FU_24_i0_0_0_0(selector_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .selector_MUX_56_reg_0_0_0_0(selector_MUX_56_reg_0_0_0_0),
    .selector_MUX_59_reg_11_0_0_0(selector_MUX_59_reg_11_0_0_0),
    .selector_MUX_61_reg_13_0_0_0(selector_MUX_61_reg_13_0_0_0),
    .selector_MUX_62_reg_14_0_0_0(selector_MUX_62_reg_14_0_0_0),
    .selector_MUX_62_reg_14_0_0_1(selector_MUX_62_reg_14_0_0_1),
    .selector_MUX_63_reg_15_0_0_0(selector_MUX_63_reg_15_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION_roundAndPackFloat64_428528_429877(OUT_CONDITION_roundAndPackFloat64_428528_429877),
    .OUT_CONDITION_roundAndPackFloat64_428528_429900(OUT_CONDITION_roundAndPackFloat64_428528_429900),
    .OUT_MULTIIF_roundAndPackFloat64_428528_431877(OUT_MULTIIF_roundAndPackFloat64_428528_431877),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_roundAndPackFloat64 #(.MEM_var_428736_428529(MEM_var_428736_428529)) Datapath_i (.return_port(return_port),
    .proxy_in1_428736(proxy_in1_428736),
    .proxy_in2r_428736(proxy_in2r_428736),
    .proxy_in2w_428736(proxy_in2w_428736),
    .proxy_in3r_428736(proxy_in3r_428736),
    .proxy_in3w_428736(proxy_in3w_428736),
    .proxy_in4r_428736(proxy_in4r_428736),
    .proxy_in4w_428736(proxy_in4w_428736),
    .proxy_sel_LOAD_428736(proxy_sel_LOAD_428736),
    .proxy_sel_STORE_428736(proxy_sel_STORE_428736),
    .OUT_CONDITION_roundAndPackFloat64_428528_429877(OUT_CONDITION_roundAndPackFloat64_428528_429877),
    .OUT_CONDITION_roundAndPackFloat64_428528_429900(OUT_CONDITION_roundAndPackFloat64_428528_429900),
    .OUT_MULTIIF_roundAndPackFloat64_428528_431877(OUT_MULTIIF_roundAndPackFloat64_428528_431877),
    .clock(clock),
    .reset(reset),
    .in_port_zSign(in_port_zSign_SIGI2),
    .in_port_zExp(in_port_zExp_SIGI2),
    .in_port_zSig(in_port_zSig_SIGI2),
    .proxy_out1_428736(proxy_out1_428736),
    .fuselector_DPROXY_CTRLN_0_i0_LOAD(fuselector_DPROXY_CTRLN_0_i0_LOAD),
    .fuselector_DPROXY_CTRLN_0_i0_STORE(fuselector_DPROXY_CTRLN_0_i0_STORE),
    .selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0(selector_MUX_0_DPROXY_CTRLN_0_i0_0_0_0),
    .selector_MUX_31_gimple_return_FU_24_i0_0_0_0(selector_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .selector_MUX_56_reg_0_0_0_0(selector_MUX_56_reg_0_0_0_0),
    .selector_MUX_59_reg_11_0_0_0(selector_MUX_59_reg_11_0_0_0),
    .selector_MUX_61_reg_13_0_0_0(selector_MUX_61_reg_13_0_0_0),
    .selector_MUX_62_reg_14_0_0_0(selector_MUX_62_reg_14_0_0_0),
    .selector_MUX_62_reg_14_0_0_1(selector_MUX_62_reg_14_0_0_1),
    .selector_MUX_63_reg_15_0_0_0(selector_MUX_63_reg_15_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) in_port_zExp_REG (.out1(in_port_zExp_SIGI2),
    .clock(clock),
    .reset(reset),
    .in1(in_port_zExp_SIGI1));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) in_port_zSig_REG (.out1(in_port_zSig_SIGI2),
    .clock(clock),
    .reset(reset),
    .in1(in_port_zSig_SIGI1));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) in_port_zSign_REG (.out1(in_port_zSign_SIGI2),
    .clock(clock),
    .reset(reset),
    .in1(in_port_zSign_SIGI1));
  // io-signal post fix
  assign in_port_zSign_SIGI1 = zSign;
  assign in_port_zExp_SIGI1 = zExp;
  assign in_port_zSig_SIGI1 = zSig;
  assign done_port = done_delayed_REG_signal_out;

endmodule

// Datapath RTL description for float64_add
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_float64_add(clock,
  reset,
  in_port_a,
  in_port_b,
  return_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE,
  selector_IN_UNBOUNDED_float64_add_428529_428746,
  selector_IN_UNBOUNDED_float64_add_428529_428926,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1,
  selector_MUX_322_reg_0_0_0_0,
  selector_MUX_323_reg_1_0_0_0,
  selector_MUX_324_reg_10_0_0_0,
  selector_MUX_326_reg_101_0_0_0,
  selector_MUX_336_reg_2_0_0_0,
  selector_MUX_358_reg_4_0_0_0,
  selector_MUX_358_reg_4_0_0_1,
  selector_MUX_358_reg_4_0_1_0,
  selector_MUX_369_reg_5_0_0_0,
  selector_MUX_369_reg_5_0_0_1,
  selector_MUX_372_reg_52_0_0_0,
  selector_MUX_373_reg_53_0_0_0,
  selector_MUX_380_reg_6_0_0_0,
  selector_MUX_384_reg_63_0_0_0,
  selector_MUX_385_reg_64_0_0_0,
  selector_MUX_385_reg_64_0_0_1,
  selector_MUX_385_reg_64_0_1_0,
  selector_MUX_413_reg_9_0_0_0,
  selector_MUX_416_reg_92_0_0_0,
  selector_MUX_416_reg_92_0_0_1,
  selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0,
  selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_1,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_2,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_3,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_4,
  selector_MUX_68_gimple_return_FU_105_i0_0_1_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_1_1,
  selector_MUX_68_gimple_return_FU_105_i0_0_2_0,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_100,
  wrenable_reg_101,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_31,
  wrenable_reg_32,
  wrenable_reg_33,
  wrenable_reg_34,
  wrenable_reg_35,
  wrenable_reg_36,
  wrenable_reg_37,
  wrenable_reg_38,
  wrenable_reg_39,
  wrenable_reg_4,
  wrenable_reg_40,
  wrenable_reg_41,
  wrenable_reg_42,
  wrenable_reg_43,
  wrenable_reg_44,
  wrenable_reg_45,
  wrenable_reg_46,
  wrenable_reg_47,
  wrenable_reg_48,
  wrenable_reg_49,
  wrenable_reg_5,
  wrenable_reg_50,
  wrenable_reg_51,
  wrenable_reg_52,
  wrenable_reg_53,
  wrenable_reg_54,
  wrenable_reg_55,
  wrenable_reg_56,
  wrenable_reg_57,
  wrenable_reg_58,
  wrenable_reg_59,
  wrenable_reg_6,
  wrenable_reg_60,
  wrenable_reg_61,
  wrenable_reg_62,
  wrenable_reg_63,
  wrenable_reg_64,
  wrenable_reg_65,
  wrenable_reg_66,
  wrenable_reg_67,
  wrenable_reg_68,
  wrenable_reg_69,
  wrenable_reg_7,
  wrenable_reg_70,
  wrenable_reg_71,
  wrenable_reg_72,
  wrenable_reg_73,
  wrenable_reg_74,
  wrenable_reg_75,
  wrenable_reg_76,
  wrenable_reg_77,
  wrenable_reg_78,
  wrenable_reg_79,
  wrenable_reg_8,
  wrenable_reg_80,
  wrenable_reg_81,
  wrenable_reg_82,
  wrenable_reg_83,
  wrenable_reg_84,
  wrenable_reg_85,
  wrenable_reg_86,
  wrenable_reg_87,
  wrenable_reg_88,
  wrenable_reg_89,
  wrenable_reg_9,
  wrenable_reg_90,
  wrenable_reg_91,
  wrenable_reg_92,
  wrenable_reg_93,
  wrenable_reg_94,
  wrenable_reg_95,
  wrenable_reg_96,
  wrenable_reg_97,
  wrenable_reg_98,
  wrenable_reg_99,
  OUT_CONDITION_float64_add_428529_428674,
  OUT_CONDITION_float64_add_428529_429767,
  OUT_CONDITION_float64_add_428529_429858,
  OUT_MULTIIF_float64_add_428529_431417,
  OUT_MULTIIF_float64_add_428529_431469,
  OUT_MULTIIF_float64_add_428529_431537,
  OUT_MULTIIF_float64_add_428529_431576,
  OUT_MULTIIF_float64_add_428529_431628,
  OUT_MULTIIF_float64_add_428529_431696,
  OUT_UNBOUNDED_float64_add_428529_428746,
  OUT_UNBOUNDED_float64_add_428529_428926);
  parameter MEM_var_428736_428529=1024,
    MEM_var_428960_428529=1024;
  // IN
  input clock;
  input reset;
  input [63:0] in_port_a;
  input [63:0] in_port_b;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  input selector_IN_UNBOUNDED_float64_add_428529_428746;
  input selector_IN_UNBOUNDED_float64_add_428529_428926;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1;
  input selector_MUX_322_reg_0_0_0_0;
  input selector_MUX_323_reg_1_0_0_0;
  input selector_MUX_324_reg_10_0_0_0;
  input selector_MUX_326_reg_101_0_0_0;
  input selector_MUX_336_reg_2_0_0_0;
  input selector_MUX_358_reg_4_0_0_0;
  input selector_MUX_358_reg_4_0_0_1;
  input selector_MUX_358_reg_4_0_1_0;
  input selector_MUX_369_reg_5_0_0_0;
  input selector_MUX_369_reg_5_0_0_1;
  input selector_MUX_372_reg_52_0_0_0;
  input selector_MUX_373_reg_53_0_0_0;
  input selector_MUX_380_reg_6_0_0_0;
  input selector_MUX_384_reg_63_0_0_0;
  input selector_MUX_385_reg_64_0_0_0;
  input selector_MUX_385_reg_64_0_0_1;
  input selector_MUX_385_reg_64_0_1_0;
  input selector_MUX_413_reg_9_0_0_0;
  input selector_MUX_416_reg_92_0_0_0;
  input selector_MUX_416_reg_92_0_0_1;
  input selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0;
  input selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0;
  input selector_MUX_68_gimple_return_FU_105_i0_0_0_0;
  input selector_MUX_68_gimple_return_FU_105_i0_0_0_1;
  input selector_MUX_68_gimple_return_FU_105_i0_0_0_2;
  input selector_MUX_68_gimple_return_FU_105_i0_0_0_3;
  input selector_MUX_68_gimple_return_FU_105_i0_0_0_4;
  input selector_MUX_68_gimple_return_FU_105_i0_0_1_0;
  input selector_MUX_68_gimple_return_FU_105_i0_0_1_1;
  input selector_MUX_68_gimple_return_FU_105_i0_0_2_0;
  input selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0;
  input selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1;
  input selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0;
  input selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0;
  input selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1;
  input selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0;
  input selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0;
  input selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1;
  input selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0;
  input selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0;
  input selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1;
  input selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_100;
  input wrenable_reg_101;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
  input wrenable_reg_15;
  input wrenable_reg_16;
  input wrenable_reg_17;
  input wrenable_reg_18;
  input wrenable_reg_19;
  input wrenable_reg_2;
  input wrenable_reg_20;
  input wrenable_reg_21;
  input wrenable_reg_22;
  input wrenable_reg_23;
  input wrenable_reg_24;
  input wrenable_reg_25;
  input wrenable_reg_26;
  input wrenable_reg_27;
  input wrenable_reg_28;
  input wrenable_reg_29;
  input wrenable_reg_3;
  input wrenable_reg_30;
  input wrenable_reg_31;
  input wrenable_reg_32;
  input wrenable_reg_33;
  input wrenable_reg_34;
  input wrenable_reg_35;
  input wrenable_reg_36;
  input wrenable_reg_37;
  input wrenable_reg_38;
  input wrenable_reg_39;
  input wrenable_reg_4;
  input wrenable_reg_40;
  input wrenable_reg_41;
  input wrenable_reg_42;
  input wrenable_reg_43;
  input wrenable_reg_44;
  input wrenable_reg_45;
  input wrenable_reg_46;
  input wrenable_reg_47;
  input wrenable_reg_48;
  input wrenable_reg_49;
  input wrenable_reg_5;
  input wrenable_reg_50;
  input wrenable_reg_51;
  input wrenable_reg_52;
  input wrenable_reg_53;
  input wrenable_reg_54;
  input wrenable_reg_55;
  input wrenable_reg_56;
  input wrenable_reg_57;
  input wrenable_reg_58;
  input wrenable_reg_59;
  input wrenable_reg_6;
  input wrenable_reg_60;
  input wrenable_reg_61;
  input wrenable_reg_62;
  input wrenable_reg_63;
  input wrenable_reg_64;
  input wrenable_reg_65;
  input wrenable_reg_66;
  input wrenable_reg_67;
  input wrenable_reg_68;
  input wrenable_reg_69;
  input wrenable_reg_7;
  input wrenable_reg_70;
  input wrenable_reg_71;
  input wrenable_reg_72;
  input wrenable_reg_73;
  input wrenable_reg_74;
  input wrenable_reg_75;
  input wrenable_reg_76;
  input wrenable_reg_77;
  input wrenable_reg_78;
  input wrenable_reg_79;
  input wrenable_reg_8;
  input wrenable_reg_80;
  input wrenable_reg_81;
  input wrenable_reg_82;
  input wrenable_reg_83;
  input wrenable_reg_84;
  input wrenable_reg_85;
  input wrenable_reg_86;
  input wrenable_reg_87;
  input wrenable_reg_88;
  input wrenable_reg_89;
  input wrenable_reg_9;
  input wrenable_reg_90;
  input wrenable_reg_91;
  input wrenable_reg_92;
  input wrenable_reg_93;
  input wrenable_reg_94;
  input wrenable_reg_95;
  input wrenable_reg_96;
  input wrenable_reg_97;
  input wrenable_reg_98;
  input wrenable_reg_99;
  // OUT
  output [63:0] return_port;
  output OUT_CONDITION_float64_add_428529_428674;
  output OUT_CONDITION_float64_add_428529_429767;
  output OUT_CONDITION_float64_add_428529_429858;
  output [4:0] OUT_MULTIIF_float64_add_428529_431417;
  output [1:0] OUT_MULTIIF_float64_add_428529_431469;
  output [3:0] OUT_MULTIIF_float64_add_428529_431537;
  output [2:0] OUT_MULTIIF_float64_add_428529_431576;
  output [1:0] OUT_MULTIIF_float64_add_428529_431628;
  output [3:0] OUT_MULTIIF_float64_add_428529_431696;
  output OUT_UNBOUNDED_float64_add_428529_428746;
  output OUT_UNBOUNDED_float64_add_428529_428926;
  // Component and signal declarations
  wire [127:0] Sproxy_out1_428736;
  wire null_out_signal_array_428736_0_Sout_DataRdy_0;
  wire null_out_signal_array_428736_0_Sout_DataRdy_1;
  wire null_out_signal_array_428736_0_Sout_DataRdy_2;
  wire null_out_signal_array_428736_0_Sout_DataRdy_3;
  wire [31:0] null_out_signal_array_428736_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428736_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428736_0_Sout_Rdata_ram_2;
  wire [31:0] null_out_signal_array_428736_0_Sout_Rdata_ram_3;
  wire [31:0] null_out_signal_array_428736_0_out1_1;
  wire [31:0] null_out_signal_array_428736_0_out1_2;
  wire [31:0] null_out_signal_array_428736_0_out1_3;
  wire null_out_signal_array_428960_0_Sout_DataRdy_0;
  wire null_out_signal_array_428960_0_Sout_DataRdy_1;
  wire null_out_signal_array_428960_0_Sout_DataRdy_2;
  wire null_out_signal_array_428960_0_Sout_DataRdy_3;
  wire [31:0] null_out_signal_array_428960_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428960_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428960_0_Sout_Rdata_ram_2;
  wire [31:0] null_out_signal_array_428960_0_Sout_Rdata_ram_3;
  wire [31:0] null_out_signal_array_428960_0_out1_1;
  wire [31:0] null_out_signal_array_428960_0_out1_2;
  wire [31:0] null_out_signal_array_428960_0_out1_3;
  wire [31:0] null_out_signal_array_428960_0_proxy_out1_0;
  wire [31:0] null_out_signal_array_428960_0_proxy_out1_1;
  wire [31:0] null_out_signal_array_428960_0_proxy_out1_2;
  wire [31:0] null_out_signal_array_428960_0_proxy_out1_3;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0;
  wire [31:0] out_IUdata_converter_FU_131_i0_fu_float64_add_428529_430308;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1;
  wire [10:0] out_MUX_322_reg_0_0_0_0;
  wire [10:0] out_MUX_323_reg_1_0_0_0;
  wire [62:0] out_MUX_324_reg_10_0_0_0;
  wire [31:0] out_MUX_326_reg_101_0_0_0;
  wire [10:0] out_MUX_336_reg_2_0_0_0;
  wire [62:0] out_MUX_358_reg_4_0_0_0;
  wire [62:0] out_MUX_358_reg_4_0_0_1;
  wire [62:0] out_MUX_358_reg_4_0_1_0;
  wire [62:0] out_MUX_369_reg_5_0_0_0;
  wire [62:0] out_MUX_369_reg_5_0_0_1;
  wire [10:0] out_MUX_372_reg_52_0_0_0;
  wire [63:0] out_MUX_373_reg_53_0_0_0;
  wire out_MUX_380_reg_6_0_0_0;
  wire [60:0] out_MUX_384_reg_63_0_0_0;
  wire [61:0] out_MUX_385_reg_64_0_0_0;
  wire [61:0] out_MUX_385_reg_64_0_0_1;
  wire [61:0] out_MUX_385_reg_64_0_1_0;
  wire [62:0] out_MUX_413_reg_9_0_0_0;
  wire [63:0] out_MUX_416_reg_92_0_0_0;
  wire [63:0] out_MUX_416_reg_92_0_0_1;
  wire [31:0] out_MUX_425_roundAndPackFloat64_231_i0_1_0_0;
  wire [63:0] out_MUX_426_roundAndPackFloat64_231_i0_2_0_0;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_0_0;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_0_1;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_0_2;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_0_3;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_0_4;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_1_0;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_1_1;
  wire [63:0] out_MUX_68_gimple_return_FU_105_i0_0_2_0;
  wire [63:0] out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0;
  wire [63:0] out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1;
  wire [63:0] out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0;
  wire [5:0] out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0;
  wire [5:0] out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1;
  wire [5:0] out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0;
  wire [62:0] out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0;
  wire [62:0] out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1;
  wire [62:0] out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0;
  wire [5:0] out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0;
  wire [5:0] out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1;
  wire [5:0] out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0;
  wire signed [63:0] out_UIdata_converter_FU_128_i0_fu_float64_add_428529_430299;
  wire signed [1:0] out_UIdata_converter_FU_130_i0_fu_float64_add_428529_430316;
  wire [5:0] out_UUdata_converter_FU_100_i0_fu_float64_add_428529_428855;
  wire [5:0] out_UUdata_converter_FU_106_i0_fu_float64_add_428529_429355;
  wire out_UUdata_converter_FU_109_i0_fu_float64_add_428529_429309;
  wire [10:0] out_UUdata_converter_FU_10_i0_fu_float64_add_428529_428633;
  wire out_UUdata_converter_FU_110_i0_fu_float64_add_428529_429306;
  wire [5:0] out_UUdata_converter_FU_111_i0_fu_float64_add_428529_429282;
  wire [5:0] out_UUdata_converter_FU_118_i0_fu_float64_add_428529_428801;
  wire out_UUdata_converter_FU_119_i0_fu_float64_add_428529_428818;
  wire out_UUdata_converter_FU_120_i0_fu_float64_add_428529_428815;
  wire out_UUdata_converter_FU_123_i0_fu_float64_add_428529_429766;
  wire [5:0] out_UUdata_converter_FU_124_i0_fu_float64_add_428529_428871;
  wire out_UUdata_converter_FU_129_i0_fu_float64_add_428529_428769;
  wire out_UUdata_converter_FU_132_i0_fu_float64_add_428529_428865;
  wire out_UUdata_converter_FU_133_i0_fu_float64_add_428529_428862;
  wire [5:0] out_UUdata_converter_FU_137_i0_fu_float64_add_428529_429332;
  wire out_UUdata_converter_FU_138_i0_fu_float64_add_428529_429349;
  wire out_UUdata_converter_FU_139_i0_fu_float64_add_428529_429346;
  wire [31:0] out_UUdata_converter_FU_151_i0_fu_float64_add_428529_429242;
  wire out_UUdata_converter_FU_152_i0_fu_float64_add_428529_431234;
  wire [5:0] out_UUdata_converter_FU_153_i0_fu_float64_add_428529_429389;
  wire out_UUdata_converter_FU_154_i0_fu_float64_add_428529_429857;
  wire [5:0] out_UUdata_converter_FU_155_i0_fu_float64_add_428529_429298;
  wire out_UUdata_converter_FU_157_i0_fu_float64_add_428529_429292;
  wire out_UUdata_converter_FU_158_i0_fu_float64_add_428529_429289;
  wire out_UUdata_converter_FU_46_i0_fu_float64_add_428529_429344;
  wire out_UUdata_converter_FU_47_i0_fu_float64_add_428529_429341;
  wire out_UUdata_converter_FU_48_i0_fu_float64_add_428529_429363;
  wire out_UUdata_converter_FU_49_i0_fu_float64_add_428529_429360;
  wire out_UUdata_converter_FU_4_i0_fu_float64_add_428529_428668;
  wire out_UUdata_converter_FU_51_i0_fu_float64_add_428529_428935;
  wire out_UUdata_converter_FU_52_i0_fu_float64_add_428529_429701;
  wire out_UUdata_converter_FU_54_i0_fu_float64_add_428529_428590;
  wire out_UUdata_converter_FU_55_i0_fu_float64_add_428529_428813;
  wire out_UUdata_converter_FU_56_i0_fu_float64_add_428529_428810;
  wire out_UUdata_converter_FU_57_i0_fu_float64_add_428529_428833;
  wire out_UUdata_converter_FU_58_i0_fu_float64_add_428529_428830;
  wire out_UUdata_converter_FU_59_i0_fu_float64_add_428529_429543;
  wire out_UUdata_converter_FU_83_i0_fu_float64_add_428529_429803;
  wire out_UUdata_converter_FU_89_i0_fu_float64_add_428529_428702;
  wire out_UUdata_converter_FU_8_i0_fu_float64_add_428529_428671;
  wire [5:0] out_UUdata_converter_FU_95_i0_fu_float64_add_428529_428824;
  wire out_UUdata_converter_FU_98_i0_fu_float64_add_428529_428883;
  wire out_UUdata_converter_FU_99_i0_fu_float64_add_428529_428880;
  wire [10:0] out_UUdata_converter_FU_9_i0_fu_float64_add_428529_428620;
  wire [10:0] out_addr_expr_FU_43_i0_fu_float64_add_428529_430463;
  wire [10:0] out_addr_expr_FU_53_i0_fu_float64_add_428529_430572;
  wire out_const_0;
  wire [6:0] out_const_1;
  wire [16:0] out_const_10;
  wire [24:0] out_const_11;
  wire [32:0] out_const_12;
  wire [51:0] out_const_13;
  wire [61:0] out_const_14;
  wire [62:0] out_const_15;
  wire [4:0] out_const_16;
  wire [3:0] out_const_17;
  wire [4:0] out_const_18;
  wire [4:0] out_const_19;
  wire out_const_2;
  wire [2:0] out_const_20;
  wire [3:0] out_const_21;
  wire [4:0] out_const_22;
  wire [4:0] out_const_23;
  wire [30:0] out_const_24;
  wire [3:0] out_const_25;
  wire [4:0] out_const_26;
  wire [4:0] out_const_27;
  wire [10:0] out_const_28;
  wire [10:0] out_const_29;
  wire [1:0] out_const_3;
  wire [1:0] out_const_30;
  wire [2:0] out_const_31;
  wire [3:0] out_const_32;
  wire [4:0] out_const_33;
  wire [4:0] out_const_34;
  wire [5:0] out_const_35;
  wire [3:0] out_const_36;
  wire [4:0] out_const_37;
  wire [5:0] out_const_38;
  wire [4:0] out_const_39;
  wire [2:0] out_const_4;
  wire [2:0] out_const_40;
  wire [3:0] out_const_41;
  wire [4:0] out_const_42;
  wire [4:0] out_const_43;
  wire [10:0] out_const_44;
  wire [42:0] out_const_45;
  wire [3:0] out_const_46;
  wire [4:0] out_const_47;
  wire [4:0] out_const_48;
  wire [7:0] out_const_49;
  wire [3:0] out_const_5;
  wire [31:0] out_const_50;
  wire [47:0] out_const_51;
  wire [5:0] out_const_52;
  wire [10:0] out_const_53;
  wire [11:0] out_const_54;
  wire [62:0] out_const_55;
  wire [63:0] out_const_56;
  wire [11:0] out_const_57;
  wire [63:0] out_const_58;
  wire [63:0] out_const_59;
  wire [4:0] out_const_6;
  wire [31:0] out_const_60;
  wire [50:0] out_const_61;
  wire [51:0] out_const_62;
  wire [62:0] out_const_63;
  wire [5:0] out_const_7;
  wire [6:0] out_const_8;
  wire [10:0] out_const_9;
  wire [3:0] out_conv_out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0_32_4;
  wire [5:0] out_conv_out_const_1_7_6;
  wire [31:0] out_conv_out_const_28_11_32;
  wire [31:0] out_conv_out_const_29_11_32;
  wire [63:0] out_conv_out_const_63_63_64;
  wire [63:0] out_conv_out_reg_12_reg_12_63_64;
  wire [31:0] out_conv_out_reg_1_reg_1_11_32;
  wire [62:0] out_conv_out_reg_35_reg_35_1_63;
  wire [61:0] out_conv_out_reg_39_reg_39_63_62;
  wire [62:0] out_conv_out_reg_68_reg_68_62_63;
  wire [63:0] out_conv_out_reg_68_reg_68_62_64;
  wire [31:0] out_conv_out_reg_6_reg_6_1_32;
  wire [61:0] out_conv_out_reg_85_reg_85_1_62;
  wire [62:0] out_conv_out_reg_86_reg_86_62_63;
  wire [63:0] out_conv_out_reg_86_reg_86_62_64;
  wire [63:0] out_conv_out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825_63_64;
  wire [61:0] out_conv_out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873_61_62;
  wire [62:0] out_conv_out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880_62_63;
  wire [62:0] out_conv_out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887_62_63;
  wire [60:0] out_conv_out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0_63_61;
  wire out_gt_expr_FU_64_0_64_159_i0_fu_float64_add_428529_430301;
  wire signed [31:0] out_lshift_expr_FU_32_0_32_160_i0_fu_float64_add_428529_430313;
  wire out_lut_expr_FU_101_i0_fu_float64_add_428529_431601;
  wire out_lut_expr_FU_102_i0_fu_float64_add_428529_431611;
  wire out_lut_expr_FU_107_i0_fu_float64_add_428529_431517;
  wire out_lut_expr_FU_108_i0_fu_float64_add_428529_431523;
  wire out_lut_expr_FU_112_i0_fu_float64_add_428529_431416;
  wire out_lut_expr_FU_113_i0_fu_float64_add_428529_431429;
  wire out_lut_expr_FU_114_i0_fu_float64_add_428529_431442;
  wire out_lut_expr_FU_115_i0_fu_float64_add_428529_431452;
  wire out_lut_expr_FU_134_i0_fu_float64_add_428529_431721;
  wire out_lut_expr_FU_142_i0_fu_float64_add_428529_431742;
  wire out_lut_expr_FU_44_i0_fu_float64_add_428529_430474;
  wire out_lut_expr_FU_45_i0_fu_float64_add_428529_431040;
  wire out_lut_expr_FU_50_i0_fu_float64_add_428529_432101;
  wire out_lut_expr_FU_60_i0_fu_float64_add_428529_432967;
  wire out_lut_expr_FU_61_i0_fu_float64_add_428529_432970;
  wire out_lut_expr_FU_62_i0_fu_float64_add_428529_432973;
  wire out_lut_expr_FU_63_i0_fu_float64_add_428529_432976;
  wire out_lut_expr_FU_64_i0_fu_float64_add_428529_432979;
  wire out_lut_expr_FU_65_i0_fu_float64_add_428529_432982;
  wire out_lut_expr_FU_66_i0_fu_float64_add_428529_431491;
  wire out_lut_expr_FU_67_i0_fu_float64_add_428529_432987;
  wire out_lut_expr_FU_68_i0_fu_float64_add_428529_431510;
  wire out_lut_expr_FU_69_i0_fu_float64_add_428529_432992;
  wire out_lut_expr_FU_70_i0_fu_float64_add_428529_431543;
  wire out_lut_expr_FU_71_i0_fu_float64_add_428529_431549;
  wire out_lut_expr_FU_72_i0_fu_float64_add_428529_431794;
  wire out_lut_expr_FU_73_i0_fu_float64_add_428529_431439;
  wire out_lut_expr_FU_74_i0_fu_float64_add_428529_431462;
  wire out_lut_expr_FU_75_i0_fu_float64_add_428529_431475;
  wire out_lut_expr_FU_76_i0_fu_float64_add_428529_431788;
  wire out_lut_expr_FU_77_i0_fu_float64_add_428529_431702;
  wire out_lut_expr_FU_78_i0_fu_float64_add_428529_431708;
  wire out_lut_expr_FU_79_i0_fu_float64_add_428529_431767;
  wire out_lut_expr_FU_7_i0_fu_float64_add_428529_430231;
  wire out_lut_expr_FU_80_i0_fu_float64_add_428529_431621;
  wire out_lut_expr_FU_81_i0_fu_float64_add_428529_431634;
  wire out_lut_expr_FU_82_i0_fu_float64_add_428529_431773;
  wire out_lut_expr_FU_84_i0_fu_float64_add_428529_431372;
  wire out_lut_expr_FU_85_i0_fu_float64_add_428529_433010;
  wire out_lut_expr_FU_86_i0_fu_float64_add_428529_431385;
  wire out_lut_expr_FU_87_i0_fu_float64_add_428529_431391;
  wire out_lut_expr_FU_88_i0_fu_float64_add_428529_432598;
  wire out_lut_expr_FU_90_i0_fu_float64_add_428529_431569;
  wire out_lut_expr_FU_91_i0_fu_float64_add_428529_431582;
  wire out_lut_expr_FU_92_i0_fu_float64_add_428529_431588;
  wire out_lut_expr_FU_93_i0_fu_float64_add_428529_431779;
  wire out_lut_expr_FU_96_i0_fu_float64_add_428529_431676;
  wire out_lut_expr_FU_97_i0_fu_float64_add_428529_431682;
  wire [3:0] out_multi_read_cond_FU_103_i0_fu_float64_add_428529_431696;
  wire [3:0] out_multi_read_cond_FU_116_i0_fu_float64_add_428529_431537;
  wire [2:0] out_multi_read_cond_FU_121_i0_fu_float64_add_428529_431576;
  wire [1:0] out_multi_read_cond_FU_135_i0_fu_float64_add_428529_431628;
  wire [4:0] out_multi_read_cond_FU_140_i0_fu_float64_add_428529_431417;
  wire [1:0] out_multi_read_cond_FU_143_i0_fu_float64_add_428529_431469;
  wire out_read_cond_FU_125_i0_fu_float64_add_428529_429767;
  wire out_read_cond_FU_156_i0_fu_float64_add_428529_429858;
  wire out_read_cond_FU_94_i0_fu_float64_add_428529_428674;
  wire [10:0] out_reg_0_reg_0;
  wire [31:0] out_reg_100_reg_100;
  wire [31:0] out_reg_101_reg_101;
  wire [62:0] out_reg_10_reg_10;
  wire out_reg_11_reg_11;
  wire [62:0] out_reg_12_reg_12;
  wire out_reg_13_reg_13;
  wire [63:0] out_reg_14_reg_14;
  wire out_reg_15_reg_15;
  wire [10:0] out_reg_16_reg_16;
  wire [10:0] out_reg_17_reg_17;
  wire [51:0] out_reg_18_reg_18;
  wire [51:0] out_reg_19_reg_19;
  wire [10:0] out_reg_1_reg_1;
  wire out_reg_20_reg_20;
  wire out_reg_21_reg_21;
  wire out_reg_22_reg_22;
  wire out_reg_23_reg_23;
  wire out_reg_24_reg_24;
  wire out_reg_25_reg_25;
  wire out_reg_26_reg_26;
  wire [63:0] out_reg_27_reg_27;
  wire out_reg_28_reg_28;
  wire [63:0] out_reg_29_reg_29;
  wire [10:0] out_reg_2_reg_2;
  wire out_reg_30_reg_30;
  wire [63:0] out_reg_31_reg_31;
  wire [52:0] out_reg_32_reg_32;
  wire out_reg_33_reg_33;
  wire [31:0] out_reg_34_reg_34;
  wire out_reg_35_reg_35;
  wire [62:0] out_reg_36_reg_36;
  wire [5:0] out_reg_37_reg_37;
  wire [31:0] out_reg_38_reg_38;
  wire [62:0] out_reg_39_reg_39;
  wire [10:0] out_reg_3_reg_3;
  wire [5:0] out_reg_40_reg_40;
  wire [31:0] out_reg_41_reg_41;
  wire [5:0] out_reg_42_reg_42;
  wire out_reg_43_reg_43;
  wire out_reg_44_reg_44;
  wire out_reg_45_reg_45;
  wire out_reg_46_reg_46;
  wire [31:0] out_reg_47_reg_47;
  wire [31:0] out_reg_48_reg_48;
  wire out_reg_49_reg_49;
  wire [62:0] out_reg_4_reg_4;
  wire [5:0] out_reg_50_reg_50;
  wire [31:0] out_reg_51_reg_51;
  wire [10:0] out_reg_52_reg_52;
  wire [63:0] out_reg_53_reg_53;
  wire [9:0] out_reg_54_reg_54;
  wire [1:0] out_reg_55_reg_55;
  wire [28:0] out_reg_56_reg_56;
  wire [31:0] out_reg_57_reg_57;
  wire [5:0] out_reg_58_reg_58;
  wire [31:0] out_reg_59_reg_59;
  wire [62:0] out_reg_5_reg_5;
  wire [63:0] out_reg_60_reg_60;
  wire [63:0] out_reg_61_reg_61;
  wire [31:0] out_reg_62_reg_62;
  wire [60:0] out_reg_63_reg_63;
  wire [61:0] out_reg_64_reg_64;
  wire [63:0] out_reg_65_reg_65;
  wire out_reg_66_reg_66;
  wire out_reg_67_reg_67;
  wire [61:0] out_reg_68_reg_68;
  wire out_reg_69_reg_69;
  wire out_reg_6_reg_6;
  wire [53:0] out_reg_70_reg_70;
  wire [51:0] out_reg_71_reg_71;
  wire [51:0] out_reg_72_reg_72;
  wire out_reg_73_reg_73;
  wire out_reg_74_reg_74;
  wire out_reg_75_reg_75;
  wire out_reg_76_reg_76;
  wire out_reg_77_reg_77;
  wire out_reg_78_reg_78;
  wire [63:0] out_reg_79_reg_79;
  wire [31:0] out_reg_7_reg_7;
  wire out_reg_80_reg_80;
  wire [63:0] out_reg_81_reg_81;
  wire out_reg_82_reg_82;
  wire [52:0] out_reg_83_reg_83;
  wire [31:0] out_reg_84_reg_84;
  wire out_reg_85_reg_85;
  wire [61:0] out_reg_86_reg_86;
  wire [5:0] out_reg_87_reg_87;
  wire [31:0] out_reg_88_reg_88;
  wire [5:0] out_reg_89_reg_89;
  wire out_reg_8_reg_8;
  wire [31:0] out_reg_90_reg_90;
  wire [5:0] out_reg_91_reg_91;
  wire [63:0] out_reg_92_reg_92;
  wire out_reg_93_reg_93;
  wire out_reg_94_reg_94;
  wire [63:0] out_reg_95_reg_95;
  wire [31:0] out_reg_96_reg_96;
  wire out_reg_97_reg_97;
  wire [5:0] out_reg_98_reg_98;
  wire [31:0] out_reg_99_reg_99;
  wire [62:0] out_reg_9_reg_9;
  wire [63:0] out_roundAndPackFloat64_231_i0_roundAndPackFloat64_231_i0;
  wire signed [0:0] out_rshift_expr_FU_32_0_32_161_i0_fu_float64_add_428529_430304;
  wire [10:0] out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617;
  wire [10:0] out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630;
  wire [11:0] out_ui_bit_and_expr_FU_16_0_16_163_i0_fu_float64_add_428529_429720;
  wire [11:0] out_ui_bit_and_expr_FU_16_0_16_163_i1_fu_float64_add_428529_429744;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_164_i0_fu_float64_add_428529_428553;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_164_i1_fu_float64_add_428529_428567;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_164_i2_fu_float64_add_428529_428643;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_164_i3_fu_float64_add_428529_428650;
  wire [50:0] out_ui_bit_and_expr_FU_64_0_64_165_i0_fu_float64_add_428529_429725;
  wire [50:0] out_ui_bit_and_expr_FU_64_0_64_165_i1_fu_float64_add_428529_429749;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_166_i0_fu_float64_add_428529_428827;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_166_i1_fu_float64_add_428529_428874;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_166_i2_fu_float64_add_428529_429301;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_166_i3_fu_float64_add_428529_429358;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_167_i0_fu_float64_add_428529_429372;
  wire [63:0] out_ui_bit_ior_expr_FU_0_64_64_168_i0_fu_float64_add_428529_428591;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i0_fu_float64_add_428529_428739;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i1_fu_float64_add_428529_428896;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i2_fu_float64_add_428529_428908;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i3_fu_float64_add_428529_428920;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i4_fu_float64_add_428529_429397;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i5_fu_float64_add_428529_429407;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_169_i6_fu_float64_add_428529_429419;
  wire [62:0] out_ui_bit_ior_expr_FU_64_0_64_170_i0_fu_float64_add_428529_428544;
  wire [62:0] out_ui_bit_ior_expr_FU_64_0_64_170_i1_fu_float64_add_428529_429263;
  wire [62:0] out_ui_bit_ior_expr_FU_64_0_64_170_i2_fu_float64_add_428529_429317;
  wire [62:0] out_ui_bit_ior_expr_FU_64_0_64_170_i3_fu_float64_add_428529_429368;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_171_i0_fu_float64_add_428529_428787;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_171_i1_fu_float64_add_428529_428838;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_171_i2_fu_float64_add_428529_428853;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_172_i0_fu_float64_add_428529_429540;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_172_i1_fu_float64_add_428529_429695;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_173_i0_fu_float64_add_428529_429727;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_173_i1_fu_float64_add_428529_429756;
  wire [60:0] out_ui_bit_ior_expr_FU_64_64_64_174_i0_fu_float64_add_428529_428575;
  wire [61:0] out_ui_bit_ior_expr_FU_64_64_64_174_i1_fu_float64_add_428529_428656;
  wire [60:0] out_ui_bit_ior_expr_FU_64_64_64_174_i2_fu_float64_add_428529_428794;
  wire [61:0] out_ui_bit_ior_expr_FU_64_64_64_174_i3_fu_float64_add_428529_428843;
  wire [62:0] out_ui_bit_ior_expr_FU_64_64_64_174_i4_fu_float64_add_428529_429270;
  wire [62:0] out_ui_bit_ior_expr_FU_64_64_64_174_i5_fu_float64_add_428529_429325;
  wire [4:0] out_ui_bit_ior_expr_FU_8_0_8_175_i0_fu_float64_add_428529_429380;
  wire [0:0] out_ui_bit_xor_expr_FU_1_0_1_176_i0_fu_float64_add_428529_429705;
  wire [31:0] out_ui_bit_xor_expr_FU_32_0_32_177_i0_fu_float64_add_428529_428946;
  wire [10:0] out_ui_cond_expr_FU_16_16_16_16_178_i0_fu_float64_add_428529_431261;
  wire [10:0] out_ui_cond_expr_FU_16_16_16_16_178_i1_fu_float64_add_428529_431263;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i0_fu_float64_add_428529_429220;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i1_fu_float64_add_428529_429231;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i2_fu_float64_add_428529_429245;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i3_fu_float64_add_428529_429384;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i4_fu_float64_add_428529_431716;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_179_i5_fu_float64_add_428529_431762;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_180_i0_fu_float64_add_428529_428835;
  wire [62:0] out_ui_cond_expr_FU_64_64_64_64_180_i10_fu_float64_add_428529_431754;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_180_i11_fu_float64_add_428529_431764;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i12_fu_float64_add_428529_431770;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i13_fu_float64_add_428529_431776;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i14_fu_float64_add_428529_431782;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i15_fu_float64_add_428529_431785;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i16_fu_float64_add_428529_431791;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i17_fu_float64_add_428529_431797;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i1_fu_float64_add_428529_428888;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_180_i2_fu_float64_add_428529_429365;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i4_fu_float64_add_428529_429729;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_180_i5_fu_float64_add_428529_431714;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_180_i6_fu_float64_add_428529_431718;
  wire [60:0] out_ui_cond_expr_FU_64_64_64_64_180_i7_fu_float64_add_428529_431724;
  wire [60:0] out_ui_cond_expr_FU_64_64_64_64_180_i8_fu_float64_add_428529_431733;
  wire [62:0] out_ui_cond_expr_FU_64_64_64_64_180_i9_fu_float64_add_428529_431745;
  wire [1:0] out_ui_cond_expr_FU_8_8_8_8_181_i0_fu_float64_add_428529_429376;
  wire out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217;
  wire out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427;
  wire out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220;
  wire out_ui_eq_expr_FU_16_0_16_183_i1_fu_float64_add_428529_430580;
  wire out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444;
  wire out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450;
  wire out_ui_eq_expr_FU_32_0_32_185_i0_fu_float64_add_428529_430290;
  wire out_ui_eq_expr_FU_32_0_32_185_i1_fu_float64_add_428529_430336;
  wire out_ui_eq_expr_FU_32_0_32_185_i2_fu_float64_add_428529_430491;
  wire out_ui_eq_expr_FU_32_0_32_185_i3_fu_float64_add_428529_430618;
  wire out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222;
  wire out_ui_eq_expr_FU_64_0_64_186_i1_fu_float64_add_428529_430228;
  wire out_ui_eq_expr_FU_64_0_64_186_i2_fu_float64_add_428529_430249;
  wire out_ui_eq_expr_FU_64_0_64_186_i3_fu_float64_add_428529_430327;
  wire out_ui_eq_expr_FU_64_0_64_186_i4_fu_float64_add_428529_430482;
  wire out_ui_eq_expr_FU_64_0_64_186_i5_fu_float64_add_428529_430577;
  wire out_ui_extract_bit_expr_FU_11_i0_fu_float64_add_428529_432639;
  wire out_ui_extract_bit_expr_FU_12_i0_fu_float64_add_428529_432643;
  wire out_ui_extract_bit_expr_FU_13_i0_fu_float64_add_428529_432647;
  wire out_ui_extract_bit_expr_FU_14_i0_fu_float64_add_428529_432651;
  wire out_ui_extract_bit_expr_FU_15_i0_fu_float64_add_428529_432655;
  wire out_ui_extract_bit_expr_FU_16_i0_fu_float64_add_428529_432659;
  wire out_ui_extract_bit_expr_FU_17_i0_fu_float64_add_428529_432663;
  wire out_ui_extract_bit_expr_FU_18_i0_fu_float64_add_428529_432667;
  wire out_ui_extract_bit_expr_FU_19_i0_fu_float64_add_428529_432671;
  wire out_ui_extract_bit_expr_FU_20_i0_fu_float64_add_428529_432675;
  wire out_ui_extract_bit_expr_FU_21_i0_fu_float64_add_428529_432679;
  wire out_ui_extract_bit_expr_FU_22_i0_fu_float64_add_428529_432683;
  wire out_ui_extract_bit_expr_FU_23_i0_fu_float64_add_428529_432687;
  wire out_ui_extract_bit_expr_FU_24_i0_fu_float64_add_428529_432691;
  wire out_ui_extract_bit_expr_FU_25_i0_fu_float64_add_428529_432695;
  wire out_ui_extract_bit_expr_FU_26_i0_fu_float64_add_428529_432699;
  wire out_ui_extract_bit_expr_FU_27_i0_fu_float64_add_428529_432703;
  wire out_ui_extract_bit_expr_FU_28_i0_fu_float64_add_428529_432707;
  wire out_ui_extract_bit_expr_FU_29_i0_fu_float64_add_428529_432711;
  wire out_ui_extract_bit_expr_FU_30_i0_fu_float64_add_428529_432715;
  wire out_ui_extract_bit_expr_FU_31_i0_fu_float64_add_428529_432719;
  wire out_ui_extract_bit_expr_FU_32_i0_fu_float64_add_428529_432723;
  wire out_ui_extract_bit_expr_FU_33_i0_fu_float64_add_428529_432727;
  wire out_ui_extract_bit_expr_FU_34_i0_fu_float64_add_428529_432731;
  wire out_ui_extract_bit_expr_FU_35_i0_fu_float64_add_428529_432735;
  wire out_ui_extract_bit_expr_FU_36_i0_fu_float64_add_428529_432739;
  wire out_ui_extract_bit_expr_FU_37_i0_fu_float64_add_428529_432743;
  wire out_ui_extract_bit_expr_FU_38_i0_fu_float64_add_428529_432747;
  wire out_ui_extract_bit_expr_FU_39_i0_fu_float64_add_428529_432751;
  wire out_ui_extract_bit_expr_FU_40_i0_fu_float64_add_428529_432755;
  wire out_ui_extract_bit_expr_FU_41_i0_fu_float64_add_428529_432759;
  wire out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763;
  wire out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941;
  wire out_ui_extract_bit_expr_FU_6_i0_fu_float64_add_428529_432945;
  wire [9:0] out_ui_lshift_expr_FU_16_0_16_187_i0_fu_float64_add_428529_430565;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_188_i0_fu_float64_add_428529_429228;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_189_i0_fu_float64_add_428529_429239;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_190_i0_fu_float64_add_428529_431149;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_191_i0_fu_float64_add_428529_431238;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_192_i0_fu_float64_add_428529_428557;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_192_i1_fu_float64_add_428529_428570;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_193_i0_fu_float64_add_428529_428646;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_193_i1_fu_float64_add_428529_428653;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_194_i0_fu_float64_add_428529_428777;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_194_i1_fu_float64_add_428529_429754;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_195_i0_fu_float64_add_428529_429698;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_196_i1_fu_float64_add_428529_430840;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_196_i4_fu_float64_add_428529_430946;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_196_i5_fu_float64_add_428529_431866;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_197_i0_fu_float64_add_428529_430849;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_197_i1_fu_float64_add_428529_430954;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_198_i2_fu_float64_add_428529_431064;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_198_i3_fu_float64_add_428529_431876;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_199_i0_fu_float64_add_428529_431020;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_199_i1_fu_float64_add_428529_431030;
  wire [63:0] out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0;
  wire [63:0] out_ui_lshift_expr_FU_64_64_64_200_i1_fu_float64_add_428529_429295;
  wire [4:0] out_ui_lshift_expr_FU_8_0_8_201_i0_fu_float64_add_428529_431114;
  wire [4:0] out_ui_lshift_expr_FU_8_0_8_202_i0_fu_float64_add_428529_431133;
  wire out_ui_lt_expr_FU_32_0_32_203_i0_fu_float64_add_428529_430293;
  wire out_ui_lt_expr_FU_32_0_32_203_i1_fu_float64_add_428529_430374;
  wire out_ui_lt_expr_FU_32_0_32_203_i2_fu_float64_add_428529_430529;
  wire out_ui_lt_expr_FU_32_0_32_203_i3_fu_float64_add_428529_430621;
  wire out_ui_lt_expr_FU_32_0_32_204_i0_fu_float64_add_428529_430544;
  wire out_ui_lt_expr_FU_32_0_32_205_i0_fu_float64_add_428529_430553;
  wire out_ui_lt_expr_FU_64_0_64_206_i0_fu_float64_add_428529_430470;
  wire out_ui_lt_expr_FU_64_0_64_207_i0_fu_float64_add_428529_430538;
  wire out_ui_lt_expr_FU_64_64_64_208_i0_fu_float64_add_428529_430225;
  wire out_ui_lt_expr_FU_64_64_64_208_i1_fu_float64_add_428529_430479;
  wire [31:0] out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672;
  wire [63:0] out_ui_minus_expr_FU_64_64_64_210_i0_fu_float64_add_428529_429257;
  wire [63:0] out_ui_minus_expr_FU_64_64_64_210_i1_fu_float64_add_428529_429311;
  wire out_ui_ne_expr_FU_64_0_64_211_i0_fu_float64_add_428529_430318;
  wire out_ui_ne_expr_FU_64_0_64_211_i1_fu_float64_add_428529_430377;
  wire out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447;
  wire out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453;
  wire out_ui_ne_expr_FU_64_0_64_211_i4_fu_float64_add_428529_430532;
  wire out_ui_ne_expr_FU_64_0_64_211_i5_fu_float64_add_428529_430624;
  wire out_ui_ne_expr_FU_64_0_64_212_i0_fu_float64_add_428529_430321;
  wire out_ui_ne_expr_FU_64_0_64_212_i1_fu_float64_add_428529_430380;
  wire out_ui_ne_expr_FU_64_0_64_212_i2_fu_float64_add_428529_430535;
  wire out_ui_ne_expr_FU_64_0_64_212_i3_fu_float64_add_428529_430627;
  wire [31:0] out_ui_negate_expr_FU_32_32_213_i0_fu_float64_add_428529_428804;
  wire [31:0] out_ui_negate_expr_FU_32_32_213_i1_fu_float64_add_428529_429335;
  wire [5:0] out_ui_negate_expr_FU_8_8_214_i0_fu_float64_add_428529_428877;
  wire [5:0] out_ui_negate_expr_FU_8_8_214_i1_fu_float64_add_428529_429304;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_216_i0_fu_float64_add_428529_428754;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_216_i1_fu_float64_add_428529_428807;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_216_i2_fu_float64_add_428529_428937;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_216_i3_fu_float64_add_428529_428949;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_216_i4_fu_float64_add_428529_429338;
  wire [28:0] out_ui_plus_expr_FU_32_32_32_216_i5_fu_float64_add_428529_431146;
  wire [62:0] out_ui_plus_expr_FU_64_64_64_217_i0_fu_float64_add_428529_428781;
  wire [53:0] out_ui_plus_expr_FU_64_64_64_217_i1_fu_float64_add_428529_430822;
  wire [52:0] out_ui_plus_expr_FU_64_64_64_217_i2_fu_float64_add_428529_430837;
  wire [10:0] out_ui_pointer_plus_expr_FU_16_16_16_218_i0_fu_float64_add_428529_428956;
  wire [7:0] out_ui_rshift_expr_FU_32_0_32_219_i0_fu_float64_add_428529_429216;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_220_i0_fu_float64_add_428529_431143;
  wire [0:0] out_ui_rshift_expr_FU_32_0_32_221_i0_fu_float64_add_428529_431241;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_222_i0_fu_float64_add_428529_428589;
  wire [10:0] out_ui_rshift_expr_FU_64_0_64_223_i0_fu_float64_add_428529_428624;
  wire [10:0] out_ui_rshift_expr_FU_64_0_64_223_i1_fu_float64_add_428529_428636;
  wire [0:0] out_ui_rshift_expr_FU_64_0_64_224_i0_fu_float64_add_428529_428667;
  wire [31:0] out_ui_rshift_expr_FU_64_0_64_225_i0_fu_float64_add_428529_429370;
  wire [53:0] out_ui_rshift_expr_FU_64_0_64_226_i0_fu_float64_add_428529_430816;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_226_i1_fu_float64_add_428529_430829;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_226_i2_fu_float64_add_428529_430832;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_226_i3_fu_float64_add_428529_430835;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_226_i4_fu_float64_add_428529_430862;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_226_i5_fu_float64_add_428529_430869;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_226_i6_fu_float64_add_428529_430929;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_226_i7_fu_float64_add_428529_430942;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_226_i8_fu_float64_add_428529_430985;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_226_i9_fu_float64_add_428529_431862;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_227_i0_fu_float64_add_428529_430853;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_227_i1_fu_float64_add_428529_430856;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_227_i2_fu_float64_add_428529_430859;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_227_i3_fu_float64_add_428529_430876;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_227_i4_fu_float64_add_428529_430883;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_227_i5_fu_float64_add_428529_431060;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_227_i6_fu_float64_add_428529_431096;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_227_i7_fu_float64_add_428529_431190;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_227_i8_fu_float64_add_428529_431872;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_228_i0_fu_float64_add_428529_431016;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_228_i1_fu_float64_add_428529_431023;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_228_i2_fu_float64_add_428529_431026;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_228_i3_fu_float64_add_428529_431033;
  wire [62:0] out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0;
  wire [1:0] out_ui_rshift_expr_FU_8_0_8_230_i0_fu_float64_add_428529_431126;
  wire [1:0] out_ui_rshift_expr_FU_8_0_8_230_i1_fu_float64_add_428529_431129;
  wire [1:0] out_ui_rshift_expr_FU_8_0_8_230_i2_fu_float64_add_428529_431140;
  wire [62:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2;
  wire [62:0] out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3;
  wire [62:0] out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4;
  wire [62:0] out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5;
  wire [31:0] out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6;
  wire [31:0] out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_8;
  wire [61:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_9;
  wire [61:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_10;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_11;
  wire [31:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_12;
  wire [63:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_13;
  wire [62:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_14;
  wire [31:0] out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_15;
  wire s_done_roundAndPackFloat64_231_i0;
  wire s_roundAndPackFloat64_231_i00;
  wire [127:0] sig_out_vector_bus_mergerproxy_in10_;
  wire [43:0] sig_out_vector_bus_mergerproxy_in2r1_;
  wire [43:0] sig_out_vector_bus_mergerproxy_in2w2_;
  wire [23:0] sig_out_vector_bus_mergerproxy_in3r3_;
  wire [23:0] sig_out_vector_bus_mergerproxy_in3w4_;
  wire [3:0] sig_out_vector_bus_mergerproxy_in4r5_;
  wire [3:0] sig_out_vector_bus_mergerproxy_in4w6_;
  wire [3:0] sig_out_vector_bus_mergerproxy_sel_LOAD7_;
  wire [3:0] sig_out_vector_bus_mergerproxy_sel_STORE8_;
  
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in2(out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .in1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7),
    .in2(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_8));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .in1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_11),
    .in2(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_12));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3),
    .in1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_15),
    .in2(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .in1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .in2(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1),
    .in1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3),
    .in2(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0));
  MUX_GATE #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) MUX_322_reg_0_0_0_0 (.out1(out_MUX_322_reg_0_0_0_0),
    .sel(selector_MUX_322_reg_0_0_0_0),
    .in1(out_reg_1_reg_1),
    .in2(out_ui_cond_expr_FU_16_16_16_16_178_i0_fu_float64_add_428529_431261));
  MUX_GATE #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) MUX_323_reg_1_0_0_0 (.out1(out_MUX_323_reg_1_0_0_0),
    .sel(selector_MUX_323_reg_1_0_0_0),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_324_reg_10_0_0_0 (.out1(out_MUX_324_reg_10_0_0_0),
    .sel(selector_MUX_324_reg_10_0_0_0),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_170_i2_fu_float64_add_428529_429317),
    .in2(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_326_reg_101_0_0_0 (.out1(out_MUX_326_reg_101_0_0_0),
    .sel(selector_MUX_326_reg_101_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i0_fu_float64_add_428529_428754),
    .in2(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1));
  MUX_GATE #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) MUX_336_reg_2_0_0_0 (.out1(out_MUX_336_reg_2_0_0_0),
    .sel(selector_MUX_336_reg_2_0_0_0),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_cond_expr_FU_16_16_16_16_178_i1_fu_float64_add_428529_431263));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_358_reg_4_0_0_0 (.out1(out_MUX_358_reg_4_0_0_0),
    .sel(selector_MUX_358_reg_4_0_0_0),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_174_i4_fu_float64_add_428529_429270),
    .in2(out_conv_out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887_62_63));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_358_reg_4_0_0_1 (.out1(out_MUX_358_reg_4_0_0_1),
    .sel(selector_MUX_358_reg_4_0_0_1),
    .in1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3),
    .in2(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_358_reg_4_0_1_0 (.out1(out_MUX_358_reg_4_0_1_0),
    .sel(selector_MUX_358_reg_4_0_1_0),
    .in1(out_MUX_358_reg_4_0_0_0),
    .in2(out_MUX_358_reg_4_0_0_1));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_369_reg_5_0_0_0 (.out1(out_MUX_369_reg_5_0_0_0),
    .sel(selector_MUX_369_reg_5_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i10_fu_float64_add_428529_431754),
    .in2(out_conv_out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880_62_63));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_369_reg_5_0_0_1 (.out1(out_MUX_369_reg_5_0_0_1),
    .sel(selector_MUX_369_reg_5_0_0_1),
    .in1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_14),
    .in2(out_MUX_369_reg_5_0_0_0));
  MUX_GATE #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) MUX_372_reg_52_0_0_0 (.out1(out_MUX_372_reg_52_0_0_0),
    .sel(selector_MUX_372_reg_52_0_0_0),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_0_reg_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_373_reg_53_0_0_0 (.out1(out_MUX_373_reg_53_0_0_0),
    .sel(selector_MUX_373_reg_53_0_0_0),
    .in1(out_ui_minus_expr_FU_64_64_64_210_i0_fu_float64_add_428529_429257),
    .in2(out_ui_minus_expr_FU_64_64_64_210_i1_fu_float64_add_428529_429311));
  MUX_GATE #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) MUX_380_reg_6_0_0_0 (.out1(out_MUX_380_reg_6_0_0_0),
    .sel(selector_MUX_380_reg_6_0_0_0),
    .in1(out_reg_8_reg_8),
    .in2(out_UUdata_converter_FU_4_i0_fu_float64_add_428529_428668));
  MUX_GATE #(.BITSIZE_in1(61),
    .BITSIZE_in2(61),
    .BITSIZE_out1(61)) MUX_384_reg_63_0_0_0 (.out1(out_MUX_384_reg_63_0_0_0),
    .sel(selector_MUX_384_reg_63_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i8_fu_float64_add_428529_431733),
    .in2(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_385_reg_64_0_0_0 (.out1(out_MUX_385_reg_64_0_0_0),
    .sel(selector_MUX_385_reg_64_0_0_0),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_174_i3_fu_float64_add_428529_428843),
    .in2(out_conv_out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873_61_62));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_385_reg_64_0_0_1 (.out1(out_MUX_385_reg_64_0_0_1),
    .sel(selector_MUX_385_reg_64_0_0_1),
    .in1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_9),
    .in2(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_10));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_385_reg_64_0_1_0 (.out1(out_MUX_385_reg_64_0_1_0),
    .sel(selector_MUX_385_reg_64_0_1_0),
    .in1(out_MUX_385_reg_64_0_0_0),
    .in2(out_MUX_385_reg_64_0_0_1));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_413_reg_9_0_0_0 (.out1(out_MUX_413_reg_9_0_0_0),
    .sel(selector_MUX_413_reg_9_0_0_0),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_170_i1_fu_float64_add_428529_429263),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_416_reg_92_0_0_0 (.out1(out_MUX_416_reg_92_0_0_0),
    .sel(selector_MUX_416_reg_92_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i1_fu_float64_add_428529_428888),
    .in2(out_conv_out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825_63_64));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_416_reg_92_0_0_1 (.out1(out_MUX_416_reg_92_0_0_1),
    .sel(selector_MUX_416_reg_92_0_0_1),
    .in1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_13),
    .in2(out_MUX_416_reg_92_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_425_roundAndPackFloat64_231_i0_1_0_0 (.out1(out_MUX_425_roundAndPackFloat64_231_i0_1_0_0),
    .sel(selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0),
    .in1(out_reg_59_reg_59),
    .in2(out_reg_101_reg_101));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_426_roundAndPackFloat64_231_i0_2_0_0 (.out1(out_MUX_426_roundAndPackFloat64_231_i0_2_0_0),
    .sel(selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0),
    .in1(out_reg_92_reg_92),
    .in2(out_reg_60_reg_60));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_0_0 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_0_0),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_0_0),
    .in1(out_reg_95_reg_95),
    .in2(out_reg_81_reg_81));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_0_1 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_0_1),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_0_1),
    .in1(out_reg_79_reg_79),
    .in2(out_reg_61_reg_61));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_0_2 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_0_2),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_0_2),
    .in1(out_reg_31_reg_31),
    .in2(out_reg_29_reg_29));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_0_3 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_0_3),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_0_3),
    .in1(out_reg_27_reg_27),
    .in2(out_reg_14_reg_14));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_0_4 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_0_4),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_0_4),
    .in1(out_conv_out_const_63_63_64),
    .in2(out_MUX_68_gimple_return_FU_105_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_1_0 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_1_0),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_1_0),
    .in1(out_MUX_68_gimple_return_FU_105_i0_0_0_1),
    .in2(out_MUX_68_gimple_return_FU_105_i0_0_0_2));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_1_1 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_1_1),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_1_1),
    .in1(out_MUX_68_gimple_return_FU_105_i0_0_0_3),
    .in2(out_MUX_68_gimple_return_FU_105_i0_0_0_4));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_68_gimple_return_FU_105_i0_0_2_0 (.out1(out_MUX_68_gimple_return_FU_105_i0_0_2_0),
    .sel(selector_MUX_68_gimple_return_FU_105_i0_0_2_0),
    .in1(out_MUX_68_gimple_return_FU_105_i0_0_1_0),
    .in2(out_MUX_68_gimple_return_FU_105_i0_0_1_1));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0 (.out1(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0),
    .sel(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0),
    .in1(out_conv_out_reg_86_reg_86_62_64),
    .in2(out_conv_out_reg_68_reg_68_62_64));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1 (.out1(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1),
    .sel(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1),
    .in1(out_reg_53_reg_53),
    .in2(out_conv_out_reg_12_reg_12_63_64));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0 (.out1(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0),
    .sel(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0),
    .in1(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0),
    .in2(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0 (.out1(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0),
    .sel(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0),
    .in1(out_reg_91_reg_91),
    .in2(out_reg_89_reg_89));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1 (.out1(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1),
    .sel(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1),
    .in1(out_reg_58_reg_58),
    .in2(out_reg_42_reg_42));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0 (.out1(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0),
    .sel(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0),
    .in1(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0),
    .in2(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0 (.out1(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0),
    .sel(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0),
    .in1(out_conv_out_reg_86_reg_86_62_63),
    .in2(out_conv_out_reg_68_reg_68_62_63));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1 (.out1(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1),
    .sel(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1),
    .in1(out_reg_36_reg_36),
    .in2(out_reg_12_reg_12));
  MUX_GATE #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0 (.out1(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0),
    .sel(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0),
    .in1(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0),
    .in2(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0 (.out1(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0),
    .sel(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0),
    .in1(out_reg_98_reg_98),
    .in2(out_reg_87_reg_87));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1 (.out1(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1),
    .sel(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1),
    .in1(out_reg_50_reg_50),
    .in2(out_reg_37_reg_37));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0 (.out1(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0),
    .sel(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0),
    .in1(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0),
    .in2(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_reg_5_reg_5));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_conv_out_reg_1_reg_1_11_32));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) UUdata_converter_FU_uu_conv_10 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_10),
    .in1(out_conv_out_reg_85_reg_85_1_62));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_11 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_11),
    .in1(out_reg_100_reg_100));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_12 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_12),
    .in1(out_reg_96_reg_96));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_13 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_13),
    .in1(out_reg_92_reg_92));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) UUdata_converter_FU_uu_conv_14 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_14),
    .in1(out_reg_5_reg_5));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_15 (.out1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_15),
    .in1(out_reg_48_reg_48));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_47_reg_47));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3),
    .in1(out_conv_out_reg_35_reg_35_1_63));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_12_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_4_reg_4));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_13_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_4_reg_4));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_14_UUdata_converter_FU_uu_conv_6),
    .in1(out_reg_62_reg_62));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_15_UUdata_converter_FU_uu_conv_7),
    .in1(out_reg_34_reg_34));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_8),
    .in1(out_reg_84_reg_84));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) UUdata_converter_FU_uu_conv_9 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_9),
    .in1(out_reg_64_reg_64));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(4),
    .BITSIZE_in2r(11),
    .PORTSIZE_in2r(4),
    .BITSIZE_in2w(11),
    .PORTSIZE_in2w(4),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(4),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(4),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(4),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(4),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(4),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(4),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(4),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(4),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(4),
    .BITSIZE_S_addr_ram(11),
    .PORTSIZE_S_addr_ram(4),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(4),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(4),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(4),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(4),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(4),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(4),
    .MEMORY_INIT_file("array_ref_428736.mem"),
    .n_elements(1),
    .data_size(32),
    .address_space_begin(MEM_var_428736_428529),
    .address_space_rangesize(1024),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(0),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(4),
    .BITSIZE_proxy_in2r(11),
    .PORTSIZE_proxy_in2r(4),
    .BITSIZE_proxy_in2w(11),
    .PORTSIZE_proxy_in2w(4),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(4),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(4),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(4),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(4),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(4),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(4),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(4)) array_428736_0 (.out1({null_out_signal_array_428736_0_out1_3,
      null_out_signal_array_428736_0_out1_2,
      null_out_signal_array_428736_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0}),
    .Sout_Rdata_ram({null_out_signal_array_428736_0_Sout_Rdata_ram_3,
      null_out_signal_array_428736_0_Sout_Rdata_ram_2,
      null_out_signal_array_428736_0_Sout_Rdata_ram_1,
      null_out_signal_array_428736_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428736_0_Sout_DataRdy_3,
      null_out_signal_array_428736_0_Sout_DataRdy_2,
      null_out_signal_array_428736_0_Sout_DataRdy_1,
      null_out_signal_array_428736_0_Sout_DataRdy_0}),
    .proxy_out1(Sproxy_out1_428736),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1}),
    .in2r({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_16_reg_16}),
    .in2w({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_16_reg_16}),
    .in3r({6'b000000,
      6'b000000,
      6'b000000,
      out_conv_out_const_1_7_6}),
    .in3w({6'b000000,
      6'b000000,
      6'b000000,
      out_conv_out_const_1_7_6}),
    .in4r({1'b0,
      1'b0,
      1'b0,
      out_const_2}),
    .in4w({1'b0,
      1'b0,
      1'b0,
      out_const_2}),
    .sel_LOAD({1'b0,
      1'b0,
      1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD}),
    .sel_STORE({1'b0,
      1'b0,
      1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .S_addr_ram({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      11'b00000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .proxy_in1(sig_out_vector_bus_mergerproxy_in10_),
    .proxy_in2r(sig_out_vector_bus_mergerproxy_in2r1_),
    .proxy_in2w(sig_out_vector_bus_mergerproxy_in2w2_),
    .proxy_in3r(sig_out_vector_bus_mergerproxy_in3r3_),
    .proxy_in3w(sig_out_vector_bus_mergerproxy_in3w4_),
    .proxy_in4r(sig_out_vector_bus_mergerproxy_in4r5_),
    .proxy_in4w(sig_out_vector_bus_mergerproxy_in4w6_),
    .proxy_sel_LOAD(sig_out_vector_bus_mergerproxy_sel_LOAD7_),
    .proxy_sel_STORE(sig_out_vector_bus_mergerproxy_sel_STORE8_));
  ARRAY_1D_STD_DISTRAM_NN_SDS #(.BITSIZE_in1(32),
    .PORTSIZE_in1(4),
    .BITSIZE_in2r(11),
    .PORTSIZE_in2r(4),
    .BITSIZE_in2w(11),
    .PORTSIZE_in2w(4),
    .BITSIZE_in3r(6),
    .PORTSIZE_in3r(4),
    .BITSIZE_in3w(6),
    .PORTSIZE_in3w(4),
    .BITSIZE_in4r(1),
    .PORTSIZE_in4r(4),
    .BITSIZE_in4w(1),
    .PORTSIZE_in4w(4),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(4),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(4),
    .BITSIZE_S_oe_ram(1),
    .PORTSIZE_S_oe_ram(4),
    .BITSIZE_S_we_ram(1),
    .PORTSIZE_S_we_ram(4),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(4),
    .BITSIZE_S_addr_ram(11),
    .PORTSIZE_S_addr_ram(4),
    .BITSIZE_S_Wdata_ram(32),
    .PORTSIZE_S_Wdata_ram(4),
    .BITSIZE_Sin_Rdata_ram(32),
    .PORTSIZE_Sin_Rdata_ram(4),
    .BITSIZE_Sout_Rdata_ram(32),
    .PORTSIZE_Sout_Rdata_ram(4),
    .BITSIZE_S_data_ram_size(6),
    .PORTSIZE_S_data_ram_size(4),
    .BITSIZE_Sin_DataRdy(1),
    .PORTSIZE_Sin_DataRdy(4),
    .BITSIZE_Sout_DataRdy(1),
    .PORTSIZE_Sout_DataRdy(4),
    .MEMORY_INIT_file("array_ref_428960.mem"),
    .n_elements(256),
    .data_size(32),
    .address_space_begin(MEM_var_428960_428529),
    .address_space_rangesize(1024),
    .BUS_PIPELINED(1),
    .PRIVATE_MEMORY(1),
    .READ_ONLY_MEMORY(1),
    .USE_SPARSE_MEMORY(1),
    .ALIGNMENT(32),
    .BITSIZE_proxy_in1(32),
    .PORTSIZE_proxy_in1(4),
    .BITSIZE_proxy_in2r(11),
    .PORTSIZE_proxy_in2r(4),
    .BITSIZE_proxy_in2w(11),
    .PORTSIZE_proxy_in2w(4),
    .BITSIZE_proxy_in3r(6),
    .PORTSIZE_proxy_in3r(4),
    .BITSIZE_proxy_in3w(6),
    .PORTSIZE_proxy_in3w(4),
    .BITSIZE_proxy_in4r(1),
    .PORTSIZE_proxy_in4r(4),
    .BITSIZE_proxy_in4w(1),
    .PORTSIZE_proxy_in4w(4),
    .BITSIZE_proxy_sel_LOAD(1),
    .PORTSIZE_proxy_sel_LOAD(4),
    .BITSIZE_proxy_sel_STORE(1),
    .PORTSIZE_proxy_sel_STORE(4),
    .BITSIZE_proxy_out1(32),
    .PORTSIZE_proxy_out1(4)) array_428960_0 (.out1({null_out_signal_array_428960_0_out1_3,
      null_out_signal_array_428960_0_out1_2,
      null_out_signal_array_428960_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0}),
    .Sout_Rdata_ram({null_out_signal_array_428960_0_Sout_Rdata_ram_3,
      null_out_signal_array_428960_0_Sout_Rdata_ram_2,
      null_out_signal_array_428960_0_Sout_Rdata_ram_1,
      null_out_signal_array_428960_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428960_0_Sout_DataRdy_3,
      null_out_signal_array_428960_0_Sout_DataRdy_2,
      null_out_signal_array_428960_0_Sout_DataRdy_1,
      null_out_signal_array_428960_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428960_0_proxy_out1_3,
      null_out_signal_array_428960_0_proxy_out1_2,
      null_out_signal_array_428960_0_proxy_out1_1,
      null_out_signal_array_428960_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .in2r({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_ui_pointer_plus_expr_FU_16_16_16_218_i0_fu_float64_add_428529_428956}),
    .in2w({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      11'b00000000000}),
    .in3r({6'b000000,
      6'b000000,
      6'b000000,
      out_conv_out_const_1_7_6}),
    .in3w({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}),
    .in4r({1'b0,
      1'b0,
      1'b0,
      out_const_2}),
    .in4w({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .sel_LOAD({1'b0,
      1'b0,
      1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD}),
    .sel_STORE({1'b0,
      1'b0,
      1'b0,
      fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE}),
    .S_oe_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .S_we_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .S_addr_ram({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      11'b00000000000}),
    .S_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Sin_Rdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .S_data_ram_size({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}),
    .Sin_DataRdy({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .proxy_in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .proxy_in2r({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      11'b00000000000}),
    .proxy_in2w({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      11'b00000000000}),
    .proxy_in3r({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}),
    .proxy_in3w({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}),
    .proxy_in4r({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .proxy_in4w({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .proxy_sel_LOAD({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .proxy_sel_STORE({1'b0,
      1'b0,
      1'b0,
      1'b0}));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(17),
    .value(17'b10000000000000000)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(25),
    .value(25'b1000000000000000000000000)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(33),
    .value(33'b100000000000000000000000000000000)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(52),
    .value(52'b1000000000000000000000000000000000000000000000000000)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(62),
    .value(62'b10000000000000000000000000000000000000000000000000000000000000)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b100000000000000000000000000000000000000000000000000000000000000)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10001)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10010)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10011)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10100)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10101)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1010101010001000101010101000000)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10110)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10111)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(11),
    .value(MEM_var_428736_428529)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(11),
    .value(MEM_var_428960_428529)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1100)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11000)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11001)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110011)) const_35 (.out1(out_const_35));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1101)) const_36 (.out1(out_const_36));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11010)) const_37 (.out1(out_const_37));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110100)) const_38 (.out1(out_const_38));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11011)) const_39 (.out1(out_const_39));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_40 (.out1(out_const_40));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1110)) const_41 (.out1(out_const_41));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11100)) const_42 (.out1(out_const_42));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11101)) const_43 (.out1(out_const_43));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11101110111)) const_44 (.out1(out_const_44));
  constant_value #(.BITSIZE_out1(43),
    .value(43'b1110111011100000000000000000000000000000000)) const_45 (.out1(out_const_45));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_46 (.out1(out_const_46));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11110)) const_47 (.out1(out_const_47));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_48 (.out1(out_const_48));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11111000)) const_49 (.out1(out_const_49));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111000100010000000000000000000)) const_50 (.out1(out_const_50));
  constant_value #(.BITSIZE_out1(48),
    .value(48'b111110001000100000000000000000000000000000000000)) const_51 (.out1(out_const_51));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b111111)) const_52 (.out1(out_const_52));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111111)) const_53 (.out1(out_const_53));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b111111111110)) const_54 (.out1(out_const_54));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b111111111110000000000000000000000000000000000000000000000000000)) const_55 (.out1(out_const_55));
  constant_value #(.BITSIZE_out1(64),
    .value(64'b1111111111100000000000000000000000000000000000000000000000000001)) const_56 (.out1(out_const_56));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b111111111111)) const_57 (.out1(out_const_57));
  constant_value #(.BITSIZE_out1(64),
    .value(64'b1111111111111111000000000000000000000111011101110000000000000000)) const_58 (.out1(out_const_58));
  constant_value #(.BITSIZE_out1(64),
    .value(64'b1111111111111111000001110111011100000000000000000000000000000000)) const_59 (.out1(out_const_59));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111111)) const_60 (.out1(out_const_60));
  constant_value #(.BITSIZE_out1(51),
    .value(51'b111111111111111111111111111111111111111111111111111)) const_61 (.out1(out_const_61));
  constant_value #(.BITSIZE_out1(52),
    .value(52'b1111111111111111111111111111111111111111111111111111)) const_62 (.out1(out_const_62));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b111111111111111111111111111111111111111111111111111111111111111)) const_63 (.out1(out_const_63));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b100000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1000000)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b10000000000)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(4)) conv_out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0_32_4 (.out1(out_conv_out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0_32_4),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_1_7_6 (.out1(out_conv_out_const_1_7_6),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_const_28_11_32 (.out1(out_conv_out_const_28_11_32),
    .in1(out_const_28));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_const_29_11_32 (.out1(out_conv_out_const_29_11_32),
    .in1(out_const_29));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(64)) conv_out_const_63_63_64 (.out1(out_conv_out_const_63_63_64),
    .in1(out_const_63));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(64)) conv_out_reg_12_reg_12_63_64 (.out1(out_conv_out_reg_12_reg_12_63_64),
    .in1(out_reg_12_reg_12));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_reg_1_reg_1_11_32 (.out1(out_conv_out_reg_1_reg_1_11_32),
    .in1(out_reg_1_reg_1));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(63)) conv_out_reg_35_reg_35_1_63 (.out1(out_conv_out_reg_35_reg_35_1_63),
    .in1(out_reg_35_reg_35));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(62)) conv_out_reg_39_reg_39_63_62 (.out1(out_conv_out_reg_39_reg_39_63_62),
    .in1(out_reg_39_reg_39));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(63)) conv_out_reg_68_reg_68_62_63 (.out1(out_conv_out_reg_68_reg_68_62_63),
    .in1(out_reg_68_reg_68));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(64)) conv_out_reg_68_reg_68_62_64 (.out1(out_conv_out_reg_68_reg_68_62_64),
    .in1(out_reg_68_reg_68));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_reg_6_reg_6_1_32 (.out1(out_conv_out_reg_6_reg_6_1_32),
    .in1(out_reg_6_reg_6));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(62)) conv_out_reg_85_reg_85_1_62 (.out1(out_conv_out_reg_85_reg_85_1_62),
    .in1(out_reg_85_reg_85));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(63)) conv_out_reg_86_reg_86_62_63 (.out1(out_conv_out_reg_86_reg_86_62_63),
    .in1(out_reg_86_reg_86));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(64)) conv_out_reg_86_reg_86_62_64 (.out1(out_conv_out_reg_86_reg_86_62_64),
    .in1(out_reg_86_reg_86));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(64)) conv_out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825_63_64 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825_63_64),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825));
  UUdata_converter_FU #(.BITSIZE_in1(61),
    .BITSIZE_out1(62)) conv_out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873_61_62 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873_61_62),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(63)) conv_out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880_62_63 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880_62_63),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(63)) conv_out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887_62_63 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887_62_63),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(61)) conv_out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0_63_61 (.out1(out_conv_out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0_63_61),
    .in1(out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) fu_float64_add_428529_428544 (.out1(out_ui_bit_ior_expr_FU_64_0_64_170_i0_fu_float64_add_428529_428544),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866),
    .in2(out_const_15));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_float64_add_428529_428553 (.out1(out_ui_bit_and_expr_FU_64_0_64_164_i0_fu_float64_add_428529_428553),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i4_fu_float64_add_428529_430862),
    .in2(out_const_62));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_float64_add_428529_428557 (.out1(out_ui_lshift_expr_FU_64_0_64_192_i0_fu_float64_add_428529_428557),
    .in1(in_port_a),
    .in2(out_const_17));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_float64_add_428529_428567 (.out1(out_ui_bit_and_expr_FU_64_0_64_164_i1_fu_float64_add_428529_428567),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i5_fu_float64_add_428529_430869),
    .in2(out_const_62));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_float64_add_428529_428570 (.out1(out_ui_lshift_expr_FU_64_0_64_192_i1_fu_float64_add_428529_428570),
    .in1(in_port_b),
    .in2(out_const_17));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(61),
    .BITSIZE_out1(61)) fu_float64_add_428529_428575 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i0_fu_float64_add_428529_428575),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873),
    .in2(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_428589 (.out1(out_ui_rshift_expr_FU_64_0_64_222_i0_fu_float64_add_428529_428589),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i1_fu_float64_add_428529_430840),
    .in2(out_const_17));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428590 (.out1(out_UUdata_converter_FU_54_i0_fu_float64_add_428529_428590),
    .in1(out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_428591 (.out1(out_ui_bit_ior_expr_FU_0_64_64_168_i0_fu_float64_add_428529_428591),
    .in1(out_ui_rshift_expr_FU_64_0_64_222_i0_fu_float64_add_428529_428589),
    .in2(out_reg_65_reg_65));
  ui_bit_and_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_428617 (.out1(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617),
    .in1(out_UUdata_converter_FU_9_i0_fu_float64_add_428529_428620),
    .in2(out_const_53));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_428620 (.out1(out_UUdata_converter_FU_9_i0_fu_float64_add_428529_428620),
    .in1(out_ui_rshift_expr_FU_64_0_64_223_i0_fu_float64_add_428529_428624));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(11),
    .PRECISION(64)) fu_float64_add_428529_428624 (.out1(out_ui_rshift_expr_FU_64_0_64_223_i0_fu_float64_add_428529_428624),
    .in1(in_port_a),
    .in2(out_const_38));
  ui_bit_and_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_428630 (.out1(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630),
    .in1(out_UUdata_converter_FU_10_i0_fu_float64_add_428529_428633),
    .in2(out_const_53));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_428633 (.out1(out_UUdata_converter_FU_10_i0_fu_float64_add_428529_428633),
    .in1(out_ui_rshift_expr_FU_64_0_64_223_i1_fu_float64_add_428529_428636));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(11),
    .PRECISION(64)) fu_float64_add_428529_428636 (.out1(out_ui_rshift_expr_FU_64_0_64_223_i1_fu_float64_add_428529_428636),
    .in1(in_port_b),
    .in2(out_const_38));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_float64_add_428529_428643 (.out1(out_ui_bit_and_expr_FU_64_0_64_164_i2_fu_float64_add_428529_428643),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i4_fu_float64_add_428529_430883),
    .in2(out_const_62));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_428646 (.out1(out_ui_lshift_expr_FU_64_0_64_193_i0_fu_float64_add_428529_428646),
    .in1(in_port_b),
    .in2(out_const_21));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_float64_add_428529_428650 (.out1(out_ui_bit_and_expr_FU_64_0_64_164_i3_fu_float64_add_428529_428650),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i3_fu_float64_add_428529_430876),
    .in2(out_const_62));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_428653 (.out1(out_ui_lshift_expr_FU_64_0_64_193_i1_fu_float64_add_428529_428653),
    .in1(in_port_a),
    .in2(out_const_21));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_float64_add_428529_428656 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i1_fu_float64_add_428529_428656),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887),
    .in2(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(1),
    .PRECISION(64)) fu_float64_add_428529_428667 (.out1(out_ui_rshift_expr_FU_64_0_64_224_i0_fu_float64_add_428529_428667),
    .in1(in_port_a),
    .in2(out_const_52));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428668 (.out1(out_UUdata_converter_FU_4_i0_fu_float64_add_428529_428668),
    .in1(out_ui_rshift_expr_FU_64_0_64_224_i0_fu_float64_add_428529_428667));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428671 (.out1(out_UUdata_converter_FU_8_i0_fu_float64_add_428529_428671),
    .in1(out_lut_expr_FU_7_i0_fu_float64_add_428529_430231));
  ui_minus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(32)) fu_float64_add_428529_428672 (.out1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617),
    .in2(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630));
  read_cond_FU #(.BITSIZE_in1(1)) fu_float64_add_428529_428674 (.out1(out_read_cond_FU_94_i0_fu_float64_add_428529_428674),
    .in1(out_UUdata_converter_FU_8_i0_fu_float64_add_428529_428671));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428702 (.out1(out_UUdata_converter_FU_89_i0_fu_float64_add_428529_428702),
    .in1(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_428739 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i0_fu_float64_add_428529_428739),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_428754 (.out1(out_ui_plus_expr_FU_32_32_32_216_i0_fu_float64_add_428529_428754),
    .in1(out_reg_1_reg_1),
    .in2(out_IUdata_converter_FU_131_i0_fu_float64_add_428529_430308));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428769 (.out1(out_UUdata_converter_FU_129_i0_fu_float64_add_428529_428769),
    .in1(out_gt_expr_FU_64_0_64_159_i0_fu_float64_add_428529_430301));
  ui_lshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_428777 (.out1(out_ui_lshift_expr_FU_64_0_64_194_i0_fu_float64_add_428529_428777),
    .in1(out_ui_plus_expr_FU_64_64_64_217_i0_fu_float64_add_428529_428781),
    .in2(out_const_2));
  ui_plus_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(63)) fu_float64_add_428529_428781 (.out1(out_ui_plus_expr_FU_64_64_64_217_i0_fu_float64_add_428529_428781),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_171_i0_fu_float64_add_428529_428787),
    .in2(out_reg_64_reg_64));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_float64_add_428529_428787 (.out1(out_ui_bit_ior_expr_FU_64_0_64_171_i0_fu_float64_add_428529_428787),
    .in1(out_reg_63_reg_63),
    .in2(out_const_14));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(1),
    .BITSIZE_out1(61)) fu_float64_add_428529_428794 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i2_fu_float64_add_428529_428794),
    .in1(out_conv_out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0_63_61),
    .in2(out_reg_97_reg_97));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_428801 (.out1(out_UUdata_converter_FU_118_i0_fu_float64_add_428529_428801),
    .in1(out_ui_negate_expr_FU_32_32_213_i0_fu_float64_add_428529_428804));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_428804 (.out1(out_ui_negate_expr_FU_32_32_213_i0_fu_float64_add_428529_428804),
    .in1(out_reg_90_reg_90));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_float64_add_428529_428807 (.out1(out_ui_plus_expr_FU_32_32_32_216_i1_fu_float64_add_428529_428807),
    .in1(out_reg_7_reg_7),
    .in2(out_reg_69_reg_69));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428810 (.out1(out_UUdata_converter_FU_56_i0_fu_float64_add_428529_428810),
    .in1(out_UUdata_converter_FU_55_i0_fu_float64_add_428529_428813));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428813 (.out1(out_UUdata_converter_FU_55_i0_fu_float64_add_428529_428813),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428815 (.out1(out_UUdata_converter_FU_120_i0_fu_float64_add_428529_428815),
    .in1(out_UUdata_converter_FU_119_i0_fu_float64_add_428529_428818));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428818 (.out1(out_UUdata_converter_FU_119_i0_fu_float64_add_428529_428818),
    .in1(out_ui_ne_expr_FU_64_0_64_211_i1_fu_float64_add_428529_430377));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_428824 (.out1(out_UUdata_converter_FU_95_i0_fu_float64_add_428529_428824),
    .in1(out_ui_bit_and_expr_FU_8_0_8_166_i0_fu_float64_add_428529_428827));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_428827 (.out1(out_ui_bit_and_expr_FU_8_0_8_166_i0_fu_float64_add_428529_428827),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i1_fu_float64_add_428529_428807),
    .in2(out_const_52));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428830 (.out1(out_UUdata_converter_FU_58_i0_fu_float64_add_428529_428830),
    .in1(out_UUdata_converter_FU_57_i0_fu_float64_add_428529_428833));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428833 (.out1(out_UUdata_converter_FU_57_i0_fu_float64_add_428529_428833),
    .in1(out_ui_ne_expr_FU_64_0_64_212_i1_fu_float64_add_428529_430380));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_float64_add_428529_428835 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i0_fu_float64_add_428529_428835),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in2(out_ui_rshift_expr_FU_64_0_64_226_i3_fu_float64_add_428529_430835),
    .in3(out_ui_rshift_expr_FU_64_0_64_226_i7_fu_float64_add_428529_430942));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_float64_add_428529_428838 (.out1(out_ui_bit_ior_expr_FU_64_0_64_171_i1_fu_float64_add_428529_428838),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866),
    .in2(out_const_14));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(1),
    .BITSIZE_out1(62)) fu_float64_add_428529_428843 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i3_fu_float64_add_428529_428843),
    .in1(out_conv_out_reg_39_reg_39_63_62),
    .in2(out_UUdata_converter_FU_133_i0_fu_float64_add_428529_428862));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_float64_add_428529_428853 (.out1(out_ui_bit_ior_expr_FU_64_0_64_171_i2_fu_float64_add_428529_428853),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873),
    .in2(out_const_14));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_428855 (.out1(out_UUdata_converter_FU_100_i0_fu_float64_add_428529_428855),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i4_fu_float64_add_428529_431716));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428862 (.out1(out_UUdata_converter_FU_133_i0_fu_float64_add_428529_428862),
    .in1(out_UUdata_converter_FU_132_i0_fu_float64_add_428529_428865));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428865 (.out1(out_UUdata_converter_FU_132_i0_fu_float64_add_428529_428865),
    .in1(out_ui_ne_expr_FU_64_0_64_211_i0_fu_float64_add_428529_430318));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_428871 (.out1(out_UUdata_converter_FU_124_i0_fu_float64_add_428529_428871),
    .in1(out_ui_bit_and_expr_FU_8_0_8_166_i1_fu_float64_add_428529_428874));
  ui_bit_and_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_428874 (.out1(out_ui_bit_and_expr_FU_8_0_8_166_i1_fu_float64_add_428529_428874),
    .in1(out_ui_negate_expr_FU_8_8_214_i0_fu_float64_add_428529_428877),
    .in2(out_const_52));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_428877 (.out1(out_ui_negate_expr_FU_8_8_214_i0_fu_float64_add_428529_428877),
    .in1(out_reg_88_reg_88));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428880 (.out1(out_UUdata_converter_FU_99_i0_fu_float64_add_428529_428880),
    .in1(out_UUdata_converter_FU_98_i0_fu_float64_add_428529_428883));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428883 (.out1(out_UUdata_converter_FU_98_i0_fu_float64_add_428529_428883),
    .in1(out_ui_ne_expr_FU_64_0_64_212_i0_fu_float64_add_428529_430321));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(63),
    .BITSIZE_out1(64)) fu_float64_add_428529_428888 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i1_fu_float64_add_428529_428888),
    .in1(out_gt_expr_FU_64_0_64_159_i0_fu_float64_add_428529_430301),
    .in2(out_ui_lshift_expr_FU_64_0_64_194_i0_fu_float64_add_428529_428777),
    .in3(out_ui_plus_expr_FU_64_64_64_217_i0_fu_float64_add_428529_428781));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_428896 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i1_fu_float64_add_428529_428896),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_428908 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i2_fu_float64_add_428529_428908),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_428920 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i3_fu_float64_add_428529_428920),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_428935 (.out1(out_UUdata_converter_FU_51_i0_fu_float64_add_428529_428935),
    .in1(out_lut_expr_FU_50_i0_fu_float64_add_428529_432101));
  ui_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_428937 (.out1(out_ui_plus_expr_FU_32_32_32_216_i2_fu_float64_add_428529_428937),
    .in1(out_reg_52_reg_52),
    .in2(out_reg_57_reg_57));
  ui_bit_xor_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_428946 (.out1(out_ui_bit_xor_expr_FU_32_0_32_177_i0_fu_float64_add_428529_428946),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i3_fu_float64_add_428529_428949),
    .in2(out_const_60));
  ui_plus_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_428949 (.out1(out_ui_plus_expr_FU_32_32_32_216_i3_fu_float64_add_428529_428949),
    .in1(out_conv_out_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_array_428960_0_32_4),
    .in2(out_ui_bit_ior_concat_expr_FU_167_i0_fu_float64_add_428529_429372));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(10),
    .BITSIZE_out1(11),
    .LSB_PARAMETER(2)) fu_float64_add_428529_428956 (.out1(out_ui_pointer_plus_expr_FU_16_16_16_218_i0_fu_float64_add_428529_428956),
    .in1(out_reg_17_reg_17),
    .in2(out_reg_54_reg_54));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(8),
    .PRECISION(32)) fu_float64_add_428529_429216 (.out1(out_ui_rshift_expr_FU_32_0_32_219_i0_fu_float64_add_428529_429216),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i0_fu_float64_add_428529_429220),
    .in2(out_const_33));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429220 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i0_fu_float64_add_428529_429220),
    .in1(out_ui_lt_expr_FU_32_0_32_205_i0_fu_float64_add_428529_430553),
    .in2(out_ui_lshift_expr_FU_32_0_32_188_i0_fu_float64_add_428529_429228),
    .in3(out_ui_cond_expr_FU_32_32_32_32_179_i1_fu_float64_add_428529_429231));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_float64_add_428529_429228 (.out1(out_ui_lshift_expr_FU_32_0_32_188_i0_fu_float64_add_428529_429228),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i1_fu_float64_add_428529_429231),
    .in2(out_const_5));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429231 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i1_fu_float64_add_428529_429231),
    .in1(out_ui_lt_expr_FU_32_0_32_204_i0_fu_float64_add_428529_430544),
    .in2(out_ui_lshift_expr_FU_32_0_32_189_i0_fu_float64_add_428529_429239),
    .in3(out_UUdata_converter_FU_151_i0_fu_float64_add_428529_429242));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_float64_add_428529_429239 (.out1(out_ui_lshift_expr_FU_32_0_32_189_i0_fu_float64_add_428529_429239),
    .in1(out_UUdata_converter_FU_151_i0_fu_float64_add_428529_429242),
    .in2(out_const_6));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429242 (.out1(out_UUdata_converter_FU_151_i0_fu_float64_add_428529_429242),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i2_fu_float64_add_428529_429245));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429245 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i2_fu_float64_add_428529_429245),
    .in1(out_ui_lt_expr_FU_64_0_64_207_i0_fu_float64_add_428529_430538),
    .in2(out_reg_53_reg_53),
    .in3(out_ui_rshift_expr_FU_64_0_64_225_i0_fu_float64_add_428529_429370));
  ui_minus_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_float64_add_428529_429257 (.out1(out_ui_minus_expr_FU_64_64_64_210_i0_fu_float64_add_428529_429257),
    .in1(out_reg_9_reg_9),
    .in2(out_reg_4_reg_4));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) fu_float64_add_428529_429263 (.out1(out_ui_bit_ior_expr_FU_64_0_64_170_i1_fu_float64_add_428529_429263),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880),
    .in2(out_const_15));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(1),
    .BITSIZE_out1(63)) fu_float64_add_428529_429270 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i4_fu_float64_add_428529_429270),
    .in1(out_reg_39_reg_39),
    .in2(out_UUdata_converter_FU_158_i0_fu_float64_add_428529_429289));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_429282 (.out1(out_UUdata_converter_FU_111_i0_fu_float64_add_428529_429282),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i5_fu_float64_add_428529_431762));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429289 (.out1(out_UUdata_converter_FU_158_i0_fu_float64_add_428529_429289),
    .in1(out_UUdata_converter_FU_157_i0_fu_float64_add_428529_429292));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429292 (.out1(out_UUdata_converter_FU_157_i0_fu_float64_add_428529_429292),
    .in1(out_ui_ne_expr_FU_64_0_64_211_i5_fu_float64_add_428529_430624));
  ui_lshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_429295 (.out1(out_ui_lshift_expr_FU_64_64_64_200_i1_fu_float64_add_428529_429295),
    .in1(out_reg_36_reg_36),
    .in2(out_reg_40_reg_40));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_429298 (.out1(out_UUdata_converter_FU_155_i0_fu_float64_add_428529_429298),
    .in1(out_ui_bit_and_expr_FU_8_0_8_166_i2_fu_float64_add_428529_429301));
  ui_bit_and_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_429301 (.out1(out_ui_bit_and_expr_FU_8_0_8_166_i2_fu_float64_add_428529_429301),
    .in1(out_ui_negate_expr_FU_8_8_214_i1_fu_float64_add_428529_429304),
    .in2(out_const_52));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_429304 (.out1(out_ui_negate_expr_FU_8_8_214_i1_fu_float64_add_428529_429304),
    .in1(out_reg_38_reg_38));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429306 (.out1(out_UUdata_converter_FU_110_i0_fu_float64_add_428529_429306),
    .in1(out_UUdata_converter_FU_109_i0_fu_float64_add_428529_429309));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429309 (.out1(out_UUdata_converter_FU_109_i0_fu_float64_add_428529_429309),
    .in1(out_ui_ne_expr_FU_64_0_64_212_i3_fu_float64_add_428529_430627));
  ui_minus_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_float64_add_428529_429311 (.out1(out_ui_minus_expr_FU_64_64_64_210_i1_fu_float64_add_428529_429311),
    .in1(out_reg_10_reg_10),
    .in2(out_reg_5_reg_5));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) fu_float64_add_428529_429317 (.out1(out_ui_bit_ior_expr_FU_64_0_64_170_i2_fu_float64_add_428529_429317),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887),
    .in2(out_const_15));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(1),
    .BITSIZE_out1(63)) fu_float64_add_428529_429325 (.out1(out_ui_bit_ior_expr_FU_64_64_64_174_i5_fu_float64_add_428529_429325),
    .in1(out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0),
    .in2(out_reg_49_reg_49));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_429332 (.out1(out_UUdata_converter_FU_137_i0_fu_float64_add_428529_429332),
    .in1(out_ui_negate_expr_FU_32_32_213_i1_fu_float64_add_428529_429335));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429335 (.out1(out_ui_negate_expr_FU_32_32_213_i1_fu_float64_add_428529_429335),
    .in1(out_reg_41_reg_41));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_float64_add_428529_429338 (.out1(out_ui_plus_expr_FU_32_32_32_216_i4_fu_float64_add_428529_429338),
    .in1(out_reg_7_reg_7),
    .in2(out_reg_13_reg_13));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429341 (.out1(out_UUdata_converter_FU_47_i0_fu_float64_add_428529_429341),
    .in1(out_UUdata_converter_FU_46_i0_fu_float64_add_428529_429344));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429344 (.out1(out_UUdata_converter_FU_46_i0_fu_float64_add_428529_429344),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429346 (.out1(out_UUdata_converter_FU_139_i0_fu_float64_add_428529_429346),
    .in1(out_UUdata_converter_FU_138_i0_fu_float64_add_428529_429349));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429349 (.out1(out_UUdata_converter_FU_138_i0_fu_float64_add_428529_429349),
    .in1(out_ui_ne_expr_FU_64_0_64_211_i4_fu_float64_add_428529_430532));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_429355 (.out1(out_UUdata_converter_FU_106_i0_fu_float64_add_428529_429355),
    .in1(out_ui_bit_and_expr_FU_8_0_8_166_i3_fu_float64_add_428529_429358));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_float64_add_428529_429358 (.out1(out_ui_bit_and_expr_FU_8_0_8_166_i3_fu_float64_add_428529_429358),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i4_fu_float64_add_428529_429338),
    .in2(out_const_52));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429360 (.out1(out_UUdata_converter_FU_49_i0_fu_float64_add_428529_429360),
    .in1(out_UUdata_converter_FU_48_i0_fu_float64_add_428529_429363));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429363 (.out1(out_UUdata_converter_FU_48_i0_fu_float64_add_428529_429363),
    .in1(out_ui_ne_expr_FU_64_0_64_212_i2_fu_float64_add_428529_430535));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_float64_add_428529_429365 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i2_fu_float64_add_428529_429365),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in2(out_ui_rshift_expr_FU_64_0_64_227_i1_fu_float64_add_428529_430856),
    .in3(out_ui_rshift_expr_FU_64_0_64_227_i5_fu_float64_add_428529_431060));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) fu_float64_add_428529_429368 (.out1(out_ui_bit_ior_expr_FU_64_0_64_170_i3_fu_float64_add_428529_429368),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(32),
    .PRECISION(64)) fu_float64_add_428529_429370 (.out1(out_ui_rshift_expr_FU_64_0_64_225_i0_fu_float64_add_428529_429370),
    .in1(out_reg_53_reg_53),
    .in2(out_const_7));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_in3(2),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(3)) fu_float64_add_428529_429372 (.out1(out_ui_bit_ior_concat_expr_FU_167_i0_fu_float64_add_428529_429372),
    .in1(out_ui_lshift_expr_FU_32_0_32_190_i0_fu_float64_add_428529_431149),
    .in2(out_const_40),
    .in3(out_const_30));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(2),
    .BITSIZE_in3(2),
    .BITSIZE_out1(2)) fu_float64_add_428529_429376 (.out1(out_ui_cond_expr_FU_8_8_8_8_181_i0_fu_float64_add_428529_429376),
    .in1(out_ui_lt_expr_FU_32_0_32_205_i0_fu_float64_add_428529_430553),
    .in2(out_ui_rshift_expr_FU_8_0_8_230_i0_fu_float64_add_428529_431126),
    .in3(out_ui_rshift_expr_FU_8_0_8_230_i1_fu_float64_add_428529_431129));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(5),
    .BITSIZE_in2(4),
    .BITSIZE_out1(5)) fu_float64_add_428529_429380 (.out1(out_ui_bit_ior_expr_FU_8_0_8_175_i0_fu_float64_add_428529_429380),
    .in1(out_ui_lshift_expr_FU_8_0_8_201_i0_fu_float64_add_428529_431114),
    .in2(out_const_5));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(5),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_429384 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i3_fu_float64_add_428529_429384),
    .in1(out_ui_lt_expr_FU_64_0_64_207_i0_fu_float64_add_428529_430538),
    .in2(out_const_48),
    .in3(out_const_60));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_float64_add_428529_429389 (.out1(out_UUdata_converter_FU_153_i0_fu_float64_add_428529_429389),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i3_fu_float64_add_428529_428949));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_429397 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i4_fu_float64_add_428529_429397),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_429407 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i5_fu_float64_add_428529_429407),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_float64_add_428529_429419 (.out1(out_ui_bit_ior_expr_FU_32_0_32_169_i6_fu_float64_add_428529_429419),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428736_0),
    .in2(out_const_6));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_float64_add_428529_429540 (.out1(out_ui_bit_ior_expr_FU_64_0_64_172_i0_fu_float64_add_428529_429540),
    .in1(out_ui_lshift_expr_FU_64_0_64_197_i1_fu_float64_add_428529_430954),
    .in2(out_const_55));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429543 (.out1(out_UUdata_converter_FU_59_i0_fu_float64_add_428529_429543),
    .in1(out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_float64_add_428529_429695 (.out1(out_ui_bit_ior_expr_FU_64_0_64_172_i1_fu_float64_add_428529_429695),
    .in1(out_ui_lshift_expr_FU_64_0_64_195_i0_fu_float64_add_428529_429698),
    .in2(out_const_55));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_429698 (.out1(out_ui_lshift_expr_FU_64_0_64_195_i0_fu_float64_add_428529_429698),
    .in1(out_UUdata_converter_FU_52_i0_fu_float64_add_428529_429701),
    .in2(out_const_52));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429701 (.out1(out_UUdata_converter_FU_52_i0_fu_float64_add_428529_429701),
    .in1(out_ui_bit_xor_expr_FU_1_0_1_176_i0_fu_float64_add_428529_429705));
  ui_bit_xor_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_out1(1)) fu_float64_add_428529_429705 (.out1(out_ui_bit_xor_expr_FU_1_0_1_176_i0_fu_float64_add_428529_429705),
    .in1(out_UUdata_converter_FU_4_i0_fu_float64_add_428529_428668),
    .in2(out_const_60));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_429708 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708),
    .in1(out_lut_expr_FU_45_i0_fu_float64_add_428529_431040),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_173_i0_fu_float64_add_428529_429727),
    .in3(out_ui_cond_expr_FU_64_64_64_64_180_i4_fu_float64_add_428529_429729));
  ui_bit_and_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_float64_add_428529_429720 (.out1(out_ui_bit_and_expr_FU_16_0_16_163_i0_fu_float64_add_428529_429720),
    .in1(out_ui_rshift_expr_FU_64_0_64_228_i2_fu_float64_add_428529_431026),
    .in2(out_const_57));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(51),
    .BITSIZE_out1(51)) fu_float64_add_428529_429725 (.out1(out_ui_bit_and_expr_FU_64_0_64_165_i0_fu_float64_add_428529_429725),
    .in1(in_port_b),
    .in2(out_const_61));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(64)) fu_float64_add_428529_429727 (.out1(out_ui_bit_ior_expr_FU_64_0_64_173_i0_fu_float64_add_428529_429727),
    .in1(in_port_b),
    .in2(out_const_13));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_429729 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i4_fu_float64_add_428529_429729),
    .in1(out_lut_expr_FU_44_i0_fu_float64_add_428529_430474),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_173_i1_fu_float64_add_428529_429756),
    .in3(out_ui_bit_ior_expr_FU_64_0_64_173_i0_fu_float64_add_428529_429727));
  ui_bit_and_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_float64_add_428529_429744 (.out1(out_ui_bit_and_expr_FU_16_0_16_163_i1_fu_float64_add_428529_429744),
    .in1(out_ui_rshift_expr_FU_64_0_64_228_i0_fu_float64_add_428529_431016),
    .in2(out_const_57));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(51),
    .BITSIZE_out1(51)) fu_float64_add_428529_429749 (.out1(out_ui_bit_and_expr_FU_64_0_64_165_i1_fu_float64_add_428529_429749),
    .in1(in_port_a),
    .in2(out_const_61));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_429754 (.out1(out_ui_lshift_expr_FU_64_0_64_194_i1_fu_float64_add_428529_429754),
    .in1(in_port_b),
    .in2(out_const_2));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(64)) fu_float64_add_428529_429756 (.out1(out_ui_bit_ior_expr_FU_64_0_64_173_i1_fu_float64_add_428529_429756),
    .in1(in_port_a),
    .in2(out_const_13));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429766 (.out1(out_UUdata_converter_FU_123_i0_fu_float64_add_428529_429766),
    .in1(out_ui_lt_expr_FU_32_0_32_203_i0_fu_float64_add_428529_430293));
  read_cond_FU #(.BITSIZE_in1(1)) fu_float64_add_428529_429767 (.out1(out_read_cond_FU_125_i0_fu_float64_add_428529_429767),
    .in1(out_UUdata_converter_FU_123_i0_fu_float64_add_428529_429766));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429803 (.out1(out_UUdata_converter_FU_83_i0_fu_float64_add_428529_429803),
    .in1(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_429857 (.out1(out_UUdata_converter_FU_154_i0_fu_float64_add_428529_429857),
    .in1(out_ui_lt_expr_FU_32_0_32_203_i3_fu_float64_add_428529_430621));
  read_cond_FU #(.BITSIZE_in1(1)) fu_float64_add_428529_429858 (.out1(out_read_cond_FU_156_i0_fu_float64_add_428529_429858),
    .in1(out_UUdata_converter_FU_154_i0_fu_float64_add_428529_429857));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_float64_add_428529_430217 (.out1(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617),
    .in2(out_const_53));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430220 (.out1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430222 (.out1(out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i1_fu_float64_add_428529_430829),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(1)) fu_float64_add_428529_430225 (.out1(out_ui_lt_expr_FU_64_64_64_208_i0_fu_float64_add_428529_430225),
    .in1(out_reg_18_reg_18),
    .in2(out_reg_19_reg_19));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430228 (.out1(out_ui_eq_expr_FU_64_0_64_186_i1_fu_float64_add_428529_430228),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i2_fu_float64_add_428529_430859),
    .in2(out_const_0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_430231 (.out1(out_lut_expr_FU_7_i0_fu_float64_add_428529_430231),
    .in1(out_const_17),
    .in2(out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941),
    .in3(out_ui_extract_bit_expr_FU_6_i0_fu_float64_add_428529_432945),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430249 (.out1(out_ui_eq_expr_FU_64_0_64_186_i2_fu_float64_add_428529_430249),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i3_fu_float64_add_428529_430835),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430290 (.out1(out_ui_eq_expr_FU_32_0_32_185_i0_fu_float64_add_428529_430290),
    .in1(out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_430293 (.out1(out_ui_lt_expr_FU_32_0_32_203_i0_fu_float64_add_428529_430293),
    .in1(out_reg_88_reg_88),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_430299 (.out1(out_UIdata_converter_FU_128_i0_fu_float64_add_428529_430299),
    .in1(out_ui_lshift_expr_FU_64_0_64_194_i0_fu_float64_add_428529_428777));
  gt_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430301 (.out1(out_gt_expr_FU_64_0_64_159_i0_fu_float64_add_428529_430301),
    .in1(out_UIdata_converter_FU_128_i0_fu_float64_add_428529_430299),
    .in2(out_const_2));
  rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1),
    .PRECISION(32)) fu_float64_add_428529_430304 (.out1(out_rshift_expr_FU_32_0_32_161_i0_fu_float64_add_428529_430304),
    .in1(out_lshift_expr_FU_32_0_32_160_i0_fu_float64_add_428529_430313),
    .in2(out_const_48));
  IUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) fu_float64_add_428529_430308 (.out1(out_IUdata_converter_FU_131_i0_fu_float64_add_428529_430308),
    .in1(out_rshift_expr_FU_32_0_32_161_i0_fu_float64_add_428529_430304));
  lshift_expr_FU #(.BITSIZE_in1(2),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_float64_add_428529_430313 (.out1(out_lshift_expr_FU_32_0_32_160_i0_fu_float64_add_428529_430313),
    .in1(out_UIdata_converter_FU_130_i0_fu_float64_add_428529_430316),
    .in2(out_const_48));
  UIdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(2)) fu_float64_add_428529_430316 (.out1(out_UIdata_converter_FU_130_i0_fu_float64_add_428529_430316),
    .in1(out_UUdata_converter_FU_129_i0_fu_float64_add_428529_428769));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430318 (.out1(out_ui_ne_expr_FU_64_0_64_211_i0_fu_float64_add_428529_430318),
    .in1(out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430321 (.out1(out_ui_ne_expr_FU_64_0_64_212_i0_fu_float64_add_428529_430321),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i6_fu_float64_add_428529_430929),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430327 (.out1(out_ui_eq_expr_FU_64_0_64_186_i3_fu_float64_add_428529_430327),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i2_fu_float64_add_428529_430832),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430336 (.out1(out_ui_eq_expr_FU_32_0_32_185_i1_fu_float64_add_428529_430336),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i1_fu_float64_add_428529_428807),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_430374 (.out1(out_ui_lt_expr_FU_32_0_32_203_i1_fu_float64_add_428529_430374),
    .in1(out_reg_99_reg_99),
    .in2(out_const_8));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430377 (.out1(out_ui_ne_expr_FU_64_0_64_211_i1_fu_float64_add_428529_430377),
    .in1(out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430380 (.out1(out_ui_ne_expr_FU_64_0_64_212_i1_fu_float64_add_428529_430380),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i8_fu_float64_add_428529_430985),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_float64_add_428529_430427 (.out1(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630),
    .in2(out_const_53));
  ui_eq_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_float64_add_428529_430444 (.out1(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in1(out_ui_rshift_expr_FU_64_0_64_228_i1_fu_float64_add_428529_431023),
    .in2(out_const_54));
  ui_ne_expr_FU #(.BITSIZE_in1(51),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430447 (.out1(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in1(out_ui_bit_and_expr_FU_64_0_64_165_i1_fu_float64_add_428529_429749),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_float64_add_428529_430450 (.out1(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in1(out_ui_rshift_expr_FU_64_0_64_228_i3_fu_float64_add_428529_431033),
    .in2(out_const_54));
  ui_ne_expr_FU #(.BITSIZE_in1(51),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430453 (.out1(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in1(out_ui_bit_and_expr_FU_64_0_64_165_i0_fu_float64_add_428529_429725),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) fu_float64_add_428529_430463 (.out1(out_addr_expr_FU_43_i0_fu_float64_add_428529_430463),
    .in1(out_conv_out_const_28_11_32));
  ui_lt_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(1)) fu_float64_add_428529_430470 (.out1(out_ui_lt_expr_FU_64_0_64_206_i0_fu_float64_add_428529_430470),
    .in1(out_ui_lshift_expr_FU_64_0_64_194_i1_fu_float64_add_428529_429754),
    .in2(out_const_56));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_float64_add_428529_430474 (.out1(out_lut_expr_FU_44_i0_fu_float64_add_428529_430474),
    .in1(out_const_49),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_lt_expr_FU_64_0_64_206_i0_fu_float64_add_428529_430470),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_lt_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(1)) fu_float64_add_428529_430479 (.out1(out_ui_lt_expr_FU_64_64_64_208_i1_fu_float64_add_428529_430479),
    .in1(out_reg_19_reg_19),
    .in2(out_reg_18_reg_18));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430482 (.out1(out_ui_eq_expr_FU_64_0_64_186_i4_fu_float64_add_428529_430482),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i0_fu_float64_add_428529_430853),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430491 (.out1(out_ui_eq_expr_FU_32_0_32_185_i2_fu_float64_add_428529_430491),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i4_fu_float64_add_428529_429338),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_430529 (.out1(out_ui_lt_expr_FU_32_0_32_203_i2_fu_float64_add_428529_430529),
    .in1(out_reg_51_reg_51),
    .in2(out_const_8));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430532 (.out1(out_ui_ne_expr_FU_64_0_64_211_i4_fu_float64_add_428529_430532),
    .in1(out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430535 (.out1(out_ui_ne_expr_FU_64_0_64_212_i2_fu_float64_add_428529_430535),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i6_fu_float64_add_428529_431096),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_430538 (.out1(out_ui_lt_expr_FU_64_0_64_207_i0_fu_float64_add_428529_430538),
    .in1(out_reg_53_reg_53),
    .in2(out_const_12));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(17),
    .BITSIZE_out1(1)) fu_float64_add_428529_430544 (.out1(out_ui_lt_expr_FU_32_0_32_204_i0_fu_float64_add_428529_430544),
    .in1(out_UUdata_converter_FU_151_i0_fu_float64_add_428529_429242),
    .in2(out_const_10));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(25),
    .BITSIZE_out1(1)) fu_float64_add_428529_430553 (.out1(out_ui_lt_expr_FU_32_0_32_205_i0_fu_float64_add_428529_430553),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i1_fu_float64_add_428529_429231),
    .in2(out_const_11));
  ui_lshift_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_in2(2),
    .BITSIZE_out1(10),
    .PRECISION(32)) fu_float64_add_428529_430565 (.out1(out_ui_lshift_expr_FU_16_0_16_187_i0_fu_float64_add_428529_430565),
    .in1(out_ui_rshift_expr_FU_32_0_32_219_i0_fu_float64_add_428529_429216),
    .in2(out_const_3));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) fu_float64_add_428529_430572 (.out1(out_addr_expr_FU_53_i0_fu_float64_add_428529_430572),
    .in1(out_conv_out_const_29_11_32));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430577 (.out1(out_ui_eq_expr_FU_64_0_64_186_i5_fu_float64_add_428529_430577),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i1_fu_float64_add_428529_430856),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430580 (.out1(out_ui_eq_expr_FU_16_0_16_183_i1_fu_float64_add_428529_430580),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430618 (.out1(out_ui_eq_expr_FU_32_0_32_185_i3_fu_float64_add_428529_430618),
    .in1(out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_430621 (.out1(out_ui_lt_expr_FU_32_0_32_203_i3_fu_float64_add_428529_430621),
    .in1(out_reg_38_reg_38),
    .in2(out_const_8));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430624 (.out1(out_ui_ne_expr_FU_64_0_64_211_i5_fu_float64_add_428529_430624),
    .in1(out_ui_lshift_expr_FU_64_64_64_200_i1_fu_float64_add_428529_429295),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_430627 (.out1(out_ui_ne_expr_FU_64_0_64_212_i3_fu_float64_add_428529_430627),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i7_fu_float64_add_428529_431190),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(54),
    .PRECISION(64)) fu_float64_add_428529_430816 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i0_fu_float64_add_428529_430816),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_170_i0_fu_float64_add_428529_428544),
    .in2(out_const_17));
  ui_plus_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(52),
    .BITSIZE_out1(54)) fu_float64_add_428529_430822 (.out1(out_ui_plus_expr_FU_64_64_64_217_i1_fu_float64_add_428529_430822),
    .in1(out_reg_70_reg_70),
    .in2(out_reg_71_reg_71));
  ui_lshift_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(4),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_float64_add_428529_430825 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i0_fu_float64_add_428529_430825),
    .in1(out_ui_plus_expr_FU_64_64_64_217_i1_fu_float64_add_428529_430822),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430829 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i1_fu_float64_add_428529_430829),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_174_i0_fu_float64_add_428529_428575),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430832 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i2_fu_float64_add_428529_430832),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430835 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i3_fu_float64_add_428529_430835),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866),
    .in2(out_const_17));
  ui_plus_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(53)) fu_float64_add_428529_430837 (.out1(out_ui_plus_expr_FU_64_64_64_217_i2_fu_float64_add_428529_430837),
    .in1(out_reg_71_reg_71),
    .in2(out_reg_72_reg_72));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_430840 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i1_fu_float64_add_428529_430840),
    .in1(out_ui_plus_expr_FU_64_64_64_217_i2_fu_float64_add_428529_430837),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_430849 (.out1(out_ui_lshift_expr_FU_64_0_64_197_i0_fu_float64_add_428529_430849),
    .in1(out_UUdata_converter_FU_54_i0_fu_float64_add_428529_428590),
    .in2(out_const_52));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430853 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i0_fu_float64_add_428529_430853),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430856 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i1_fu_float64_add_428529_430856),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430859 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i2_fu_float64_add_428529_430859),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_174_i1_fu_float64_add_428529_428656),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430862 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i4_fu_float64_add_428529_430862),
    .in1(out_ui_lshift_expr_FU_64_0_64_192_i0_fu_float64_add_428529_428557),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_float64_add_428529_430866 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i2_fu_float64_add_428529_430866),
    .in1(out_ui_bit_and_expr_FU_64_0_64_164_i0_fu_float64_add_428529_428553),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430869 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i5_fu_float64_add_428529_430869),
    .in1(out_ui_lshift_expr_FU_64_0_64_192_i1_fu_float64_add_428529_428570),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_float64_add_428529_430873 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i3_fu_float64_add_428529_430873),
    .in1(out_ui_bit_and_expr_FU_64_0_64_164_i1_fu_float64_add_428529_428567),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430876 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i3_fu_float64_add_428529_430876),
    .in1(out_ui_lshift_expr_FU_64_0_64_193_i1_fu_float64_add_428529_428653),
    .in2(out_const_21));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_430880 (.out1(out_ui_lshift_expr_FU_64_0_64_198_i0_fu_float64_add_428529_430880),
    .in1(out_ui_bit_and_expr_FU_64_0_64_164_i3_fu_float64_add_428529_428650),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_float64_add_428529_430883 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i4_fu_float64_add_428529_430883),
    .in1(out_ui_lshift_expr_FU_64_0_64_193_i0_fu_float64_add_428529_428646),
    .in2(out_const_21));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_430887 (.out1(out_ui_lshift_expr_FU_64_0_64_198_i1_fu_float64_add_428529_430887),
    .in1(out_ui_bit_and_expr_FU_64_0_64_164_i2_fu_float64_add_428529_428643),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_430929 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i6_fu_float64_add_428529_430929),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i5_fu_float64_add_428529_431866),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_430942 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i7_fu_float64_add_428529_430942),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_171_i1_fu_float64_add_428529_428838),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_430946 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i4_fu_float64_add_428529_430946),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i0_fu_float64_add_428529_428835),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_float64_add_428529_430954 (.out1(out_ui_lshift_expr_FU_64_0_64_197_i1_fu_float64_add_428529_430954),
    .in1(out_UUdata_converter_FU_59_i0_fu_float64_add_428529_429543),
    .in2(out_const_52));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_430985 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i8_fu_float64_add_428529_430985),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i4_fu_float64_add_428529_430946),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_float64_add_428529_431016 (.out1(out_ui_rshift_expr_FU_64_0_64_228_i0_fu_float64_add_428529_431016),
    .in1(in_port_a),
    .in2(out_const_35));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_float64_add_428529_431020 (.out1(out_ui_lshift_expr_FU_64_0_64_199_i0_fu_float64_add_428529_431020),
    .in1(out_ui_bit_and_expr_FU_16_0_16_163_i1_fu_float64_add_428529_429744),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_float64_add_428529_431023 (.out1(out_ui_rshift_expr_FU_64_0_64_228_i1_fu_float64_add_428529_431023),
    .in1(out_ui_lshift_expr_FU_64_0_64_199_i0_fu_float64_add_428529_431020),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_float64_add_428529_431026 (.out1(out_ui_rshift_expr_FU_64_0_64_228_i2_fu_float64_add_428529_431026),
    .in1(in_port_b),
    .in2(out_const_35));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_float64_add_428529_431030 (.out1(out_ui_lshift_expr_FU_64_0_64_199_i1_fu_float64_add_428529_431030),
    .in1(out_ui_bit_and_expr_FU_16_0_16_163_i0_fu_float64_add_428529_429720),
    .in2(out_const_35));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_float64_add_428529_431033 (.out1(out_ui_rshift_expr_FU_64_0_64_228_i3_fu_float64_add_428529_431033),
    .in1(out_ui_lshift_expr_FU_64_0_64_199_i1_fu_float64_add_428529_431030),
    .in2(out_const_35));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431040 (.out1(out_lut_expr_FU_45_i0_fu_float64_add_428529_431040),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_431060 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i5_fu_float64_add_428529_431060),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_170_i3_fu_float64_add_428529_429368),
    .in2(out_const_21));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_float64_add_428529_431064 (.out1(out_ui_lshift_expr_FU_64_0_64_198_i2_fu_float64_add_428529_431064),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i2_fu_float64_add_428529_429365),
    .in2(out_const_21));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_431096 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i6_fu_float64_add_428529_431096),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i2_fu_float64_add_428529_431064),
    .in2(out_const_21));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(3),
    .BITSIZE_out1(5),
    .PRECISION(32)) fu_float64_add_428529_431114 (.out1(out_ui_lshift_expr_FU_8_0_8_201_i0_fu_float64_add_428529_431114),
    .in1(out_ui_rshift_expr_FU_32_0_32_221_i0_fu_float64_add_428529_431241),
    .in2(out_const_4));
  ui_rshift_expr_FU #(.BITSIZE_in1(5),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2),
    .PRECISION(32)) fu_float64_add_428529_431126 (.out1(out_ui_rshift_expr_FU_8_0_8_230_i0_fu_float64_add_428529_431126),
    .in1(out_ui_bit_ior_expr_FU_8_0_8_175_i0_fu_float64_add_428529_429380),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(5),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2),
    .PRECISION(32)) fu_float64_add_428529_431129 (.out1(out_ui_rshift_expr_FU_8_0_8_230_i1_fu_float64_add_428529_431129),
    .in1(out_ui_lshift_expr_FU_8_0_8_201_i0_fu_float64_add_428529_431114),
    .in2(out_const_30));
  ui_lshift_expr_FU #(.BITSIZE_in1(2),
    .BITSIZE_in2(2),
    .BITSIZE_out1(5),
    .PRECISION(32)) fu_float64_add_428529_431133 (.out1(out_ui_lshift_expr_FU_8_0_8_202_i0_fu_float64_add_428529_431133),
    .in1(out_ui_cond_expr_FU_8_8_8_8_181_i0_fu_float64_add_428529_429376),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(5),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2),
    .PRECISION(32)) fu_float64_add_428529_431140 (.out1(out_ui_rshift_expr_FU_8_0_8_230_i2_fu_float64_add_428529_431140),
    .in1(out_ui_lshift_expr_FU_8_0_8_202_i0_fu_float64_add_428529_431133),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_float64_add_428529_431143 (.out1(out_ui_rshift_expr_FU_32_0_32_220_i0_fu_float64_add_428529_431143),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i3_fu_float64_add_428529_429384),
    .in2(out_const_30));
  ui_plus_expr_FU #(.BITSIZE_in1(2),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_float64_add_428529_431146 (.out1(out_ui_plus_expr_FU_32_32_32_216_i5_fu_float64_add_428529_431146),
    .in1(out_reg_55_reg_55),
    .in2(out_reg_56_reg_56));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_float64_add_428529_431149 (.out1(out_ui_lshift_expr_FU_32_0_32_190_i0_fu_float64_add_428529_431149),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i5_fu_float64_add_428529_431146),
    .in2(out_const_30));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_431190 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i7_fu_float64_add_428529_431190),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i3_fu_float64_add_428529_431876),
    .in2(out_const_21));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_431234 (.out1(out_UUdata_converter_FU_152_i0_fu_float64_add_428529_431234),
    .in1(out_ui_lt_expr_FU_32_0_32_204_i0_fu_float64_add_428529_430544));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_float64_add_428529_431238 (.out1(out_ui_lshift_expr_FU_32_0_32_191_i0_fu_float64_add_428529_431238),
    .in1(out_UUdata_converter_FU_152_i0_fu_float64_add_428529_431234),
    .in2(out_const_48));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1),
    .PRECISION(32)) fu_float64_add_428529_431241 (.out1(out_ui_rshift_expr_FU_32_0_32_221_i0_fu_float64_add_428529_431241),
    .in1(out_ui_lshift_expr_FU_32_0_32_191_i0_fu_float64_add_428529_431238),
    .in2(out_const_48));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_431261 (.out1(out_ui_cond_expr_FU_16_16_16_16_178_i0_fu_float64_add_428529_431261),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in2(out_const_2),
    .in3(out_ui_bit_and_expr_FU_16_0_16_162_i0_fu_float64_add_428529_428617));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(11),
    .BITSIZE_out1(11)) fu_float64_add_428529_431263 (.out1(out_ui_cond_expr_FU_16_16_16_16_178_i1_fu_float64_add_428529_431263),
    .in1(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in2(out_const_2),
    .in3(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630));
  lut_expr_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_431372 (.out1(out_lut_expr_FU_84_i0_fu_float64_add_428529_431372),
    .in1(out_const_8),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i1_fu_float64_add_428529_430228),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431385 (.out1(out_lut_expr_FU_86_i0_fu_float64_add_428529_431385),
    .in1(out_const_4),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i1_fu_float64_add_428529_430228),
    .in5(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(1)) fu_float64_add_428529_431391 (.out1(out_lut_expr_FU_87_i0_fu_float64_add_428529_431391),
    .in1(out_const_9),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i1_fu_float64_add_428529_430228),
    .in5(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431416 (.out1(out_lut_expr_FU_112_i0_fu_float64_add_428529_431416),
    .in1(out_const_5),
    .in2(out_ui_lt_expr_FU_64_64_64_208_i0_fu_float64_add_428529_430225),
    .in3(out_reg_33_reg_33),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(5),
    .BITSIZE_out1(5)) fu_float64_add_428529_431417 (.out1(out_multi_read_cond_FU_140_i0_fu_float64_add_428529_431417),
    .in1({out_reg_15_reg_15,
      out_reg_20_reg_20,
      out_reg_21_reg_21,
      out_reg_43_reg_43,
      out_reg_44_reg_44}));
  lut_expr_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_431429 (.out1(out_lut_expr_FU_113_i0_fu_float64_add_428529_431429),
    .in1(out_const_8),
    .in2(out_ui_lt_expr_FU_64_64_64_208_i0_fu_float64_add_428529_430225),
    .in3(out_reg_33_reg_33),
    .in4(out_ui_lt_expr_FU_64_64_64_208_i1_fu_float64_add_428529_430479),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_431439 (.out1(out_lut_expr_FU_73_i0_fu_float64_add_428529_431439),
    .in1(out_const_2),
    .in2(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in3(1'b0),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431442 (.out1(out_lut_expr_FU_114_i0_fu_float64_add_428529_431442),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i2_fu_float64_add_428529_430491),
    .in3(out_reg_22_reg_22),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431452 (.out1(out_lut_expr_FU_115_i0_fu_float64_add_428529_431452),
    .in1(out_const_4),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i2_fu_float64_add_428529_430491),
    .in3(out_reg_22_reg_22),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431462 (.out1(out_lut_expr_FU_74_i0_fu_float64_add_428529_431462),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in3(out_ui_eq_expr_FU_64_0_64_186_i4_fu_float64_add_428529_430482),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_float64_add_428529_431469 (.out1(out_multi_read_cond_FU_143_i0_fu_float64_add_428529_431469),
    .in1({out_reg_28_reg_28,
      out_reg_23_reg_23}));
  lut_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) fu_float64_add_428529_431475 (.out1(out_lut_expr_FU_75_i0_fu_float64_add_428529_431475),
    .in1(out_const_50),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in7(out_ui_eq_expr_FU_64_0_64_186_i4_fu_float64_add_428529_430482),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431491 (.out1(out_lut_expr_FU_66_i0_fu_float64_add_428529_431491),
    .in1(out_const_41),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_lut_expr_FU_65_i0_fu_float64_add_428529_432982),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_431510 (.out1(out_lut_expr_FU_68_i0_fu_float64_add_428529_431510),
    .in1(out_const_8),
    .in2(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in3(out_ui_eq_expr_FU_16_0_16_183_i1_fu_float64_add_428529_430580),
    .in4(out_lut_expr_FU_67_i0_fu_float64_add_428529_432987),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431517 (.out1(out_lut_expr_FU_107_i0_fu_float64_add_428529_431517),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i3_fu_float64_add_428529_430618),
    .in3(out_reg_25_reg_25),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431523 (.out1(out_lut_expr_FU_108_i0_fu_float64_add_428529_431523),
    .in1(out_const_4),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i3_fu_float64_add_428529_430618),
    .in3(out_reg_25_reg_25),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(4),
    .BITSIZE_out1(4)) fu_float64_add_428529_431537 (.out1(out_multi_read_cond_FU_116_i0_fu_float64_add_428529_431537),
    .in1({out_lut_expr_FU_107_i0_fu_float64_add_428529_431517,
      out_reg_30_reg_30,
      out_reg_26_reg_26,
      out_reg_24_reg_24}));
  lut_expr_FU #(.BITSIZE_in1(48),
    .BITSIZE_out1(1)) fu_float64_add_428529_431543 (.out1(out_lut_expr_FU_70_i0_fu_float64_add_428529_431543),
    .in1(out_const_51),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i5_fu_float64_add_428529_430577),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(43),
    .BITSIZE_out1(1)) fu_float64_add_428529_431549 (.out1(out_lut_expr_FU_71_i0_fu_float64_add_428529_431549),
    .in1(out_const_45),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i5_fu_float64_add_428529_430577),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(1)) fu_float64_add_428529_431569 (.out1(out_lut_expr_FU_90_i0_fu_float64_add_428529_431569),
    .in1(out_const_8),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(3)) fu_float64_add_428529_431576 (.out1(out_multi_read_cond_FU_121_i0_fu_float64_add_428529_431576),
    .in1({out_reg_82_reg_82,
      out_reg_74_reg_74,
      out_reg_66_reg_66}));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431582 (.out1(out_lut_expr_FU_91_i0_fu_float64_add_428529_431582),
    .in1(out_const_4),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222),
    .in5(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(1)) fu_float64_add_428529_431588 (.out1(out_lut_expr_FU_92_i0_fu_float64_add_428529_431588),
    .in1(out_const_9),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222),
    .in5(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431601 (.out1(out_lut_expr_FU_101_i0_fu_float64_add_428529_431601),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i1_fu_float64_add_428529_430336),
    .in3(out_reg_22_reg_22),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431611 (.out1(out_lut_expr_FU_102_i0_fu_float64_add_428529_431611),
    .in1(out_const_4),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i1_fu_float64_add_428529_430336),
    .in3(out_reg_22_reg_22),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431621 (.out1(out_lut_expr_FU_80_i0_fu_float64_add_428529_431621),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in3(out_ui_eq_expr_FU_64_0_64_186_i3_fu_float64_add_428529_430327),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_float64_add_428529_431628 (.out1(out_multi_read_cond_FU_135_i0_fu_float64_add_428529_431628),
    .in1({out_reg_80_reg_80,
      out_reg_76_reg_76}));
  lut_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) fu_float64_add_428529_431634 (.out1(out_lut_expr_FU_81_i0_fu_float64_add_428529_431634),
    .in1(out_const_50),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in7(out_ui_eq_expr_FU_64_0_64_186_i3_fu_float64_add_428529_430327),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_431676 (.out1(out_lut_expr_FU_96_i0_fu_float64_add_428529_431676),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i0_fu_float64_add_428529_430290),
    .in3(out_reg_25_reg_25),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_float64_add_428529_431682 (.out1(out_lut_expr_FU_97_i0_fu_float64_add_428529_431682),
    .in1(out_const_4),
    .in2(out_ui_eq_expr_FU_32_0_32_185_i0_fu_float64_add_428529_430290),
    .in3(out_reg_25_reg_25),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(4),
    .BITSIZE_out1(4)) fu_float64_add_428529_431696 (.out1(out_multi_read_cond_FU_103_i0_fu_float64_add_428529_431696),
    .in1({out_lut_expr_FU_96_i0_fu_float64_add_428529_431676,
      out_reg_78_reg_78,
      out_reg_77_reg_77,
      out_reg_24_reg_24}));
  lut_expr_FU #(.BITSIZE_in1(48),
    .BITSIZE_out1(1)) fu_float64_add_428529_431702 (.out1(out_lut_expr_FU_77_i0_fu_float64_add_428529_431702),
    .in1(out_const_51),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i2_fu_float64_add_428529_430249),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(43),
    .BITSIZE_out1(1)) fu_float64_add_428529_431708 (.out1(out_lut_expr_FU_78_i0_fu_float64_add_428529_431708),
    .in1(out_const_45),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i2_fu_float64_add_428529_430249),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431714 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i5_fu_float64_add_428529_431714),
    .in1(out_reg_73_reg_73),
    .in2(in_port_a),
    .in3(out_ui_bit_ior_expr_FU_0_64_64_168_i0_fu_float64_add_428529_428591));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_431716 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i4_fu_float64_add_428529_431716),
    .in1(out_lut_expr_FU_97_i0_fu_float64_add_428529_431682),
    .in2(out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0),
    .in3(out_reg_7_reg_7));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_float64_add_428529_431718 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i6_fu_float64_add_428529_431718),
    .in1(out_lut_expr_FU_97_i0_fu_float64_add_428529_431682),
    .in2(out_reg_71_reg_71),
    .in3(out_reg_83_reg_83));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_float64_add_428529_431721 (.out1(out_lut_expr_FU_134_i0_fu_float64_add_428529_431721),
    .in1(out_const_49),
    .in2(out_ui_lt_expr_FU_32_0_32_203_i1_fu_float64_add_428529_430374),
    .in3(out_reg_94_reg_94),
    .in4(out_reg_93_reg_93),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(62),
    .BITSIZE_in3(61),
    .BITSIZE_out1(61)) fu_float64_add_428529_431724 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i7_fu_float64_add_428529_431724),
    .in1(out_reg_93_reg_93),
    .in2(out_reg_68_reg_68),
    .in3(out_ui_bit_ior_expr_FU_64_64_64_174_i2_fu_float64_add_428529_428794));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(61),
    .BITSIZE_in3(1),
    .BITSIZE_out1(61)) fu_float64_add_428529_431733 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i8_fu_float64_add_428529_431733),
    .in1(out_lut_expr_FU_134_i0_fu_float64_add_428529_431721),
    .in2(out_ui_cond_expr_FU_64_64_64_64_180_i7_fu_float64_add_428529_431724),
    .in3(out_reg_67_reg_67));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_float64_add_428529_431742 (.out1(out_lut_expr_FU_142_i0_fu_float64_add_428529_431742),
    .in1(out_const_49),
    .in2(out_ui_lt_expr_FU_32_0_32_203_i2_fu_float64_add_428529_430529),
    .in3(out_reg_46_reg_46),
    .in4(out_reg_45_reg_45),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(63),
    .BITSIZE_in3(63),
    .BITSIZE_out1(63)) fu_float64_add_428529_431745 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i9_fu_float64_add_428529_431745),
    .in1(out_reg_45_reg_45),
    .in2(out_reg_12_reg_12),
    .in3(out_ui_bit_ior_expr_FU_64_64_64_174_i5_fu_float64_add_428529_429325));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(63),
    .BITSIZE_in3(1),
    .BITSIZE_out1(63)) fu_float64_add_428529_431754 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i10_fu_float64_add_428529_431754),
    .in1(out_lut_expr_FU_142_i0_fu_float64_add_428529_431742),
    .in2(out_ui_cond_expr_FU_64_64_64_64_180_i9_fu_float64_add_428529_431745),
    .in3(out_reg_11_reg_11));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_float64_add_428529_431762 (.out1(out_ui_cond_expr_FU_32_32_32_32_179_i5_fu_float64_add_428529_431762),
    .in1(out_lut_expr_FU_108_i0_fu_float64_add_428529_431523),
    .in2(out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0),
    .in3(out_reg_7_reg_7));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_float64_add_428529_431764 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i11_fu_float64_add_428529_431764),
    .in1(out_lut_expr_FU_108_i0_fu_float64_add_428529_431523),
    .in2(out_reg_18_reg_18),
    .in3(out_reg_32_reg_32));
  lut_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(1)) fu_float64_add_428529_431767 (.out1(out_lut_expr_FU_79_i0_fu_float64_add_428529_431767),
    .in1(out_const_59),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i2_fu_float64_add_428529_430249),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431770 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i12_fu_float64_add_428529_431770),
    .in1(out_lut_expr_FU_78_i0_fu_float64_add_428529_431708),
    .in2(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708),
    .in3(in_port_a));
  lut_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(1)) fu_float64_add_428529_431773 (.out1(out_lut_expr_FU_82_i0_fu_float64_add_428529_431773),
    .in1(out_const_58),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in7(out_ui_eq_expr_FU_64_0_64_186_i3_fu_float64_add_428529_430327),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431776 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i13_fu_float64_add_428529_431776),
    .in1(out_lut_expr_FU_80_i0_fu_float64_add_428529_431621),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_172_i0_fu_float64_add_428529_429540),
    .in3(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708));
  lut_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(1)) fu_float64_add_428529_431779 (.out1(out_lut_expr_FU_93_i0_fu_float64_add_428529_431779),
    .in1(out_const_24),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(out_ui_eq_expr_FU_64_0_64_186_i0_fu_float64_add_428529_430222),
    .in5(out_ui_eq_expr_FU_16_0_16_183_i0_fu_float64_add_428529_430220),
    .in6(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431782 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i14_fu_float64_add_428529_431782),
    .in1(out_reg_75_reg_75),
    .in2(out_reg_14_reg_14),
    .in3(out_ui_cond_expr_FU_64_64_64_64_180_i5_fu_float64_add_428529_431714));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(1),
    .BITSIZE_out1(64)) fu_float64_add_428529_431785 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i15_fu_float64_add_428529_431785),
    .in1(out_lut_expr_FU_87_i0_fu_float64_add_428529_431391),
    .in2(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708),
    .in3(out_const_0));
  lut_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(1)) fu_float64_add_428529_431788 (.out1(out_lut_expr_FU_76_i0_fu_float64_add_428529_431788),
    .in1(out_const_58),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_16_0_16_182_i1_fu_float64_add_428529_430427),
    .in7(out_ui_eq_expr_FU_64_0_64_186_i4_fu_float64_add_428529_430482),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431791 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i16_fu_float64_add_428529_431791),
    .in1(out_lut_expr_FU_74_i0_fu_float64_add_428529_431462),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_172_i1_fu_float64_add_428529_429695),
    .in3(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708));
  lut_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(1)) fu_float64_add_428529_431794 (.out1(out_lut_expr_FU_72_i0_fu_float64_add_428529_431794),
    .in1(out_const_59),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(out_ui_eq_expr_FU_64_0_64_186_i5_fu_float64_add_428529_430577),
    .in7(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_float64_add_428529_431797 (.out1(out_ui_cond_expr_FU_64_64_64_64_180_i17_fu_float64_add_428529_431797),
    .in1(out_lut_expr_FU_71_i0_fu_float64_add_428529_431549),
    .in2(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708),
    .in3(in_port_a));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_431862 (.out1(out_ui_rshift_expr_FU_64_0_64_226_i9_fu_float64_add_428529_431862),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_171_i2_fu_float64_add_428529_428853),
    .in2(out_const_17));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_float64_add_428529_431866 (.out1(out_ui_lshift_expr_FU_64_0_64_196_i5_fu_float64_add_428529_431866),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i6_fu_float64_add_428529_431718),
    .in2(out_const_17));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_float64_add_428529_431872 (.out1(out_ui_rshift_expr_FU_64_0_64_227_i8_fu_float64_add_428529_431872),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_170_i2_fu_float64_add_428529_429317),
    .in2(out_const_21));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_float64_add_428529_431876 (.out1(out_ui_lshift_expr_FU_64_0_64_198_i3_fu_float64_add_428529_431876),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i11_fu_float64_add_428529_431764),
    .in2(out_const_21));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_432101 (.out1(out_lut_expr_FU_50_i0_fu_float64_add_428529_432101),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941),
    .in3(1'b0),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_432598 (.out1(out_lut_expr_FU_88_i0_fu_float64_add_428529_432598),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_float64_add_428529_432639 (.out1(out_ui_extract_bit_expr_FU_11_i0_fu_float64_add_428529_432639),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_float64_add_428529_432643 (.out1(out_ui_extract_bit_expr_FU_12_i0_fu_float64_add_428529_432643),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_2));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_float64_add_428529_432647 (.out1(out_ui_extract_bit_expr_FU_13_i0_fu_float64_add_428529_432647),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_3));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_float64_add_428529_432651 (.out1(out_ui_extract_bit_expr_FU_14_i0_fu_float64_add_428529_432651),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_30));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_float64_add_428529_432655 (.out1(out_ui_extract_bit_expr_FU_15_i0_fu_float64_add_428529_432655),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_4));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_float64_add_428529_432659 (.out1(out_ui_extract_bit_expr_FU_16_i0_fu_float64_add_428529_432659),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_20));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_float64_add_428529_432663 (.out1(out_ui_extract_bit_expr_FU_17_i0_fu_float64_add_428529_432663),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_31));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_float64_add_428529_432667 (.out1(out_ui_extract_bit_expr_FU_18_i0_fu_float64_add_428529_432667),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_40));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432671 (.out1(out_ui_extract_bit_expr_FU_19_i0_fu_float64_add_428529_432671),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_5));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432675 (.out1(out_ui_extract_bit_expr_FU_20_i0_fu_float64_add_428529_432675),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_17));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432679 (.out1(out_ui_extract_bit_expr_FU_21_i0_fu_float64_add_428529_432679),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_21));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432683 (.out1(out_ui_extract_bit_expr_FU_22_i0_fu_float64_add_428529_432683),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_25));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432687 (.out1(out_ui_extract_bit_expr_FU_23_i0_fu_float64_add_428529_432687),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_32));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432691 (.out1(out_ui_extract_bit_expr_FU_24_i0_fu_float64_add_428529_432691),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_36));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432695 (.out1(out_ui_extract_bit_expr_FU_25_i0_fu_float64_add_428529_432695),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_41));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_float64_add_428529_432699 (.out1(out_ui_extract_bit_expr_FU_26_i0_fu_float64_add_428529_432699),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_46));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432703 (.out1(out_ui_extract_bit_expr_FU_27_i0_fu_float64_add_428529_432703),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_6));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432707 (.out1(out_ui_extract_bit_expr_FU_28_i0_fu_float64_add_428529_432707),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_16));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432711 (.out1(out_ui_extract_bit_expr_FU_29_i0_fu_float64_add_428529_432711),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_18));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432715 (.out1(out_ui_extract_bit_expr_FU_30_i0_fu_float64_add_428529_432715),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_19));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432719 (.out1(out_ui_extract_bit_expr_FU_31_i0_fu_float64_add_428529_432719),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_22));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432723 (.out1(out_ui_extract_bit_expr_FU_32_i0_fu_float64_add_428529_432723),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_23));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432727 (.out1(out_ui_extract_bit_expr_FU_33_i0_fu_float64_add_428529_432727),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_26));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432731 (.out1(out_ui_extract_bit_expr_FU_34_i0_fu_float64_add_428529_432731),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_27));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432735 (.out1(out_ui_extract_bit_expr_FU_35_i0_fu_float64_add_428529_432735),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_33));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432739 (.out1(out_ui_extract_bit_expr_FU_36_i0_fu_float64_add_428529_432739),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_34));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432743 (.out1(out_ui_extract_bit_expr_FU_37_i0_fu_float64_add_428529_432743),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_37));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432747 (.out1(out_ui_extract_bit_expr_FU_38_i0_fu_float64_add_428529_432747),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_39));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432751 (.out1(out_ui_extract_bit_expr_FU_39_i0_fu_float64_add_428529_432751),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_42));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432755 (.out1(out_ui_extract_bit_expr_FU_40_i0_fu_float64_add_428529_432755),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_43));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432759 (.out1(out_ui_extract_bit_expr_FU_41_i0_fu_float64_add_428529_432759),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_47));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_float64_add_428529_432763 (.out1(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .in2(out_const_48));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6)) fu_float64_add_428529_432941 (.out1(out_ui_extract_bit_expr_FU_5_i0_fu_float64_add_428529_432941),
    .in1(in_port_a),
    .in2(out_const_52));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6)) fu_float64_add_428529_432945 (.out1(out_ui_extract_bit_expr_FU_6_i0_fu_float64_add_428529_432945),
    .in1(in_port_b),
    .in2(out_const_52));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_432967 (.out1(out_lut_expr_FU_60_i0_fu_float64_add_428529_432967),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_11_i0_fu_float64_add_428529_432639),
    .in3(out_ui_extract_bit_expr_FU_12_i0_fu_float64_add_428529_432643),
    .in4(out_ui_extract_bit_expr_FU_13_i0_fu_float64_add_428529_432647),
    .in5(out_ui_extract_bit_expr_FU_14_i0_fu_float64_add_428529_432651),
    .in6(out_ui_extract_bit_expr_FU_15_i0_fu_float64_add_428529_432655),
    .in7(out_ui_extract_bit_expr_FU_16_i0_fu_float64_add_428529_432659),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_432970 (.out1(out_lut_expr_FU_61_i0_fu_float64_add_428529_432970),
    .in1(out_const_12),
    .in2(out_ui_extract_bit_expr_FU_17_i0_fu_float64_add_428529_432663),
    .in3(out_ui_extract_bit_expr_FU_18_i0_fu_float64_add_428529_432667),
    .in4(out_ui_extract_bit_expr_FU_19_i0_fu_float64_add_428529_432671),
    .in5(out_ui_extract_bit_expr_FU_20_i0_fu_float64_add_428529_432675),
    .in6(out_ui_extract_bit_expr_FU_21_i0_fu_float64_add_428529_432679),
    .in7(out_lut_expr_FU_60_i0_fu_float64_add_428529_432967),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_432973 (.out1(out_lut_expr_FU_62_i0_fu_float64_add_428529_432973),
    .in1(out_const_12),
    .in2(out_ui_extract_bit_expr_FU_22_i0_fu_float64_add_428529_432683),
    .in3(out_ui_extract_bit_expr_FU_23_i0_fu_float64_add_428529_432687),
    .in4(out_ui_extract_bit_expr_FU_24_i0_fu_float64_add_428529_432691),
    .in5(out_ui_extract_bit_expr_FU_25_i0_fu_float64_add_428529_432695),
    .in6(out_ui_extract_bit_expr_FU_26_i0_fu_float64_add_428529_432699),
    .in7(out_lut_expr_FU_61_i0_fu_float64_add_428529_432970),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_432976 (.out1(out_lut_expr_FU_63_i0_fu_float64_add_428529_432976),
    .in1(out_const_12),
    .in2(out_ui_extract_bit_expr_FU_27_i0_fu_float64_add_428529_432703),
    .in3(out_ui_extract_bit_expr_FU_28_i0_fu_float64_add_428529_432707),
    .in4(out_ui_extract_bit_expr_FU_29_i0_fu_float64_add_428529_432711),
    .in5(out_ui_extract_bit_expr_FU_30_i0_fu_float64_add_428529_432715),
    .in6(out_ui_extract_bit_expr_FU_31_i0_fu_float64_add_428529_432719),
    .in7(out_lut_expr_FU_62_i0_fu_float64_add_428529_432973),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_432979 (.out1(out_lut_expr_FU_64_i0_fu_float64_add_428529_432979),
    .in1(out_const_12),
    .in2(out_ui_extract_bit_expr_FU_32_i0_fu_float64_add_428529_432723),
    .in3(out_ui_extract_bit_expr_FU_33_i0_fu_float64_add_428529_432727),
    .in4(out_ui_extract_bit_expr_FU_34_i0_fu_float64_add_428529_432731),
    .in5(out_ui_extract_bit_expr_FU_35_i0_fu_float64_add_428529_432735),
    .in6(out_ui_extract_bit_expr_FU_36_i0_fu_float64_add_428529_432739),
    .in7(out_lut_expr_FU_63_i0_fu_float64_add_428529_432976),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_float64_add_428529_432982 (.out1(out_lut_expr_FU_65_i0_fu_float64_add_428529_432982),
    .in1(out_const_12),
    .in2(out_ui_extract_bit_expr_FU_37_i0_fu_float64_add_428529_432743),
    .in3(out_ui_extract_bit_expr_FU_38_i0_fu_float64_add_428529_432747),
    .in4(out_ui_extract_bit_expr_FU_39_i0_fu_float64_add_428529_432751),
    .in5(out_ui_extract_bit_expr_FU_40_i0_fu_float64_add_428529_432755),
    .in6(out_ui_extract_bit_expr_FU_41_i0_fu_float64_add_428529_432759),
    .in7(out_lut_expr_FU_64_i0_fu_float64_add_428529_432979),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_float64_add_428529_432987 (.out1(out_lut_expr_FU_67_i0_fu_float64_add_428529_432987),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_float64_add_428529_432763),
    .in3(out_lut_expr_FU_65_i0_fu_float64_add_428529_432982),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_float64_add_428529_432992 (.out1(out_lut_expr_FU_69_i0_fu_float64_add_428529_432992),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_182_i0_fu_float64_add_428529_430217),
    .in3(out_lut_expr_FU_67_i0_fu_float64_add_428529_432987),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(1)) fu_float64_add_428529_433010 (.out1(out_lut_expr_FU_85_i0_fu_float64_add_428529_433010),
    .in1(out_const_44),
    .in2(out_ui_eq_expr_FU_16_0_16_184_i0_fu_float64_add_428529_430444),
    .in3(out_ui_ne_expr_FU_64_0_64_211_i2_fu_float64_add_428529_430447),
    .in4(out_ui_eq_expr_FU_16_0_16_184_i1_fu_float64_add_428529_430450),
    .in5(out_ui_ne_expr_FU_64_0_64_211_i3_fu_float64_add_428529_430453),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  or or_or_roundAndPackFloat64_231_i00( s_roundAndPackFloat64_231_i00, selector_IN_UNBOUNDED_float64_add_428529_428746, selector_IN_UNBOUNDED_float64_add_428529_428926);
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_322_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_323_reg_1_0_0_0),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_324_reg_10_0_0_0),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_100 (.out1(out_reg_100_reg_100),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i1_fu_float64_add_428529_428896),
    .wenable(wrenable_reg_100));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_101 (.out1(out_reg_101_reg_101),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_326_reg_101_0_0_0),
    .wenable(wrenable_reg_101));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_49_i0_fu_float64_add_428529_429360),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i2_fu_float64_add_428529_431064),
    .wenable(wrenable_reg_12));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_47_i0_fu_float64_add_428529_429341),
    .wenable(wrenable_reg_13));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i3_fu_float64_add_428529_429708),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_83_i0_fu_float64_add_428529_429803),
    .wenable(wrenable_reg_15));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_43_i0_fu_float64_add_428529_430463),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_53_i0_fu_float64_add_428529_430572),
    .wenable(wrenable_reg_17));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i0_fu_float64_add_428529_430853),
    .wenable(wrenable_reg_18));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i1_fu_float64_add_428529_430856),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_336_reg_2_0_0_0),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_84_i0_fu_float64_add_428529_431372),
    .wenable(wrenable_reg_20));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_86_i0_fu_float64_add_428529_431385),
    .wenable(wrenable_reg_21));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_73_i0_fu_float64_add_428529_431439),
    .wenable(wrenable_reg_22));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_75_i0_fu_float64_add_428529_431475),
    .wenable(wrenable_reg_23));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_66_i0_fu_float64_add_428529_431491),
    .wenable(wrenable_reg_24));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_68_i0_fu_float64_add_428529_431510),
    .wenable(wrenable_reg_25));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_70_i0_fu_float64_add_428529_431543),
    .wenable(wrenable_reg_26));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i15_fu_float64_add_428529_431785),
    .wenable(wrenable_reg_27));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_76_i0_fu_float64_add_428529_431788),
    .wenable(wrenable_reg_28));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i16_fu_float64_add_428529_431791),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_16_0_16_162_i1_fu_float64_add_428529_428630),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_72_i0_fu_float64_add_428529_431794),
    .wenable(wrenable_reg_30));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_31 (.out1(out_reg_31_reg_31),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i17_fu_float64_add_428529_431797),
    .wenable(wrenable_reg_31));
  register_STD #(.BITSIZE_in1(53),
    .BITSIZE_out1(53)) reg_32 (.out1(out_reg_32_reg_32),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_227_i8_fu_float64_add_428529_431872),
    .wenable(wrenable_reg_32));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_33 (.out1(out_reg_33_reg_33),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_88_i0_fu_float64_add_428529_432598),
    .wenable(wrenable_reg_33));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_34 (.out1(out_reg_34_reg_34),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i3_fu_float64_add_428529_428920),
    .wenable(wrenable_reg_34));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_35 (.out1(out_reg_35_reg_35),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_110_i0_fu_float64_add_428529_429306),
    .wenable(wrenable_reg_35));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_36 (.out1(out_reg_36_reg_36),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_198_i3_fu_float64_add_428529_431876),
    .wenable(wrenable_reg_36));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_37 (.out1(out_reg_37_reg_37),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_111_i0_fu_float64_add_428529_429282),
    .wenable(wrenable_reg_37));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_38 (.out1(out_reg_38_reg_38),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i5_fu_float64_add_428529_431762),
    .wenable(wrenable_reg_38));
  register_STD #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_39 (.out1(out_reg_39_reg_39),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0),
    .wenable(wrenable_reg_39));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_358_reg_4_0_1_0),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_40 (.out1(out_reg_40_reg_40),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_155_i0_fu_float64_add_428529_429298),
    .wenable(wrenable_reg_40));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_41 (.out1(out_reg_41_reg_41),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i4_fu_float64_add_428529_429338),
    .wenable(wrenable_reg_41));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_42 (.out1(out_reg_42_reg_42),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_106_i0_fu_float64_add_428529_429355),
    .wenable(wrenable_reg_42));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_43 (.out1(out_reg_43_reg_43),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_112_i0_fu_float64_add_428529_431416),
    .wenable(wrenable_reg_43));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_44 (.out1(out_reg_44_reg_44),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_113_i0_fu_float64_add_428529_431429),
    .wenable(wrenable_reg_44));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_45 (.out1(out_reg_45_reg_45),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_114_i0_fu_float64_add_428529_431442),
    .wenable(wrenable_reg_45));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_46 (.out1(out_reg_46_reg_46),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_115_i0_fu_float64_add_428529_431452),
    .wenable(wrenable_reg_46));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_47 (.out1(out_reg_47_reg_47),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i6_fu_float64_add_428529_429419),
    .wenable(wrenable_reg_47));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_48 (.out1(out_reg_48_reg_48),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i5_fu_float64_add_428529_429407),
    .wenable(wrenable_reg_48));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_49 (.out1(out_reg_49_reg_49),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_139_i0_fu_float64_add_428529_429346),
    .wenable(wrenable_reg_49));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_369_reg_5_0_0_1),
    .wenable(wrenable_reg_5));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_50 (.out1(out_reg_50_reg_50),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_137_i0_fu_float64_add_428529_429332),
    .wenable(wrenable_reg_50));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_51 (.out1(out_reg_51_reg_51),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_negate_expr_FU_32_32_213_i1_fu_float64_add_428529_429335),
    .wenable(wrenable_reg_51));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_52 (.out1(out_reg_52_reg_52),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_372_reg_52_0_0_0),
    .wenable(wrenable_reg_52));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_53 (.out1(out_reg_53_reg_53),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_373_reg_53_0_0_0),
    .wenable(wrenable_reg_53));
  register_STD #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_54 (.out1(out_reg_54_reg_54),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_16_0_16_187_i0_fu_float64_add_428529_430565),
    .wenable(wrenable_reg_54));
  register_STD #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_55 (.out1(out_reg_55_reg_55),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_8_0_8_230_i2_fu_float64_add_428529_431140),
    .wenable(wrenable_reg_55));
  register_STD #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_56 (.out1(out_reg_56_reg_56),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_220_i0_fu_float64_add_428529_431143),
    .wenable(wrenable_reg_56));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_57 (.out1(out_reg_57_reg_57),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_xor_expr_FU_32_0_32_177_i0_fu_float64_add_428529_428946),
    .wenable(wrenable_reg_57));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_58 (.out1(out_reg_58_reg_58),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_153_i0_fu_float64_add_428529_429389),
    .wenable(wrenable_reg_58));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_59 (.out1(out_reg_59_reg_59),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i2_fu_float64_add_428529_428937),
    .wenable(wrenable_reg_59));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_380_reg_6_0_0_0),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_60 (.out1(out_reg_60_reg_60),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0),
    .wenable(wrenable_reg_60));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_61 (.out1(out_reg_61_reg_61),
    .clock(clock),
    .reset(reset),
    .in1(out_roundAndPackFloat64_231_i0_roundAndPackFloat64_231_i0),
    .wenable(wrenable_reg_61));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_62 (.out1(out_reg_62_reg_62),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i4_fu_float64_add_428529_429397),
    .wenable(wrenable_reg_62));
  register_SE #(.BITSIZE_in1(61),
    .BITSIZE_out1(61)) reg_63 (.out1(out_reg_63_reg_63),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_384_reg_63_0_0_0),
    .wenable(wrenable_reg_63));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_64 (.out1(out_reg_64_reg_64),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_385_reg_64_0_1_0),
    .wenable(wrenable_reg_64));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_65 (.out1(out_reg_65_reg_65),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_197_i0_fu_float64_add_428529_430849),
    .wenable(wrenable_reg_65));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_66 (.out1(out_reg_66_reg_66),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_89_i0_fu_float64_add_428529_428702),
    .wenable(wrenable_reg_66));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_67 (.out1(out_reg_67_reg_67),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_58_i0_fu_float64_add_428529_428830),
    .wenable(wrenable_reg_67));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_68 (.out1(out_reg_68_reg_68),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i4_fu_float64_add_428529_430946),
    .wenable(wrenable_reg_68));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_69 (.out1(out_reg_69_reg_69),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_56_i0_fu_float64_add_428529_428810),
    .wenable(wrenable_reg_69));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_minus_expr_FU_16_16_16_209_i0_fu_float64_add_428529_428672),
    .wenable(wrenable_reg_7));
  register_STD #(.BITSIZE_in1(54),
    .BITSIZE_out1(54)) reg_70 (.out1(out_reg_70_reg_70),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i0_fu_float64_add_428529_430816),
    .wenable(wrenable_reg_70));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_71 (.out1(out_reg_71_reg_71),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i2_fu_float64_add_428529_430832),
    .wenable(wrenable_reg_71));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_72 (.out1(out_reg_72_reg_72),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i3_fu_float64_add_428529_430835),
    .wenable(wrenable_reg_72));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_73 (.out1(out_reg_73_reg_73),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_90_i0_fu_float64_add_428529_431569),
    .wenable(wrenable_reg_73));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_74 (.out1(out_reg_74_reg_74),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_91_i0_fu_float64_add_428529_431582),
    .wenable(wrenable_reg_74));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_75 (.out1(out_reg_75_reg_75),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_92_i0_fu_float64_add_428529_431588),
    .wenable(wrenable_reg_75));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_76 (.out1(out_reg_76_reg_76),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_81_i0_fu_float64_add_428529_431634),
    .wenable(wrenable_reg_76));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_77 (.out1(out_reg_77_reg_77),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_77_i0_fu_float64_add_428529_431702),
    .wenable(wrenable_reg_77));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_78 (.out1(out_reg_78_reg_78),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_79_i0_fu_float64_add_428529_431767),
    .wenable(wrenable_reg_78));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_79 (.out1(out_reg_79_reg_79),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i12_fu_float64_add_428529_431770),
    .wenable(wrenable_reg_79));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_51_i0_fu_float64_add_428529_428935),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_80 (.out1(out_reg_80_reg_80),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_82_i0_fu_float64_add_428529_431773),
    .wenable(wrenable_reg_80));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_81 (.out1(out_reg_81_reg_81),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i13_fu_float64_add_428529_431776),
    .wenable(wrenable_reg_81));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_82 (.out1(out_reg_82_reg_82),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_93_i0_fu_float64_add_428529_431779),
    .wenable(wrenable_reg_82));
  register_STD #(.BITSIZE_in1(53),
    .BITSIZE_out1(53)) reg_83 (.out1(out_reg_83_reg_83),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_226_i9_fu_float64_add_428529_431862),
    .wenable(wrenable_reg_83));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_84 (.out1(out_reg_84_reg_84),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i0_fu_float64_add_428529_428739),
    .wenable(wrenable_reg_84));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_85 (.out1(out_reg_85_reg_85),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_99_i0_fu_float64_add_428529_428880),
    .wenable(wrenable_reg_85));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_86 (.out1(out_reg_86_reg_86),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_196_i5_fu_float64_add_428529_431866),
    .wenable(wrenable_reg_86));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_87 (.out1(out_reg_87_reg_87),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_100_i0_fu_float64_add_428529_428855),
    .wenable(wrenable_reg_87));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_88 (.out1(out_reg_88_reg_88),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_32_32_32_32_179_i4_fu_float64_add_428529_431716),
    .wenable(wrenable_reg_88));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_89 (.out1(out_reg_89_reg_89),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_124_i0_fu_float64_add_428529_428871),
    .wenable(wrenable_reg_89));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_413_reg_9_0_0_0),
    .wenable(wrenable_reg_9));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_90 (.out1(out_reg_90_reg_90),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_216_i1_fu_float64_add_428529_428807),
    .wenable(wrenable_reg_90));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_91 (.out1(out_reg_91_reg_91),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_95_i0_fu_float64_add_428529_428824),
    .wenable(wrenable_reg_91));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_92 (.out1(out_reg_92_reg_92),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_416_reg_92_0_0_1),
    .wenable(wrenable_reg_92));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_93 (.out1(out_reg_93_reg_93),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_101_i0_fu_float64_add_428529_431601),
    .wenable(wrenable_reg_93));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_94 (.out1(out_reg_94_reg_94),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_102_i0_fu_float64_add_428529_431611),
    .wenable(wrenable_reg_94));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_95 (.out1(out_reg_95_reg_95),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_180_i14_fu_float64_add_428529_431782),
    .wenable(wrenable_reg_95));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_96 (.out1(out_reg_96_reg_96),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_169_i2_fu_float64_add_428529_428908),
    .wenable(wrenable_reg_96));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_97 (.out1(out_reg_97_reg_97),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_120_i0_fu_float64_add_428529_428815),
    .wenable(wrenable_reg_97));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_98 (.out1(out_reg_98_reg_98),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_118_i0_fu_float64_add_428529_428801),
    .wenable(wrenable_reg_98));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_99 (.out1(out_reg_99_reg_99),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_negate_expr_FU_32_32_213_i0_fu_float64_add_428529_428804),
    .wenable(wrenable_reg_99));
  roundAndPackFloat64 #(.MEM_var_428736_428529(MEM_var_428736_428529)) roundAndPackFloat64_231_i0 (.done_port(s_done_roundAndPackFloat64_231_i0),
    .return_port(out_roundAndPackFloat64_231_i0_roundAndPackFloat64_231_i0),
    .proxy_in1_428736(sig_out_vector_bus_mergerproxy_in10_),
    .proxy_in2r_428736(sig_out_vector_bus_mergerproxy_in2r1_),
    .proxy_in2w_428736(sig_out_vector_bus_mergerproxy_in2w2_),
    .proxy_in3r_428736(sig_out_vector_bus_mergerproxy_in3r3_),
    .proxy_in3w_428736(sig_out_vector_bus_mergerproxy_in3w4_),
    .proxy_in4r_428736(sig_out_vector_bus_mergerproxy_in4r5_),
    .proxy_in4w_428736(sig_out_vector_bus_mergerproxy_in4w6_),
    .proxy_sel_LOAD_428736(sig_out_vector_bus_mergerproxy_sel_LOAD7_),
    .proxy_sel_STORE_428736(sig_out_vector_bus_mergerproxy_sel_STORE8_),
    .clock(clock),
    .reset(reset),
    .start_port(s_roundAndPackFloat64_231_i00),
    .zSign(out_conv_out_reg_6_reg_6_1_32),
    .zExp(out_MUX_425_roundAndPackFloat64_231_i0_1_0_0),
    .zSig(out_MUX_426_roundAndPackFloat64_231_i0_2_0_0),
    .proxy_out1_428736(Sproxy_out1_428736));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) ui_lshift_expr_FU_64_64_64_200_i0 (.out1(out_ui_lshift_expr_FU_64_64_64_200_i0_ui_lshift_expr_FU_64_64_64_200_i0),
    .in1(out_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0),
    .in2(out_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) ui_plus_expr_FU_32_0_32_215_i0 (.out1(out_ui_plus_expr_FU_32_0_32_215_i0_ui_plus_expr_FU_32_0_32_215_i0),
    .in1(out_reg_7_reg_7),
    .in2(out_const_60));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(63),
    .PRECISION(64)) ui_rshift_expr_FU_64_64_64_229_i0 (.out1(out_ui_rshift_expr_FU_64_64_64_229_i0_ui_rshift_expr_FU_64_64_64_229_i0),
    .in1(out_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0),
    .in2(out_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0));
  // io-signal post fix
  assign return_port = out_MUX_68_gimple_return_FU_105_i0_0_2_0;
  assign OUT_CONDITION_float64_add_428529_428674 = out_read_cond_FU_94_i0_fu_float64_add_428529_428674;
  assign OUT_CONDITION_float64_add_428529_429767 = out_read_cond_FU_125_i0_fu_float64_add_428529_429767;
  assign OUT_CONDITION_float64_add_428529_429858 = out_read_cond_FU_156_i0_fu_float64_add_428529_429858;
  assign OUT_MULTIIF_float64_add_428529_431417 = out_multi_read_cond_FU_140_i0_fu_float64_add_428529_431417;
  assign OUT_MULTIIF_float64_add_428529_431469 = out_multi_read_cond_FU_143_i0_fu_float64_add_428529_431469;
  assign OUT_MULTIIF_float64_add_428529_431537 = out_multi_read_cond_FU_116_i0_fu_float64_add_428529_431537;
  assign OUT_MULTIIF_float64_add_428529_431576 = out_multi_read_cond_FU_121_i0_fu_float64_add_428529_431576;
  assign OUT_MULTIIF_float64_add_428529_431628 = out_multi_read_cond_FU_135_i0_fu_float64_add_428529_431628;
  assign OUT_MULTIIF_float64_add_428529_431696 = out_multi_read_cond_FU_103_i0_fu_float64_add_428529_431696;
  assign OUT_UNBOUNDED_float64_add_428529_428746 = s_done_roundAndPackFloat64_231_i0;
  assign OUT_UNBOUNDED_float64_add_428529_428926 = s_done_roundAndPackFloat64_231_i0;

endmodule

// FSM based controller description for float64_add
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_float64_add(done_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE,
  selector_IN_UNBOUNDED_float64_add_428529_428746,
  selector_IN_UNBOUNDED_float64_add_428529_428926,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1,
  selector_MUX_322_reg_0_0_0_0,
  selector_MUX_323_reg_1_0_0_0,
  selector_MUX_324_reg_10_0_0_0,
  selector_MUX_326_reg_101_0_0_0,
  selector_MUX_336_reg_2_0_0_0,
  selector_MUX_358_reg_4_0_0_0,
  selector_MUX_358_reg_4_0_0_1,
  selector_MUX_358_reg_4_0_1_0,
  selector_MUX_369_reg_5_0_0_0,
  selector_MUX_369_reg_5_0_0_1,
  selector_MUX_372_reg_52_0_0_0,
  selector_MUX_373_reg_53_0_0_0,
  selector_MUX_380_reg_6_0_0_0,
  selector_MUX_384_reg_63_0_0_0,
  selector_MUX_385_reg_64_0_0_0,
  selector_MUX_385_reg_64_0_0_1,
  selector_MUX_385_reg_64_0_1_0,
  selector_MUX_413_reg_9_0_0_0,
  selector_MUX_416_reg_92_0_0_0,
  selector_MUX_416_reg_92_0_0_1,
  selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0,
  selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_1,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_2,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_3,
  selector_MUX_68_gimple_return_FU_105_i0_0_0_4,
  selector_MUX_68_gimple_return_FU_105_i0_0_1_0,
  selector_MUX_68_gimple_return_FU_105_i0_0_1_1,
  selector_MUX_68_gimple_return_FU_105_i0_0_2_0,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1,
  selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1,
  selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1,
  selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1,
  selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_100,
  wrenable_reg_101,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_15,
  wrenable_reg_16,
  wrenable_reg_17,
  wrenable_reg_18,
  wrenable_reg_19,
  wrenable_reg_2,
  wrenable_reg_20,
  wrenable_reg_21,
  wrenable_reg_22,
  wrenable_reg_23,
  wrenable_reg_24,
  wrenable_reg_25,
  wrenable_reg_26,
  wrenable_reg_27,
  wrenable_reg_28,
  wrenable_reg_29,
  wrenable_reg_3,
  wrenable_reg_30,
  wrenable_reg_31,
  wrenable_reg_32,
  wrenable_reg_33,
  wrenable_reg_34,
  wrenable_reg_35,
  wrenable_reg_36,
  wrenable_reg_37,
  wrenable_reg_38,
  wrenable_reg_39,
  wrenable_reg_4,
  wrenable_reg_40,
  wrenable_reg_41,
  wrenable_reg_42,
  wrenable_reg_43,
  wrenable_reg_44,
  wrenable_reg_45,
  wrenable_reg_46,
  wrenable_reg_47,
  wrenable_reg_48,
  wrenable_reg_49,
  wrenable_reg_5,
  wrenable_reg_50,
  wrenable_reg_51,
  wrenable_reg_52,
  wrenable_reg_53,
  wrenable_reg_54,
  wrenable_reg_55,
  wrenable_reg_56,
  wrenable_reg_57,
  wrenable_reg_58,
  wrenable_reg_59,
  wrenable_reg_6,
  wrenable_reg_60,
  wrenable_reg_61,
  wrenable_reg_62,
  wrenable_reg_63,
  wrenable_reg_64,
  wrenable_reg_65,
  wrenable_reg_66,
  wrenable_reg_67,
  wrenable_reg_68,
  wrenable_reg_69,
  wrenable_reg_7,
  wrenable_reg_70,
  wrenable_reg_71,
  wrenable_reg_72,
  wrenable_reg_73,
  wrenable_reg_74,
  wrenable_reg_75,
  wrenable_reg_76,
  wrenable_reg_77,
  wrenable_reg_78,
  wrenable_reg_79,
  wrenable_reg_8,
  wrenable_reg_80,
  wrenable_reg_81,
  wrenable_reg_82,
  wrenable_reg_83,
  wrenable_reg_84,
  wrenable_reg_85,
  wrenable_reg_86,
  wrenable_reg_87,
  wrenable_reg_88,
  wrenable_reg_89,
  wrenable_reg_9,
  wrenable_reg_90,
  wrenable_reg_91,
  wrenable_reg_92,
  wrenable_reg_93,
  wrenable_reg_94,
  wrenable_reg_95,
  wrenable_reg_96,
  wrenable_reg_97,
  wrenable_reg_98,
  wrenable_reg_99,
  OUT_CONDITION_float64_add_428529_428674,
  OUT_CONDITION_float64_add_428529_429767,
  OUT_CONDITION_float64_add_428529_429858,
  OUT_MULTIIF_float64_add_428529_431417,
  OUT_MULTIIF_float64_add_428529_431469,
  OUT_MULTIIF_float64_add_428529_431537,
  OUT_MULTIIF_float64_add_428529_431576,
  OUT_MULTIIF_float64_add_428529_431628,
  OUT_MULTIIF_float64_add_428529_431696,
  OUT_UNBOUNDED_float64_add_428529_428746,
  OUT_UNBOUNDED_float64_add_428529_428926,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_float64_add_428529_428674;
  input OUT_CONDITION_float64_add_428529_429767;
  input OUT_CONDITION_float64_add_428529_429858;
  input [4:0] OUT_MULTIIF_float64_add_428529_431417;
  input [1:0] OUT_MULTIIF_float64_add_428529_431469;
  input [3:0] OUT_MULTIIF_float64_add_428529_431537;
  input [2:0] OUT_MULTIIF_float64_add_428529_431576;
  input [1:0] OUT_MULTIIF_float64_add_428529_431628;
  input [3:0] OUT_MULTIIF_float64_add_428529_431696;
  input OUT_UNBOUNDED_float64_add_428529_428746;
  input OUT_UNBOUNDED_float64_add_428529_428926;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  output selector_IN_UNBOUNDED_float64_add_428529_428746;
  output selector_IN_UNBOUNDED_float64_add_428529_428926;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1;
  output selector_MUX_322_reg_0_0_0_0;
  output selector_MUX_323_reg_1_0_0_0;
  output selector_MUX_324_reg_10_0_0_0;
  output selector_MUX_326_reg_101_0_0_0;
  output selector_MUX_336_reg_2_0_0_0;
  output selector_MUX_358_reg_4_0_0_0;
  output selector_MUX_358_reg_4_0_0_1;
  output selector_MUX_358_reg_4_0_1_0;
  output selector_MUX_369_reg_5_0_0_0;
  output selector_MUX_369_reg_5_0_0_1;
  output selector_MUX_372_reg_52_0_0_0;
  output selector_MUX_373_reg_53_0_0_0;
  output selector_MUX_380_reg_6_0_0_0;
  output selector_MUX_384_reg_63_0_0_0;
  output selector_MUX_385_reg_64_0_0_0;
  output selector_MUX_385_reg_64_0_0_1;
  output selector_MUX_385_reg_64_0_1_0;
  output selector_MUX_413_reg_9_0_0_0;
  output selector_MUX_416_reg_92_0_0_0;
  output selector_MUX_416_reg_92_0_0_1;
  output selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0;
  output selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0;
  output selector_MUX_68_gimple_return_FU_105_i0_0_0_0;
  output selector_MUX_68_gimple_return_FU_105_i0_0_0_1;
  output selector_MUX_68_gimple_return_FU_105_i0_0_0_2;
  output selector_MUX_68_gimple_return_FU_105_i0_0_0_3;
  output selector_MUX_68_gimple_return_FU_105_i0_0_0_4;
  output selector_MUX_68_gimple_return_FU_105_i0_0_1_0;
  output selector_MUX_68_gimple_return_FU_105_i0_0_1_1;
  output selector_MUX_68_gimple_return_FU_105_i0_0_2_0;
  output selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0;
  output selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1;
  output selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0;
  output selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0;
  output selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1;
  output selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0;
  output selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0;
  output selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1;
  output selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0;
  output selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0;
  output selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1;
  output selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_100;
  output wrenable_reg_101;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_15;
  output wrenable_reg_16;
  output wrenable_reg_17;
  output wrenable_reg_18;
  output wrenable_reg_19;
  output wrenable_reg_2;
  output wrenable_reg_20;
  output wrenable_reg_21;
  output wrenable_reg_22;
  output wrenable_reg_23;
  output wrenable_reg_24;
  output wrenable_reg_25;
  output wrenable_reg_26;
  output wrenable_reg_27;
  output wrenable_reg_28;
  output wrenable_reg_29;
  output wrenable_reg_3;
  output wrenable_reg_30;
  output wrenable_reg_31;
  output wrenable_reg_32;
  output wrenable_reg_33;
  output wrenable_reg_34;
  output wrenable_reg_35;
  output wrenable_reg_36;
  output wrenable_reg_37;
  output wrenable_reg_38;
  output wrenable_reg_39;
  output wrenable_reg_4;
  output wrenable_reg_40;
  output wrenable_reg_41;
  output wrenable_reg_42;
  output wrenable_reg_43;
  output wrenable_reg_44;
  output wrenable_reg_45;
  output wrenable_reg_46;
  output wrenable_reg_47;
  output wrenable_reg_48;
  output wrenable_reg_49;
  output wrenable_reg_5;
  output wrenable_reg_50;
  output wrenable_reg_51;
  output wrenable_reg_52;
  output wrenable_reg_53;
  output wrenable_reg_54;
  output wrenable_reg_55;
  output wrenable_reg_56;
  output wrenable_reg_57;
  output wrenable_reg_58;
  output wrenable_reg_59;
  output wrenable_reg_6;
  output wrenable_reg_60;
  output wrenable_reg_61;
  output wrenable_reg_62;
  output wrenable_reg_63;
  output wrenable_reg_64;
  output wrenable_reg_65;
  output wrenable_reg_66;
  output wrenable_reg_67;
  output wrenable_reg_68;
  output wrenable_reg_69;
  output wrenable_reg_7;
  output wrenable_reg_70;
  output wrenable_reg_71;
  output wrenable_reg_72;
  output wrenable_reg_73;
  output wrenable_reg_74;
  output wrenable_reg_75;
  output wrenable_reg_76;
  output wrenable_reg_77;
  output wrenable_reg_78;
  output wrenable_reg_79;
  output wrenable_reg_8;
  output wrenable_reg_80;
  output wrenable_reg_81;
  output wrenable_reg_82;
  output wrenable_reg_83;
  output wrenable_reg_84;
  output wrenable_reg_85;
  output wrenable_reg_86;
  output wrenable_reg_87;
  output wrenable_reg_88;
  output wrenable_reg_89;
  output wrenable_reg_9;
  output wrenable_reg_90;
  output wrenable_reg_91;
  output wrenable_reg_92;
  output wrenable_reg_93;
  output wrenable_reg_94;
  output wrenable_reg_95;
  output wrenable_reg_96;
  output wrenable_reg_97;
  output wrenable_reg_98;
  output wrenable_reg_99;
  parameter [49:0] S_0 = 50'b00000000000000000000000000000000000000000000000001,
    S_2 = 50'b00000000000000000000000000000000000000000000000100,
    S_48 = 50'b01000000000000000000000000000000000000000000000000,
    S_39 = 50'b00000000001000000000000000000000000000000000000000,
    S_40 = 50'b00000000010000000000000000000000000000000000000000,
    S_41 = 50'b00000000100000000000000000000000000000000000000000,
    S_42 = 50'b00000001000000000000000000000000000000000000000000,
    S_43 = 50'b00000010000000000000000000000000000000000000000000,
    S_20 = 50'b00000000000000000000000000000100000000000000000000,
    S_49 = 50'b10000000000000000000000000000000000000000000000000,
    S_28 = 50'b00000000000000000000010000000000000000000000000000,
    S_25 = 50'b00000000000000000000000010000000000000000000000000,
    S_26 = 50'b00000000000000000000000100000000000000000000000000,
    S_27 = 50'b00000000000000000000001000000000000000000000000000,
    S_22 = 50'b00000000000000000000000000010000000000000000000000,
    S_23 = 50'b00000000000000000000000000100000000000000000000000,
    S_24 = 50'b00000000000000000000000001000000000000000000000000,
    S_21 = 50'b00000000000000000000000000001000000000000000000000,
    S_47 = 50'b00100000000000000000000000000000000000000000000000,
    S_29 = 50'b00000000000000000000100000000000000000000000000000,
    S_33 = 50'b00000000000000001000000000000000000000000000000000,
    S_34 = 50'b00000000000000010000000000000000000000000000000000,
    S_35 = 50'b00000000000000100000000000000000000000000000000000,
    S_36 = 50'b00000000000001000000000000000000000000000000000000,
    S_37 = 50'b00000000000010000000000000000000000000000000000000,
    S_38 = 50'b00000000000100000000000000000000000000000000000000,
    S_30 = 50'b00000000000000000001000000000000000000000000000000,
    S_31 = 50'b00000000000000000010000000000000000000000000000000,
    S_32 = 50'b00000000000000000100000000000000000000000000000000,
    S_1 = 50'b00000000000000000000000000000000000000000000000010,
    S_45 = 50'b00001000000000000000000000000000000000000000000000,
    S_4 = 50'b00000000000000000000000000000000000000000000010000,
    S_5 = 50'b00000000000000000000000000000000000000000000100000,
    S_6 = 50'b00000000000000000000000000000000000000000001000000,
    S_7 = 50'b00000000000000000000000000000000000000000010000000,
    S_9 = 50'b00000000000000000000000000000000000000001000000000,
    S_3 = 50'b00000000000000000000000000000000000000000000001000,
    S_46 = 50'b00010000000000000000000000000000000000000000000000,
    S_14 = 50'b00000000000000000000000000000000000100000000000000,
    S_15 = 50'b00000000000000000000000000000000001000000000000000,
    S_16 = 50'b00000000000000000000000000000000010000000000000000,
    S_10 = 50'b00000000000000000000000000000000000000010000000000,
    S_44 = 50'b00000100000000000000000000000000000000000000000000,
    S_11 = 50'b00000000000000000000000000000000000000100000000000,
    S_12 = 50'b00000000000000000000000000000000000001000000000000,
    S_13 = 50'b00000000000000000000000000000000000010000000000000,
    S_8 = 50'b00000000000000000000000000000000000000000100000000,
    S_17 = 50'b00000000000000000000000000000000100000000000000000,
    S_18 = 50'b00000000000000000000000000000001000000000000000000,
    S_19 = 50'b00000000000000000000000000000010000000000000000000;
  reg [49:0] _present_state=S_0, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  reg selector_IN_UNBOUNDED_float64_add_428529_428746;
  reg selector_IN_UNBOUNDED_float64_add_428529_428926;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1;
  reg selector_MUX_322_reg_0_0_0_0;
  reg selector_MUX_323_reg_1_0_0_0;
  reg selector_MUX_324_reg_10_0_0_0;
  reg selector_MUX_326_reg_101_0_0_0;
  reg selector_MUX_336_reg_2_0_0_0;
  reg selector_MUX_358_reg_4_0_0_0;
  reg selector_MUX_358_reg_4_0_0_1;
  reg selector_MUX_358_reg_4_0_1_0;
  reg selector_MUX_369_reg_5_0_0_0;
  reg selector_MUX_369_reg_5_0_0_1;
  reg selector_MUX_372_reg_52_0_0_0;
  reg selector_MUX_373_reg_53_0_0_0;
  reg selector_MUX_380_reg_6_0_0_0;
  reg selector_MUX_384_reg_63_0_0_0;
  reg selector_MUX_385_reg_64_0_0_0;
  reg selector_MUX_385_reg_64_0_0_1;
  reg selector_MUX_385_reg_64_0_1_0;
  reg selector_MUX_413_reg_9_0_0_0;
  reg selector_MUX_416_reg_92_0_0_0;
  reg selector_MUX_416_reg_92_0_0_1;
  reg selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0;
  reg selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_0_0;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_0_1;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_0_2;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_0_3;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_0_4;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_1_0;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_1_1;
  reg selector_MUX_68_gimple_return_FU_105_i0_0_2_0;
  reg selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0;
  reg selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1;
  reg selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0;
  reg selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0;
  reg selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1;
  reg selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0;
  reg selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0;
  reg selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1;
  reg selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0;
  reg selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0;
  reg selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1;
  reg selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_100;
  reg wrenable_reg_101;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_15;
  reg wrenable_reg_16;
  reg wrenable_reg_17;
  reg wrenable_reg_18;
  reg wrenable_reg_19;
  reg wrenable_reg_2;
  reg wrenable_reg_20;
  reg wrenable_reg_21;
  reg wrenable_reg_22;
  reg wrenable_reg_23;
  reg wrenable_reg_24;
  reg wrenable_reg_25;
  reg wrenable_reg_26;
  reg wrenable_reg_27;
  reg wrenable_reg_28;
  reg wrenable_reg_29;
  reg wrenable_reg_3;
  reg wrenable_reg_30;
  reg wrenable_reg_31;
  reg wrenable_reg_32;
  reg wrenable_reg_33;
  reg wrenable_reg_34;
  reg wrenable_reg_35;
  reg wrenable_reg_36;
  reg wrenable_reg_37;
  reg wrenable_reg_38;
  reg wrenable_reg_39;
  reg wrenable_reg_4;
  reg wrenable_reg_40;
  reg wrenable_reg_41;
  reg wrenable_reg_42;
  reg wrenable_reg_43;
  reg wrenable_reg_44;
  reg wrenable_reg_45;
  reg wrenable_reg_46;
  reg wrenable_reg_47;
  reg wrenable_reg_48;
  reg wrenable_reg_49;
  reg wrenable_reg_5;
  reg wrenable_reg_50;
  reg wrenable_reg_51;
  reg wrenable_reg_52;
  reg wrenable_reg_53;
  reg wrenable_reg_54;
  reg wrenable_reg_55;
  reg wrenable_reg_56;
  reg wrenable_reg_57;
  reg wrenable_reg_58;
  reg wrenable_reg_59;
  reg wrenable_reg_6;
  reg wrenable_reg_60;
  reg wrenable_reg_61;
  reg wrenable_reg_62;
  reg wrenable_reg_63;
  reg wrenable_reg_64;
  reg wrenable_reg_65;
  reg wrenable_reg_66;
  reg wrenable_reg_67;
  reg wrenable_reg_68;
  reg wrenable_reg_69;
  reg wrenable_reg_7;
  reg wrenable_reg_70;
  reg wrenable_reg_71;
  reg wrenable_reg_72;
  reg wrenable_reg_73;
  reg wrenable_reg_74;
  reg wrenable_reg_75;
  reg wrenable_reg_76;
  reg wrenable_reg_77;
  reg wrenable_reg_78;
  reg wrenable_reg_79;
  reg wrenable_reg_8;
  reg wrenable_reg_80;
  reg wrenable_reg_81;
  reg wrenable_reg_82;
  reg wrenable_reg_83;
  reg wrenable_reg_84;
  reg wrenable_reg_85;
  reg wrenable_reg_86;
  reg wrenable_reg_87;
  reg wrenable_reg_88;
  reg wrenable_reg_89;
  reg wrenable_reg_9;
  reg wrenable_reg_90;
  reg wrenable_reg_91;
  reg wrenable_reg_92;
  reg wrenable_reg_93;
  reg wrenable_reg_94;
  reg wrenable_reg_95;
  reg wrenable_reg_96;
  reg wrenable_reg_97;
  reg wrenable_reg_98;
  reg wrenable_reg_99;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_0;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE = 1'b0;
    selector_IN_UNBOUNDED_float64_add_428529_428746 = 1'b0;
    selector_IN_UNBOUNDED_float64_add_428529_428926 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1 = 1'b0;
    selector_MUX_322_reg_0_0_0_0 = 1'b0;
    selector_MUX_323_reg_1_0_0_0 = 1'b0;
    selector_MUX_324_reg_10_0_0_0 = 1'b0;
    selector_MUX_326_reg_101_0_0_0 = 1'b0;
    selector_MUX_336_reg_2_0_0_0 = 1'b0;
    selector_MUX_358_reg_4_0_0_0 = 1'b0;
    selector_MUX_358_reg_4_0_0_1 = 1'b0;
    selector_MUX_358_reg_4_0_1_0 = 1'b0;
    selector_MUX_369_reg_5_0_0_0 = 1'b0;
    selector_MUX_369_reg_5_0_0_1 = 1'b0;
    selector_MUX_372_reg_52_0_0_0 = 1'b0;
    selector_MUX_373_reg_53_0_0_0 = 1'b0;
    selector_MUX_380_reg_6_0_0_0 = 1'b0;
    selector_MUX_384_reg_63_0_0_0 = 1'b0;
    selector_MUX_385_reg_64_0_0_0 = 1'b0;
    selector_MUX_385_reg_64_0_0_1 = 1'b0;
    selector_MUX_385_reg_64_0_1_0 = 1'b0;
    selector_MUX_413_reg_9_0_0_0 = 1'b0;
    selector_MUX_416_reg_92_0_0_0 = 1'b0;
    selector_MUX_416_reg_92_0_0_1 = 1'b0;
    selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0 = 1'b0;
    selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_0_0 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_0_1 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_0_2 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_0_3 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_0_4 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_1_0 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b0;
    selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b0;
    selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0 = 1'b0;
    selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1 = 1'b0;
    selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0 = 1'b0;
    selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0 = 1'b0;
    selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1 = 1'b0;
    selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0 = 1'b0;
    selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0 = 1'b0;
    selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1 = 1'b0;
    selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0 = 1'b0;
    selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0 = 1'b0;
    selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1 = 1'b0;
    selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_100 = 1'b0;
    wrenable_reg_101 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_15 = 1'b0;
    wrenable_reg_16 = 1'b0;
    wrenable_reg_17 = 1'b0;
    wrenable_reg_18 = 1'b0;
    wrenable_reg_19 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_20 = 1'b0;
    wrenable_reg_21 = 1'b0;
    wrenable_reg_22 = 1'b0;
    wrenable_reg_23 = 1'b0;
    wrenable_reg_24 = 1'b0;
    wrenable_reg_25 = 1'b0;
    wrenable_reg_26 = 1'b0;
    wrenable_reg_27 = 1'b0;
    wrenable_reg_28 = 1'b0;
    wrenable_reg_29 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_30 = 1'b0;
    wrenable_reg_31 = 1'b0;
    wrenable_reg_32 = 1'b0;
    wrenable_reg_33 = 1'b0;
    wrenable_reg_34 = 1'b0;
    wrenable_reg_35 = 1'b0;
    wrenable_reg_36 = 1'b0;
    wrenable_reg_37 = 1'b0;
    wrenable_reg_38 = 1'b0;
    wrenable_reg_39 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_40 = 1'b0;
    wrenable_reg_41 = 1'b0;
    wrenable_reg_42 = 1'b0;
    wrenable_reg_43 = 1'b0;
    wrenable_reg_44 = 1'b0;
    wrenable_reg_45 = 1'b0;
    wrenable_reg_46 = 1'b0;
    wrenable_reg_47 = 1'b0;
    wrenable_reg_48 = 1'b0;
    wrenable_reg_49 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_50 = 1'b0;
    wrenable_reg_51 = 1'b0;
    wrenable_reg_52 = 1'b0;
    wrenable_reg_53 = 1'b0;
    wrenable_reg_54 = 1'b0;
    wrenable_reg_55 = 1'b0;
    wrenable_reg_56 = 1'b0;
    wrenable_reg_57 = 1'b0;
    wrenable_reg_58 = 1'b0;
    wrenable_reg_59 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_60 = 1'b0;
    wrenable_reg_61 = 1'b0;
    wrenable_reg_62 = 1'b0;
    wrenable_reg_63 = 1'b0;
    wrenable_reg_64 = 1'b0;
    wrenable_reg_65 = 1'b0;
    wrenable_reg_66 = 1'b0;
    wrenable_reg_67 = 1'b0;
    wrenable_reg_68 = 1'b0;
    wrenable_reg_69 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_70 = 1'b0;
    wrenable_reg_71 = 1'b0;
    wrenable_reg_72 = 1'b0;
    wrenable_reg_73 = 1'b0;
    wrenable_reg_74 = 1'b0;
    wrenable_reg_75 = 1'b0;
    wrenable_reg_76 = 1'b0;
    wrenable_reg_77 = 1'b0;
    wrenable_reg_78 = 1'b0;
    wrenable_reg_79 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_80 = 1'b0;
    wrenable_reg_81 = 1'b0;
    wrenable_reg_82 = 1'b0;
    wrenable_reg_83 = 1'b0;
    wrenable_reg_84 = 1'b0;
    wrenable_reg_85 = 1'b0;
    wrenable_reg_86 = 1'b0;
    wrenable_reg_87 = 1'b0;
    wrenable_reg_88 = 1'b0;
    wrenable_reg_89 = 1'b0;
    wrenable_reg_9 = 1'b0;
    wrenable_reg_90 = 1'b0;
    wrenable_reg_91 = 1'b0;
    wrenable_reg_92 = 1'b0;
    wrenable_reg_93 = 1'b0;
    wrenable_reg_94 = 1'b0;
    wrenable_reg_95 = 1'b0;
    wrenable_reg_96 = 1'b0;
    wrenable_reg_97 = 1'b0;
    wrenable_reg_98 = 1'b0;
    wrenable_reg_99 = 1'b0;
    case (_present_state)
      S_0 :
        if(start_port == 1'b1)
        begin
          selector_MUX_324_reg_10_0_0_0 = 1'b1;
          selector_MUX_358_reg_4_0_1_0 = 1'b1;
          selector_MUX_385_reg_64_0_1_0 = 1'b1;
          selector_MUX_413_reg_9_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_16 = 1'b1;
          wrenable_reg_17 = 1'b1;
          wrenable_reg_18 = 1'b1;
          wrenable_reg_19 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_20 = 1'b1;
          wrenable_reg_21 = 1'b1;
          wrenable_reg_22 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_24 = 1'b1;
          wrenable_reg_25 = 1'b1;
          wrenable_reg_26 = 1'b1;
          wrenable_reg_27 = 1'b1;
          wrenable_reg_28 = 1'b1;
          wrenable_reg_29 = 1'b1;
          wrenable_reg_3 = 1'b1;
          wrenable_reg_30 = 1'b1;
          wrenable_reg_31 = 1'b1;
          wrenable_reg_32 = 1'b1;
          wrenable_reg_33 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_63 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_65 = 1'b1;
          wrenable_reg_66 = 1'b1;
          wrenable_reg_67 = 1'b1;
          wrenable_reg_68 = 1'b1;
          wrenable_reg_69 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_70 = 1'b1;
          wrenable_reg_71 = 1'b1;
          wrenable_reg_72 = 1'b1;
          wrenable_reg_73 = 1'b1;
          wrenable_reg_74 = 1'b1;
          wrenable_reg_75 = 1'b1;
          wrenable_reg_76 = 1'b1;
          wrenable_reg_77 = 1'b1;
          wrenable_reg_78 = 1'b1;
          wrenable_reg_79 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_80 = 1'b1;
          wrenable_reg_81 = 1'b1;
          wrenable_reg_82 = 1'b1;
          wrenable_reg_83 = 1'b1;
          wrenable_reg_9 = 1'b1;
          if (OUT_CONDITION_float64_add_428529_428674 == 1'b1)
            begin
              _next_state = S_1;
              selector_MUX_324_reg_10_0_0_0 = 1'b0;
              selector_MUX_358_reg_4_0_1_0 = 1'b0;
              selector_MUX_413_reg_9_0_0_0 = 1'b0;
              wrenable_reg_0 = 1'b0;
              wrenable_reg_10 = 1'b0;
              wrenable_reg_11 = 1'b0;
              wrenable_reg_12 = 1'b0;
              wrenable_reg_13 = 1'b0;
              wrenable_reg_15 = 1'b0;
              wrenable_reg_17 = 1'b0;
              wrenable_reg_18 = 1'b0;
              wrenable_reg_19 = 1'b0;
              wrenable_reg_2 = 1'b0;
              wrenable_reg_20 = 1'b0;
              wrenable_reg_21 = 1'b0;
              wrenable_reg_23 = 1'b0;
              wrenable_reg_26 = 1'b0;
              wrenable_reg_27 = 1'b0;
              wrenable_reg_28 = 1'b0;
              wrenable_reg_29 = 1'b0;
              wrenable_reg_30 = 1'b0;
              wrenable_reg_31 = 1'b0;
              wrenable_reg_32 = 1'b0;
              wrenable_reg_33 = 1'b0;
              wrenable_reg_4 = 1'b0;
              wrenable_reg_5 = 1'b0;
              wrenable_reg_8 = 1'b0;
              wrenable_reg_9 = 1'b0;
            end
          else
            begin
              _next_state = S_2;
              selector_MUX_385_reg_64_0_1_0 = 1'b0;
              wrenable_reg_63 = 1'b0;
              wrenable_reg_64 = 1'b0;
              wrenable_reg_65 = 1'b0;
              wrenable_reg_66 = 1'b0;
              wrenable_reg_67 = 1'b0;
              wrenable_reg_68 = 1'b0;
              wrenable_reg_69 = 1'b0;
              wrenable_reg_70 = 1'b0;
              wrenable_reg_71 = 1'b0;
              wrenable_reg_72 = 1'b0;
              wrenable_reg_73 = 1'b0;
              wrenable_reg_74 = 1'b0;
              wrenable_reg_75 = 1'b0;
              wrenable_reg_76 = 1'b0;
              wrenable_reg_77 = 1'b0;
              wrenable_reg_78 = 1'b0;
              wrenable_reg_79 = 1'b0;
              wrenable_reg_80 = 1'b0;
              wrenable_reg_81 = 1'b0;
              wrenable_reg_82 = 1'b0;
              wrenable_reg_83 = 1'b0;
            end
        end
        else
        begin
          _next_state = S_0;
        end
      S_2 :
        begin
          selector_MUX_322_reg_0_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_35 = 1'b1;
          wrenable_reg_36 = 1'b1;
          wrenable_reg_37 = 1'b1;
          wrenable_reg_38 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_41 = 1'b1;
          wrenable_reg_42 = 1'b1;
          wrenable_reg_43 = 1'b1;
          wrenable_reg_44 = 1'b1;
          wrenable_reg_45 = 1'b1;
          wrenable_reg_46 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431537)
            4'b???1 :
              begin
                _next_state = S_20;
                selector_MUX_322_reg_0_0_0_0 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_35 = 1'b0;
                wrenable_reg_36 = 1'b0;
                wrenable_reg_37 = 1'b0;
                wrenable_reg_38 = 1'b0;
                wrenable_reg_4 = 1'b0;
              end
            4'b??10 :
              begin
                _next_state = S_39;
                selector_MUX_322_reg_0_0_0_0 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_35 = 1'b0;
                wrenable_reg_36 = 1'b0;
                wrenable_reg_37 = 1'b0;
                wrenable_reg_38 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
                wrenable_reg_43 = 1'b0;
                wrenable_reg_44 = 1'b0;
                wrenable_reg_45 = 1'b0;
                wrenable_reg_46 = 1'b0;
              end
            4'b1000 :
              begin
                _next_state = S_28;
                wrenable_reg_35 = 1'b0;
                wrenable_reg_36 = 1'b0;
                wrenable_reg_37 = 1'b0;
                wrenable_reg_38 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
                wrenable_reg_43 = 1'b0;
                wrenable_reg_44 = 1'b0;
                wrenable_reg_45 = 1'b0;
                wrenable_reg_46 = 1'b0;
              end
            4'b?100 :
              begin
                _next_state = S_48;
                done_port = 1'b1;
                selector_MUX_322_reg_0_0_0_0 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_35 = 1'b0;
                wrenable_reg_36 = 1'b0;
                wrenable_reg_37 = 1'b0;
                wrenable_reg_38 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
                wrenable_reg_43 = 1'b0;
                wrenable_reg_44 = 1'b0;
                wrenable_reg_45 = 1'b0;
                wrenable_reg_46 = 1'b0;
              end
            default:
              begin
                _next_state = S_42;
                selector_MUX_322_reg_0_0_0_0 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
                wrenable_reg_43 = 1'b0;
                wrenable_reg_44 = 1'b0;
                wrenable_reg_45 = 1'b0;
                wrenable_reg_46 = 1'b0;
              end
          endcase
        end
      S_48 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_0_2 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b1;
          _next_state = S_0;
        end
      S_39 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_34 = 1'b1;
          _next_state = S_40;
        end
      S_40 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b1;
          _next_state = S_41;
          done_port = 1'b1;
        end
      S_41 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_42 :
        begin
          selector_MUX_322_reg_0_0_0_0 = 1'b1;
          selector_MUX_358_reg_4_0_0_1 = 1'b1;
          selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_39 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_40 = 1'b1;
          if (OUT_CONDITION_float64_add_428529_429858 == 1'b1)
            begin
              _next_state = S_43;
              selector_MUX_322_reg_0_0_0_0 = 1'b0;
              selector_MUX_358_reg_4_0_0_1 = 1'b0;
              wrenable_reg_0 = 1'b0;
              wrenable_reg_4 = 1'b0;
            end
          else
            begin
              _next_state = S_28;
              wrenable_reg_39 = 1'b0;
              wrenable_reg_40 = 1'b0;
            end
        end
      S_43 :
        begin
          selector_MUX_322_reg_0_0_0_0 = 1'b1;
          selector_MUX_358_reg_4_0_0_0 = 1'b1;
          selector_MUX_358_reg_4_0_1_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_4 = 1'b1;
          _next_state = S_28;
        end
      S_20 :
        begin
          selector_MUX_369_reg_5_0_0_1 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_49 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_50 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_9 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431417)
            5'b10000 :
              begin
                _next_state = S_21;
                selector_MUX_369_reg_5_0_0_1 = 1'b0;
                wrenable_reg_10 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_5 = 1'b0;
                wrenable_reg_9 = 1'b0;
              end
            5'b?1000 :
              begin
                _next_state = S_22;
                selector_MUX_369_reg_5_0_0_1 = 1'b0;
                wrenable_reg_10 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_5 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_51 = 1'b0;
                wrenable_reg_9 = 1'b0;
              end
            5'b??100 :
              begin
                _next_state = S_25;
                selector_MUX_369_reg_5_0_0_1 = 1'b0;
                wrenable_reg_10 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_5 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_51 = 1'b0;
                wrenable_reg_9 = 1'b0;
              end
            5'b???10 :
              begin
                _next_state = S_28;
                selector_MUX_369_reg_5_0_0_1 = 1'b0;
                wrenable_reg_10 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_5 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_51 = 1'b0;
              end
            5'b????1 :
              begin
                _next_state = S_29;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_51 = 1'b0;
                wrenable_reg_9 = 1'b0;
              end
            default:
              begin
                _next_state = S_49;
                done_port = 1'b1;
                selector_MUX_369_reg_5_0_0_1 = 1'b0;
                wrenable_reg_10 = 1'b0;
                wrenable_reg_4 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_5 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_51 = 1'b0;
                wrenable_reg_9 = 1'b0;
              end
          endcase
        end
      S_49 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_0_3 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_28 :
        begin
          selector_MUX_373_reg_53_0_0_0 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          _next_state = S_33;
        end
      S_25 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_47 = 1'b1;
          _next_state = S_26;
        end
      S_26 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1 = 1'b1;
          _next_state = S_27;
          done_port = 1'b1;
        end
      S_27 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_22 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_48 = 1'b1;
          _next_state = S_23;
        end
      S_23 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3 = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1 = 1'b1;
          _next_state = S_24;
          done_port = 1'b1;
        end
      S_24 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_0_4 = 1'b1;
          _next_state = S_0;
        end
      S_21 :
        begin
          selector_MUX_336_reg_2_0_0_0 = 1'b1;
          selector_MUX_369_reg_5_0_0_0 = 1'b1;
          selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_5 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431469)
            2'b?1 :
              begin
                _next_state = S_30;
                selector_MUX_336_reg_2_0_0_0 = 1'b0;
                selector_MUX_369_reg_5_0_0_0 = 1'b0;
                wrenable_reg_2 = 1'b0;
                wrenable_reg_5 = 1'b0;
              end
            2'b10 :
              begin
                _next_state = S_47;
                done_port = 1'b1;
                selector_MUX_336_reg_2_0_0_0 = 1'b0;
                selector_MUX_369_reg_5_0_0_0 = 1'b0;
                wrenable_reg_2 = 1'b0;
                wrenable_reg_5 = 1'b0;
              end
            default:
              begin
                _next_state = S_29;
              end
          endcase
        end
      S_47 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b1;
          _next_state = S_0;
        end
      S_29 :
        begin
          selector_MUX_372_reg_52_0_0_0 = 1'b1;
          selector_MUX_380_reg_6_0_0_0 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_6 = 1'b1;
          _next_state = S_33;
        end
      S_33 :
        begin
          wrenable_reg_54 = 1'b1;
          wrenable_reg_55 = 1'b1;
          wrenable_reg_56 = 1'b1;
          _next_state = S_34;
        end
      S_34 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD = 1'b1;
          wrenable_reg_57 = 1'b1;
          wrenable_reg_58 = 1'b1;
          _next_state = S_35;
        end
      S_35 :
        begin
          selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1 = 1'b1;
          selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1 = 1'b1;
          wrenable_reg_59 = 1'b1;
          wrenable_reg_60 = 1'b1;
          _next_state = S_36;
        end
      S_36 :
        begin
          selector_IN_UNBOUNDED_float64_add_428529_428926 = 1'b1;
          selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0 = 1'b1;
          wrenable_reg_61 = OUT_UNBOUNDED_float64_add_428529_428926;
          if (OUT_UNBOUNDED_float64_add_428529_428926 == 1'b0)
            begin
              _next_state = S_37;
            end
          else
            begin
              _next_state = S_38;
              done_port = 1'b1;
            end
        end
      S_37 :
        begin
          selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0 = 1'b1;
          wrenable_reg_61 = OUT_UNBOUNDED_float64_add_428529_428926;
          if (OUT_UNBOUNDED_float64_add_428529_428926 == 1'b0)
            begin
              _next_state = S_37;
            end
          else
            begin
              _next_state = S_38;
              done_port = 1'b1;
            end
        end
      S_38 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_0 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b1;
          _next_state = S_0;
        end
      S_30 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_62 = 1'b1;
          _next_state = S_31;
        end
      S_31 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1 = 1'b1;
          _next_state = S_32;
          done_port = 1'b1;
        end
      S_32 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_1 :
        begin
          selector_MUX_385_reg_64_0_0_1 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_85 = 1'b1;
          wrenable_reg_86 = 1'b1;
          wrenable_reg_87 = 1'b1;
          wrenable_reg_88 = 1'b1;
          wrenable_reg_90 = 1'b1;
          wrenable_reg_91 = 1'b1;
          wrenable_reg_92 = 1'b1;
          wrenable_reg_93 = 1'b1;
          wrenable_reg_94 = 1'b1;
          wrenable_reg_95 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431696)
            4'b???1 :
              begin
                _next_state = S_3;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_85 = 1'b0;
                wrenable_reg_86 = 1'b0;
                wrenable_reg_87 = 1'b0;
                wrenable_reg_88 = 1'b0;
              end
            4'b1000 :
              begin
                _next_state = S_8;
                wrenable_reg_85 = 1'b0;
                wrenable_reg_86 = 1'b0;
                wrenable_reg_87 = 1'b0;
                wrenable_reg_88 = 1'b0;
                wrenable_reg_90 = 1'b0;
                wrenable_reg_91 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_93 = 1'b0;
                wrenable_reg_94 = 1'b0;
                wrenable_reg_95 = 1'b0;
              end
            4'b??10 :
              begin
                _next_state = S_4;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_85 = 1'b0;
                wrenable_reg_86 = 1'b0;
                wrenable_reg_87 = 1'b0;
                wrenable_reg_88 = 1'b0;
                wrenable_reg_90 = 1'b0;
                wrenable_reg_91 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_93 = 1'b0;
                wrenable_reg_94 = 1'b0;
                wrenable_reg_95 = 1'b0;
              end
            4'b?100 :
              begin
                _next_state = S_45;
                done_port = 1'b1;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_85 = 1'b0;
                wrenable_reg_86 = 1'b0;
                wrenable_reg_87 = 1'b0;
                wrenable_reg_88 = 1'b0;
                wrenable_reg_90 = 1'b0;
                wrenable_reg_91 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_93 = 1'b0;
                wrenable_reg_94 = 1'b0;
                wrenable_reg_95 = 1'b0;
              end
            default:
              begin
                _next_state = S_7;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_64 = 1'b0;
                wrenable_reg_90 = 1'b0;
                wrenable_reg_91 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_93 = 1'b0;
                wrenable_reg_94 = 1'b0;
                wrenable_reg_95 = 1'b0;
              end
          endcase
        end
      S_45 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_0_1 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_1_0 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b1;
          _next_state = S_0;
        end
      S_4 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_84 = 1'b1;
          _next_state = S_5;
        end
      S_5 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b1;
          _next_state = S_6;
          done_port = 1'b1;
        end
      S_6 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_7 :
        begin
          selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0 = 1'b1;
          selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0 = 1'b1;
          selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0 = 1'b1;
          wrenable_reg_39 = 1'b1;
          wrenable_reg_64 = 1'b1;
          wrenable_reg_89 = 1'b1;
          if (OUT_CONDITION_float64_add_428529_429767 == 1'b1)
            begin
              _next_state = S_9;
              wrenable_reg_64 = 1'b0;
            end
          else
            begin
              _next_state = S_8;
              wrenable_reg_39 = 1'b0;
              wrenable_reg_89 = 1'b0;
            end
        end
      S_9 :
        begin
          selector_MUX_385_reg_64_0_0_0 = 1'b1;
          selector_MUX_385_reg_64_0_1_0 = 1'b1;
          selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0 = 1'b1;
          selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0 = 1'b1;
          selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0 = 1'b1;
          wrenable_reg_64 = 1'b1;
          _next_state = S_8;
        end
      S_3 :
        begin
          selector_MUX_416_reg_92_0_0_1 = 1'b1;
          selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0 = 1'b1;
          selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0 = 1'b1;
          selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0 = 1'b1;
          wrenable_reg_101 = 1'b1;
          wrenable_reg_92 = 1'b1;
          wrenable_reg_97 = 1'b1;
          wrenable_reg_98 = 1'b1;
          wrenable_reg_99 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431576)
            3'b??1 :
              begin
                _next_state = S_10;
                selector_MUX_416_reg_92_0_0_1 = 1'b0;
                wrenable_reg_101 = 1'b0;
                wrenable_reg_92 = 1'b0;
              end
            3'b?10 :
              begin
                _next_state = S_14;
                selector_MUX_416_reg_92_0_0_1 = 1'b0;
                wrenable_reg_101 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_97 = 1'b0;
                wrenable_reg_98 = 1'b0;
                wrenable_reg_99 = 1'b0;
              end
            3'b100 :
              begin
                _next_state = S_46;
                done_port = 1'b1;
                selector_MUX_416_reg_92_0_0_1 = 1'b0;
                wrenable_reg_101 = 1'b0;
                wrenable_reg_92 = 1'b0;
                wrenable_reg_97 = 1'b0;
                wrenable_reg_98 = 1'b0;
                wrenable_reg_99 = 1'b0;
              end
            default:
              begin
                _next_state = S_17;
                wrenable_reg_97 = 1'b0;
                wrenable_reg_98 = 1'b0;
                wrenable_reg_99 = 1'b0;
              end
          endcase
        end
      S_46 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_0_0 = 1'b1;
          _next_state = S_0;
        end
      S_14 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_96 = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          _next_state = S_16;
          done_port = 1'b1;
        end
      S_16 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_10 :
        begin
          selector_MUX_323_reg_1_0_0_0 = 1'b1;
          selector_MUX_384_reg_63_0_0_0 = 1'b1;
          selector_MUX_385_reg_64_0_0_1 = 1'b1;
          selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0 = 1'b1;
          selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0 = 1'b1;
          selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_63 = 1'b1;
          wrenable_reg_64 = 1'b1;
          casez (OUT_MULTIIF_float64_add_428529_431628)
            2'b?1 :
              begin
                _next_state = S_11;
                selector_MUX_323_reg_1_0_0_0 = 1'b0;
                selector_MUX_384_reg_63_0_0_0 = 1'b0;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_1 = 1'b0;
                wrenable_reg_63 = 1'b0;
                wrenable_reg_64 = 1'b0;
              end
            2'b10 :
              begin
                _next_state = S_44;
                done_port = 1'b1;
                selector_MUX_323_reg_1_0_0_0 = 1'b0;
                selector_MUX_384_reg_63_0_0_0 = 1'b0;
                selector_MUX_385_reg_64_0_0_1 = 1'b0;
                wrenable_reg_1 = 1'b0;
                wrenable_reg_63 = 1'b0;
                wrenable_reg_64 = 1'b0;
              end
            default:
              begin
                _next_state = S_8;
              end
          endcase
        end
      S_44 :
        begin
          _next_state = S_0;
        end
      S_11 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_100 = 1'b1;
          _next_state = S_12;
        end
      S_12 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 = 1'b1;
          _next_state = S_13;
          done_port = 1'b1;
        end
      S_13 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_8 :
        begin
          selector_MUX_326_reg_101_0_0_0 = 1'b1;
          selector_MUX_416_reg_92_0_0_0 = 1'b1;
          wrenable_reg_101 = 1'b1;
          wrenable_reg_92 = 1'b1;
          _next_state = S_17;
        end
      S_17 :
        begin
          selector_IN_UNBOUNDED_float64_add_428529_428746 = 1'b1;
          selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0 = 1'b1;
          wrenable_reg_61 = OUT_UNBOUNDED_float64_add_428529_428746;
          if (OUT_UNBOUNDED_float64_add_428529_428746 == 1'b0)
            begin
              _next_state = S_18;
            end
          else
            begin
              _next_state = S_19;
              done_port = 1'b1;
            end
        end
      S_18 :
        begin
          selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0 = 1'b1;
          wrenable_reg_61 = OUT_UNBOUNDED_float64_add_428529_428746;
          if (OUT_UNBOUNDED_float64_add_428529_428746 == 1'b0)
            begin
              _next_state = S_18;
            end
          else
            begin
              _next_state = S_19;
              done_port = 1'b1;
            end
        end
      S_19 :
        begin
          selector_MUX_68_gimple_return_FU_105_i0_0_1_0 = 1'b1;
          selector_MUX_68_gimple_return_FU_105_i0_0_2_0 = 1'b1;
          _next_state = S_0;
        end
      default :
        begin
          _next_state = S_0;
        end
    endcase
  end
endmodule

// Top component for float64_add
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module _float64_add(clock,
  reset,
  start_port,
  done_port,
  a,
  b,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [63:0] a;
  input [63:0] b;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire OUT_CONDITION_float64_add_428529_428674;
  wire OUT_CONDITION_float64_add_428529_429767;
  wire OUT_CONDITION_float64_add_428529_429858;
  wire [4:0] OUT_MULTIIF_float64_add_428529_431417;
  wire [1:0] OUT_MULTIIF_float64_add_428529_431469;
  wire [3:0] OUT_MULTIIF_float64_add_428529_431537;
  wire [2:0] OUT_MULTIIF_float64_add_428529_431576;
  wire [1:0] OUT_MULTIIF_float64_add_428529_431628;
  wire [3:0] OUT_MULTIIF_float64_add_428529_431696;
  wire OUT_UNBOUNDED_float64_add_428529_428746;
  wire OUT_UNBOUNDED_float64_add_428529_428926;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE;
  wire selector_IN_UNBOUNDED_float64_add_428529_428746;
  wire selector_IN_UNBOUNDED_float64_add_428529_428926;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1;
  wire selector_MUX_322_reg_0_0_0_0;
  wire selector_MUX_323_reg_1_0_0_0;
  wire selector_MUX_324_reg_10_0_0_0;
  wire selector_MUX_326_reg_101_0_0_0;
  wire selector_MUX_336_reg_2_0_0_0;
  wire selector_MUX_358_reg_4_0_0_0;
  wire selector_MUX_358_reg_4_0_0_1;
  wire selector_MUX_358_reg_4_0_1_0;
  wire selector_MUX_369_reg_5_0_0_0;
  wire selector_MUX_369_reg_5_0_0_1;
  wire selector_MUX_372_reg_52_0_0_0;
  wire selector_MUX_373_reg_53_0_0_0;
  wire selector_MUX_380_reg_6_0_0_0;
  wire selector_MUX_384_reg_63_0_0_0;
  wire selector_MUX_385_reg_64_0_0_0;
  wire selector_MUX_385_reg_64_0_0_1;
  wire selector_MUX_385_reg_64_0_1_0;
  wire selector_MUX_413_reg_9_0_0_0;
  wire selector_MUX_416_reg_92_0_0_0;
  wire selector_MUX_416_reg_92_0_0_1;
  wire selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0;
  wire selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_0_0;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_0_1;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_0_2;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_0_3;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_0_4;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_1_0;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_1_1;
  wire selector_MUX_68_gimple_return_FU_105_i0_0_2_0;
  wire selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0;
  wire selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1;
  wire selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0;
  wire selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0;
  wire selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1;
  wire selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0;
  wire selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0;
  wire selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1;
  wire selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0;
  wire selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0;
  wire selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1;
  wire selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_100;
  wire wrenable_reg_101;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_15;
  wire wrenable_reg_16;
  wire wrenable_reg_17;
  wire wrenable_reg_18;
  wire wrenable_reg_19;
  wire wrenable_reg_2;
  wire wrenable_reg_20;
  wire wrenable_reg_21;
  wire wrenable_reg_22;
  wire wrenable_reg_23;
  wire wrenable_reg_24;
  wire wrenable_reg_25;
  wire wrenable_reg_26;
  wire wrenable_reg_27;
  wire wrenable_reg_28;
  wire wrenable_reg_29;
  wire wrenable_reg_3;
  wire wrenable_reg_30;
  wire wrenable_reg_31;
  wire wrenable_reg_32;
  wire wrenable_reg_33;
  wire wrenable_reg_34;
  wire wrenable_reg_35;
  wire wrenable_reg_36;
  wire wrenable_reg_37;
  wire wrenable_reg_38;
  wire wrenable_reg_39;
  wire wrenable_reg_4;
  wire wrenable_reg_40;
  wire wrenable_reg_41;
  wire wrenable_reg_42;
  wire wrenable_reg_43;
  wire wrenable_reg_44;
  wire wrenable_reg_45;
  wire wrenable_reg_46;
  wire wrenable_reg_47;
  wire wrenable_reg_48;
  wire wrenable_reg_49;
  wire wrenable_reg_5;
  wire wrenable_reg_50;
  wire wrenable_reg_51;
  wire wrenable_reg_52;
  wire wrenable_reg_53;
  wire wrenable_reg_54;
  wire wrenable_reg_55;
  wire wrenable_reg_56;
  wire wrenable_reg_57;
  wire wrenable_reg_58;
  wire wrenable_reg_59;
  wire wrenable_reg_6;
  wire wrenable_reg_60;
  wire wrenable_reg_61;
  wire wrenable_reg_62;
  wire wrenable_reg_63;
  wire wrenable_reg_64;
  wire wrenable_reg_65;
  wire wrenable_reg_66;
  wire wrenable_reg_67;
  wire wrenable_reg_68;
  wire wrenable_reg_69;
  wire wrenable_reg_7;
  wire wrenable_reg_70;
  wire wrenable_reg_71;
  wire wrenable_reg_72;
  wire wrenable_reg_73;
  wire wrenable_reg_74;
  wire wrenable_reg_75;
  wire wrenable_reg_76;
  wire wrenable_reg_77;
  wire wrenable_reg_78;
  wire wrenable_reg_79;
  wire wrenable_reg_8;
  wire wrenable_reg_80;
  wire wrenable_reg_81;
  wire wrenable_reg_82;
  wire wrenable_reg_83;
  wire wrenable_reg_84;
  wire wrenable_reg_85;
  wire wrenable_reg_86;
  wire wrenable_reg_87;
  wire wrenable_reg_88;
  wire wrenable_reg_89;
  wire wrenable_reg_9;
  wire wrenable_reg_90;
  wire wrenable_reg_91;
  wire wrenable_reg_92;
  wire wrenable_reg_93;
  wire wrenable_reg_94;
  wire wrenable_reg_95;
  wire wrenable_reg_96;
  wire wrenable_reg_97;
  wire wrenable_reg_98;
  wire wrenable_reg_99;
  
  controller_float64_add Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE),
    .selector_IN_UNBOUNDED_float64_add_428529_428746(selector_IN_UNBOUNDED_float64_add_428529_428746),
    .selector_IN_UNBOUNDED_float64_add_428529_428926(selector_IN_UNBOUNDED_float64_add_428529_428926),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1),
    .selector_MUX_322_reg_0_0_0_0(selector_MUX_322_reg_0_0_0_0),
    .selector_MUX_323_reg_1_0_0_0(selector_MUX_323_reg_1_0_0_0),
    .selector_MUX_324_reg_10_0_0_0(selector_MUX_324_reg_10_0_0_0),
    .selector_MUX_326_reg_101_0_0_0(selector_MUX_326_reg_101_0_0_0),
    .selector_MUX_336_reg_2_0_0_0(selector_MUX_336_reg_2_0_0_0),
    .selector_MUX_358_reg_4_0_0_0(selector_MUX_358_reg_4_0_0_0),
    .selector_MUX_358_reg_4_0_0_1(selector_MUX_358_reg_4_0_0_1),
    .selector_MUX_358_reg_4_0_1_0(selector_MUX_358_reg_4_0_1_0),
    .selector_MUX_369_reg_5_0_0_0(selector_MUX_369_reg_5_0_0_0),
    .selector_MUX_369_reg_5_0_0_1(selector_MUX_369_reg_5_0_0_1),
    .selector_MUX_372_reg_52_0_0_0(selector_MUX_372_reg_52_0_0_0),
    .selector_MUX_373_reg_53_0_0_0(selector_MUX_373_reg_53_0_0_0),
    .selector_MUX_380_reg_6_0_0_0(selector_MUX_380_reg_6_0_0_0),
    .selector_MUX_384_reg_63_0_0_0(selector_MUX_384_reg_63_0_0_0),
    .selector_MUX_385_reg_64_0_0_0(selector_MUX_385_reg_64_0_0_0),
    .selector_MUX_385_reg_64_0_0_1(selector_MUX_385_reg_64_0_0_1),
    .selector_MUX_385_reg_64_0_1_0(selector_MUX_385_reg_64_0_1_0),
    .selector_MUX_413_reg_9_0_0_0(selector_MUX_413_reg_9_0_0_0),
    .selector_MUX_416_reg_92_0_0_0(selector_MUX_416_reg_92_0_0_0),
    .selector_MUX_416_reg_92_0_0_1(selector_MUX_416_reg_92_0_0_1),
    .selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0(selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0),
    .selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0(selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_0(selector_MUX_68_gimple_return_FU_105_i0_0_0_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_1(selector_MUX_68_gimple_return_FU_105_i0_0_0_1),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_2(selector_MUX_68_gimple_return_FU_105_i0_0_0_2),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_3(selector_MUX_68_gimple_return_FU_105_i0_0_0_3),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_4(selector_MUX_68_gimple_return_FU_105_i0_0_0_4),
    .selector_MUX_68_gimple_return_FU_105_i0_0_1_0(selector_MUX_68_gimple_return_FU_105_i0_0_1_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_1_1(selector_MUX_68_gimple_return_FU_105_i0_0_1_1),
    .selector_MUX_68_gimple_return_FU_105_i0_0_2_0(selector_MUX_68_gimple_return_FU_105_i0_0_2_0),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_100(wrenable_reg_100),
    .wrenable_reg_101(wrenable_reg_101),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_31(wrenable_reg_31),
    .wrenable_reg_32(wrenable_reg_32),
    .wrenable_reg_33(wrenable_reg_33),
    .wrenable_reg_34(wrenable_reg_34),
    .wrenable_reg_35(wrenable_reg_35),
    .wrenable_reg_36(wrenable_reg_36),
    .wrenable_reg_37(wrenable_reg_37),
    .wrenable_reg_38(wrenable_reg_38),
    .wrenable_reg_39(wrenable_reg_39),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_40(wrenable_reg_40),
    .wrenable_reg_41(wrenable_reg_41),
    .wrenable_reg_42(wrenable_reg_42),
    .wrenable_reg_43(wrenable_reg_43),
    .wrenable_reg_44(wrenable_reg_44),
    .wrenable_reg_45(wrenable_reg_45),
    .wrenable_reg_46(wrenable_reg_46),
    .wrenable_reg_47(wrenable_reg_47),
    .wrenable_reg_48(wrenable_reg_48),
    .wrenable_reg_49(wrenable_reg_49),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_50(wrenable_reg_50),
    .wrenable_reg_51(wrenable_reg_51),
    .wrenable_reg_52(wrenable_reg_52),
    .wrenable_reg_53(wrenable_reg_53),
    .wrenable_reg_54(wrenable_reg_54),
    .wrenable_reg_55(wrenable_reg_55),
    .wrenable_reg_56(wrenable_reg_56),
    .wrenable_reg_57(wrenable_reg_57),
    .wrenable_reg_58(wrenable_reg_58),
    .wrenable_reg_59(wrenable_reg_59),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_60(wrenable_reg_60),
    .wrenable_reg_61(wrenable_reg_61),
    .wrenable_reg_62(wrenable_reg_62),
    .wrenable_reg_63(wrenable_reg_63),
    .wrenable_reg_64(wrenable_reg_64),
    .wrenable_reg_65(wrenable_reg_65),
    .wrenable_reg_66(wrenable_reg_66),
    .wrenable_reg_67(wrenable_reg_67),
    .wrenable_reg_68(wrenable_reg_68),
    .wrenable_reg_69(wrenable_reg_69),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_70(wrenable_reg_70),
    .wrenable_reg_71(wrenable_reg_71),
    .wrenable_reg_72(wrenable_reg_72),
    .wrenable_reg_73(wrenable_reg_73),
    .wrenable_reg_74(wrenable_reg_74),
    .wrenable_reg_75(wrenable_reg_75),
    .wrenable_reg_76(wrenable_reg_76),
    .wrenable_reg_77(wrenable_reg_77),
    .wrenable_reg_78(wrenable_reg_78),
    .wrenable_reg_79(wrenable_reg_79),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_80(wrenable_reg_80),
    .wrenable_reg_81(wrenable_reg_81),
    .wrenable_reg_82(wrenable_reg_82),
    .wrenable_reg_83(wrenable_reg_83),
    .wrenable_reg_84(wrenable_reg_84),
    .wrenable_reg_85(wrenable_reg_85),
    .wrenable_reg_86(wrenable_reg_86),
    .wrenable_reg_87(wrenable_reg_87),
    .wrenable_reg_88(wrenable_reg_88),
    .wrenable_reg_89(wrenable_reg_89),
    .wrenable_reg_9(wrenable_reg_9),
    .wrenable_reg_90(wrenable_reg_90),
    .wrenable_reg_91(wrenable_reg_91),
    .wrenable_reg_92(wrenable_reg_92),
    .wrenable_reg_93(wrenable_reg_93),
    .wrenable_reg_94(wrenable_reg_94),
    .wrenable_reg_95(wrenable_reg_95),
    .wrenable_reg_96(wrenable_reg_96),
    .wrenable_reg_97(wrenable_reg_97),
    .wrenable_reg_98(wrenable_reg_98),
    .wrenable_reg_99(wrenable_reg_99),
    .OUT_CONDITION_float64_add_428529_428674(OUT_CONDITION_float64_add_428529_428674),
    .OUT_CONDITION_float64_add_428529_429767(OUT_CONDITION_float64_add_428529_429767),
    .OUT_CONDITION_float64_add_428529_429858(OUT_CONDITION_float64_add_428529_429858),
    .OUT_MULTIIF_float64_add_428529_431417(OUT_MULTIIF_float64_add_428529_431417),
    .OUT_MULTIIF_float64_add_428529_431469(OUT_MULTIIF_float64_add_428529_431469),
    .OUT_MULTIIF_float64_add_428529_431537(OUT_MULTIIF_float64_add_428529_431537),
    .OUT_MULTIIF_float64_add_428529_431576(OUT_MULTIIF_float64_add_428529_431576),
    .OUT_MULTIIF_float64_add_428529_431628(OUT_MULTIIF_float64_add_428529_431628),
    .OUT_MULTIIF_float64_add_428529_431696(OUT_MULTIIF_float64_add_428529_431696),
    .OUT_UNBOUNDED_float64_add_428529_428746(OUT_UNBOUNDED_float64_add_428529_428746),
    .OUT_UNBOUNDED_float64_add_428529_428926(OUT_UNBOUNDED_float64_add_428529_428926),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_float64_add #(.MEM_var_428736_428529(1024),
    .MEM_var_428960_428529(1024)) Datapath_i (.return_port(return_port),
    .OUT_CONDITION_float64_add_428529_428674(OUT_CONDITION_float64_add_428529_428674),
    .OUT_CONDITION_float64_add_428529_429767(OUT_CONDITION_float64_add_428529_429767),
    .OUT_CONDITION_float64_add_428529_429858(OUT_CONDITION_float64_add_428529_429858),
    .OUT_MULTIIF_float64_add_428529_431417(OUT_MULTIIF_float64_add_428529_431417),
    .OUT_MULTIIF_float64_add_428529_431469(OUT_MULTIIF_float64_add_428529_431469),
    .OUT_MULTIIF_float64_add_428529_431537(OUT_MULTIIF_float64_add_428529_431537),
    .OUT_MULTIIF_float64_add_428529_431576(OUT_MULTIIF_float64_add_428529_431576),
    .OUT_MULTIIF_float64_add_428529_431628(OUT_MULTIIF_float64_add_428529_431628),
    .OUT_MULTIIF_float64_add_428529_431696(OUT_MULTIIF_float64_add_428529_431696),
    .OUT_UNBOUNDED_float64_add_428529_428746(OUT_UNBOUNDED_float64_add_428529_428746),
    .OUT_UNBOUNDED_float64_add_428529_428926(OUT_UNBOUNDED_float64_add_428529_428926),
    .clock(clock),
    .reset(reset),
    .in_port_a(a),
    .in_port_b(b),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_1_i0_STORE),
    .selector_IN_UNBOUNDED_float64_add_428529_428746(selector_IN_UNBOUNDED_float64_add_428529_428746),
    .selector_IN_UNBOUNDED_float64_add_428529_428926(selector_IN_UNBOUNDED_float64_add_428529_428926),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_3),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_1),
    .selector_MUX_322_reg_0_0_0_0(selector_MUX_322_reg_0_0_0_0),
    .selector_MUX_323_reg_1_0_0_0(selector_MUX_323_reg_1_0_0_0),
    .selector_MUX_324_reg_10_0_0_0(selector_MUX_324_reg_10_0_0_0),
    .selector_MUX_326_reg_101_0_0_0(selector_MUX_326_reg_101_0_0_0),
    .selector_MUX_336_reg_2_0_0_0(selector_MUX_336_reg_2_0_0_0),
    .selector_MUX_358_reg_4_0_0_0(selector_MUX_358_reg_4_0_0_0),
    .selector_MUX_358_reg_4_0_0_1(selector_MUX_358_reg_4_0_0_1),
    .selector_MUX_358_reg_4_0_1_0(selector_MUX_358_reg_4_0_1_0),
    .selector_MUX_369_reg_5_0_0_0(selector_MUX_369_reg_5_0_0_0),
    .selector_MUX_369_reg_5_0_0_1(selector_MUX_369_reg_5_0_0_1),
    .selector_MUX_372_reg_52_0_0_0(selector_MUX_372_reg_52_0_0_0),
    .selector_MUX_373_reg_53_0_0_0(selector_MUX_373_reg_53_0_0_0),
    .selector_MUX_380_reg_6_0_0_0(selector_MUX_380_reg_6_0_0_0),
    .selector_MUX_384_reg_63_0_0_0(selector_MUX_384_reg_63_0_0_0),
    .selector_MUX_385_reg_64_0_0_0(selector_MUX_385_reg_64_0_0_0),
    .selector_MUX_385_reg_64_0_0_1(selector_MUX_385_reg_64_0_0_1),
    .selector_MUX_385_reg_64_0_1_0(selector_MUX_385_reg_64_0_1_0),
    .selector_MUX_413_reg_9_0_0_0(selector_MUX_413_reg_9_0_0_0),
    .selector_MUX_416_reg_92_0_0_0(selector_MUX_416_reg_92_0_0_0),
    .selector_MUX_416_reg_92_0_0_1(selector_MUX_416_reg_92_0_0_1),
    .selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0(selector_MUX_425_roundAndPackFloat64_231_i0_1_0_0),
    .selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0(selector_MUX_426_roundAndPackFloat64_231_i0_2_0_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_0(selector_MUX_68_gimple_return_FU_105_i0_0_0_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_1(selector_MUX_68_gimple_return_FU_105_i0_0_0_1),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_2(selector_MUX_68_gimple_return_FU_105_i0_0_0_2),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_3(selector_MUX_68_gimple_return_FU_105_i0_0_0_3),
    .selector_MUX_68_gimple_return_FU_105_i0_0_0_4(selector_MUX_68_gimple_return_FU_105_i0_0_0_4),
    .selector_MUX_68_gimple_return_FU_105_i0_0_1_0(selector_MUX_68_gimple_return_FU_105_i0_0_1_0),
    .selector_MUX_68_gimple_return_FU_105_i0_0_1_1(selector_MUX_68_gimple_return_FU_105_i0_0_1_1),
    .selector_MUX_68_gimple_return_FU_105_i0_0_2_0(selector_MUX_68_gimple_return_FU_105_i0_0_2_0),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_0),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_0_1),
    .selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0(selector_MUX_749_ui_lshift_expr_FU_64_64_64_200_i0_0_1_0),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_0),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_0_1),
    .selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0(selector_MUX_750_ui_lshift_expr_FU_64_64_64_200_i0_1_1_0),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_0),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_0_1),
    .selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0(selector_MUX_891_ui_rshift_expr_FU_64_64_64_229_i0_0_1_0),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_0),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_0_1),
    .selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0(selector_MUX_892_ui_rshift_expr_FU_64_64_64_229_i0_1_1_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_100(wrenable_reg_100),
    .wrenable_reg_101(wrenable_reg_101),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_15(wrenable_reg_15),
    .wrenable_reg_16(wrenable_reg_16),
    .wrenable_reg_17(wrenable_reg_17),
    .wrenable_reg_18(wrenable_reg_18),
    .wrenable_reg_19(wrenable_reg_19),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_20(wrenable_reg_20),
    .wrenable_reg_21(wrenable_reg_21),
    .wrenable_reg_22(wrenable_reg_22),
    .wrenable_reg_23(wrenable_reg_23),
    .wrenable_reg_24(wrenable_reg_24),
    .wrenable_reg_25(wrenable_reg_25),
    .wrenable_reg_26(wrenable_reg_26),
    .wrenable_reg_27(wrenable_reg_27),
    .wrenable_reg_28(wrenable_reg_28),
    .wrenable_reg_29(wrenable_reg_29),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_30(wrenable_reg_30),
    .wrenable_reg_31(wrenable_reg_31),
    .wrenable_reg_32(wrenable_reg_32),
    .wrenable_reg_33(wrenable_reg_33),
    .wrenable_reg_34(wrenable_reg_34),
    .wrenable_reg_35(wrenable_reg_35),
    .wrenable_reg_36(wrenable_reg_36),
    .wrenable_reg_37(wrenable_reg_37),
    .wrenable_reg_38(wrenable_reg_38),
    .wrenable_reg_39(wrenable_reg_39),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_40(wrenable_reg_40),
    .wrenable_reg_41(wrenable_reg_41),
    .wrenable_reg_42(wrenable_reg_42),
    .wrenable_reg_43(wrenable_reg_43),
    .wrenable_reg_44(wrenable_reg_44),
    .wrenable_reg_45(wrenable_reg_45),
    .wrenable_reg_46(wrenable_reg_46),
    .wrenable_reg_47(wrenable_reg_47),
    .wrenable_reg_48(wrenable_reg_48),
    .wrenable_reg_49(wrenable_reg_49),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_50(wrenable_reg_50),
    .wrenable_reg_51(wrenable_reg_51),
    .wrenable_reg_52(wrenable_reg_52),
    .wrenable_reg_53(wrenable_reg_53),
    .wrenable_reg_54(wrenable_reg_54),
    .wrenable_reg_55(wrenable_reg_55),
    .wrenable_reg_56(wrenable_reg_56),
    .wrenable_reg_57(wrenable_reg_57),
    .wrenable_reg_58(wrenable_reg_58),
    .wrenable_reg_59(wrenable_reg_59),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_60(wrenable_reg_60),
    .wrenable_reg_61(wrenable_reg_61),
    .wrenable_reg_62(wrenable_reg_62),
    .wrenable_reg_63(wrenable_reg_63),
    .wrenable_reg_64(wrenable_reg_64),
    .wrenable_reg_65(wrenable_reg_65),
    .wrenable_reg_66(wrenable_reg_66),
    .wrenable_reg_67(wrenable_reg_67),
    .wrenable_reg_68(wrenable_reg_68),
    .wrenable_reg_69(wrenable_reg_69),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_70(wrenable_reg_70),
    .wrenable_reg_71(wrenable_reg_71),
    .wrenable_reg_72(wrenable_reg_72),
    .wrenable_reg_73(wrenable_reg_73),
    .wrenable_reg_74(wrenable_reg_74),
    .wrenable_reg_75(wrenable_reg_75),
    .wrenable_reg_76(wrenable_reg_76),
    .wrenable_reg_77(wrenable_reg_77),
    .wrenable_reg_78(wrenable_reg_78),
    .wrenable_reg_79(wrenable_reg_79),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_80(wrenable_reg_80),
    .wrenable_reg_81(wrenable_reg_81),
    .wrenable_reg_82(wrenable_reg_82),
    .wrenable_reg_83(wrenable_reg_83),
    .wrenable_reg_84(wrenable_reg_84),
    .wrenable_reg_85(wrenable_reg_85),
    .wrenable_reg_86(wrenable_reg_86),
    .wrenable_reg_87(wrenable_reg_87),
    .wrenable_reg_88(wrenable_reg_88),
    .wrenable_reg_89(wrenable_reg_89),
    .wrenable_reg_9(wrenable_reg_9),
    .wrenable_reg_90(wrenable_reg_90),
    .wrenable_reg_91(wrenable_reg_91),
    .wrenable_reg_92(wrenable_reg_92),
    .wrenable_reg_93(wrenable_reg_93),
    .wrenable_reg_94(wrenable_reg_94),
    .wrenable_reg_95(wrenable_reg_95),
    .wrenable_reg_96(wrenable_reg_96),
    .wrenable_reg_97(wrenable_reg_97),
    .wrenable_reg_98(wrenable_reg_98),
    .wrenable_reg_99(wrenable_reg_99));
  flipflop_AR #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) done_delayed_REG (.out1(done_delayed_REG_signal_out),
    .clock(clock),
    .reset(reset),
    .in1(done_delayed_REG_signal_in));
  // io-signal post fix
  assign done_port = done_delayed_REG_signal_out;

endmodule

// This component is part of the BAMBU/PANDA IP LIBRARY
// Copyright (C) 2004-2024 Politecnico di Milano
// Author(s): Fabrizio Ferrandi <fabrizio.ferrandi@polimi.it>
// License: PANDA_LGPLv3
`timescale 1ns / 1ps
module ui_view_convert_expr_FU(in1,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_out1=1;
  // IN
  input [BITSIZE_in1-1:0] in1;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  assign out1 = in1;
endmodule

// Minimal interface for function: float64_add
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module float64_add(clock,
  reset,
  start_port,
  a,
  b,
  done_port,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [63:0] a;
  input [63:0] b;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire [63:0] out_return_port_ui_view_convert_expr_FU;
  
  _float64_add _float64_add_i0 (.done_port(done_port),
    .return_port(out_return_port_ui_view_convert_expr_FU),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .a(a),
    .b(b));
  ui_view_convert_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


