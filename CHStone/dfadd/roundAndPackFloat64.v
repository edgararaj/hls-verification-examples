// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-17T12:29:15
// Bambu executed with: /tmp/.mount_bambu-vagFgL/usr/bin/bambu --top-fname=roundAndPackFloat64 --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/CHStone/dfadd/softfloat.c 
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
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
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
  OUT_CONDITION_roundAndPackFloat64_428528_428555,
  OUT_CONDITION_roundAndPackFloat64_428528_428584,
  OUT_MULTIIF_roundAndPackFloat64_428528_429094);
  parameter MEM_var_428599_428528=1024;
  // IN
  input clock;
  input reset;
  input [31:0] in_port_zSign;
  input [31:0] in_port_zExp;
  input [63:0] in_port_zSig;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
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
  output OUT_CONDITION_roundAndPackFloat64_428528_428555;
  output OUT_CONDITION_roundAndPackFloat64_428528_428584;
  output [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_429094;
  // Component and signal declarations
  wire null_out_signal_array_428599_0_Sout_DataRdy_0;
  wire null_out_signal_array_428599_0_Sout_DataRdy_1;
  wire null_out_signal_array_428599_0_Sout_DataRdy_2;
  wire null_out_signal_array_428599_0_Sout_DataRdy_3;
  wire [31:0] null_out_signal_array_428599_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428599_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428599_0_Sout_Rdata_ram_2;
  wire [31:0] null_out_signal_array_428599_0_Sout_Rdata_ram_3;
  wire [31:0] null_out_signal_array_428599_0_out1_1;
  wire [31:0] null_out_signal_array_428599_0_out1_2;
  wire [31:0] null_out_signal_array_428599_0_out1_3;
  wire [31:0] null_out_signal_array_428599_0_proxy_out1_0;
  wire [31:0] null_out_signal_array_428599_0_proxy_out1_1;
  wire [31:0] null_out_signal_array_428599_0_proxy_out1_2;
  wire [31:0] null_out_signal_array_428599_0_proxy_out1_3;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428599_0;
  wire signed [1:0] out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_428740;
  wire [53:0] out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_428883;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  wire [63:0] out_MUX_31_gimple_return_FU_24_i0_0_0_0;
  wire [9:0] out_MUX_56_reg_0_0_0_0;
  wire [63:0] out_MUX_59_reg_11_0_0_0;
  wire [31:0] out_MUX_61_reg_13_0_0_0;
  wire [11:0] out_MUX_62_reg_14_0_0_0;
  wire [11:0] out_MUX_62_reg_14_0_0_1;
  wire [9:0] out_MUX_63_reg_15_0_0_0;
  wire signed [1:0] out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_428879;
  wire signed [31:0] out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_428820;
  wire signed [31:0] out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_428861;
  wire [5:0] out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_428711;
  wire [5:0] out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_428728;
  wire out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_428722;
  wire out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_428719;
  wire out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_428583;
  wire out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_428769;
  wire out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_428590;
  wire [9:0] out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_428764;
  wire out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_428753;
  wire out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_428750;
  wire [11:0] out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_428782;
  wire [9:0] out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_428551;
  wire out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_428554;
  wire out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_428737;
  wire out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_428734;
  wire [10:0] out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_428897;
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
  wire out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_428822;
  wire out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_428863;
  wire out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_429010;
  wire out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_429034;
  wire out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_429100;
  wire out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_429106;
  wire [2:0] out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_429094;
  wire out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_428555;
  wire out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_428584;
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
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_428552;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_428761;
  wire [15:0] out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_428553;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_428994;
  wire [53:0] out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_428684;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_428731;
  wire [63:0] out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_428676;
  wire [63:0] out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_428680;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_428588;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_428657;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_428664;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_428592;
  wire [63:0] out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_428704;
  wire [31:0] out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_428746;
  wire [11:0] out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_428771;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_429024;
  wire out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_428825;
  wire out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_428872;
  wire out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_428875;
  wire out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_428843;
  wire out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_428885;
  wire out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_429092;
  wire out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_429072;
  wire out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_428816;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_428591;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_428766;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_428778;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_428960;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_428979;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_428990;
  wire [63:0] out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_428725;
  wire out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_428866;
  wire out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_428869;
  wire [31:0] out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_428716;
  wire [11:0] out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_428987;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_428942;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_428957;
  wire [53:0] out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_428689;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_428938;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_428955;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_428974;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_428982;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_428985;
  wire [63:0] out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_428708;
  wire [9:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [11:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [11:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [11:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_31_gimple_return_FU_24_i0_0_0_0 (.out1(out_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .sel(selector_MUX_31_gimple_return_FU_24_i0_0_0_0),
    .in1(out_reg_2_reg_2),
    .in2(out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_428676));
  MUX_GATE #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) MUX_56_reg_0_0_0_0 (.out1(out_MUX_56_reg_0_0_0_0),
    .sel(selector_MUX_56_reg_0_0_0_0),
    .in1(out_reg_12_reg_12),
    .in2(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_428552));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_59_reg_11_0_0_0 (.out1(out_MUX_59_reg_11_0_0_0),
    .sel(selector_MUX_59_reg_11_0_0_0),
    .in1(in_port_zSig),
    .in2(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_429024));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_61_reg_13_0_0_0 (.out1(out_MUX_61_reg_13_0_0_0),
    .sel(selector_MUX_61_reg_13_0_0_0),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428599_0),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_428664));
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
    .in1(out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_428657));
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
    .MEMORY_INIT_file("array_ref_428599.mem"),
    .n_elements(1),
    .data_size(32),
    .address_space_begin(MEM_var_428599_428528),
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
    .PORTSIZE_proxy_out1(4)) array_428599_0 (.out1({null_out_signal_array_428599_0_out1_3,
      null_out_signal_array_428599_0_out1_2,
      null_out_signal_array_428599_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428599_0}),
    .Sout_Rdata_ram({null_out_signal_array_428599_0_Sout_Rdata_ram_3,
      null_out_signal_array_428599_0_Sout_Rdata_ram_2,
      null_out_signal_array_428599_0_Sout_Rdata_ram_1,
      null_out_signal_array_428599_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428599_0_Sout_DataRdy_3,
      null_out_signal_array_428599_0_Sout_DataRdy_2,
      null_out_signal_array_428599_0_Sout_DataRdy_1,
      null_out_signal_array_428599_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428599_0_proxy_out1_3,
      null_out_signal_array_428599_0_proxy_out1_2,
      null_out_signal_array_428599_0_proxy_out1_1,
      null_out_signal_array_428599_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0}),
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
  constant_value #(.BITSIZE_out1(6),
    .value(6'b101010)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(11),
    .value(MEM_var_428599_428528)) const_11 (.out1(out_const_11));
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
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_428551 (.out1(out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_428551),
    .in1(in_port_zSig));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_428552 (.out1(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_428552),
    .in1(out_UUdata_converter_FU_3_i0_fu_roundAndPackFloat64_428528_428551),
    .in2(out_const_19));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16)) fu_roundAndPackFloat64_428528_428553 (.out1(out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_428553),
    .in1(in_port_zExp),
    .in2(out_const_21));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428554 (.out1(out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_428554),
    .in1(out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_428816));
  read_cond_FU #(.BITSIZE_in1(1)) fu_roundAndPackFloat64_428528_428555 (.out1(out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_428555),
    .in1(out_UUdata_converter_FU_4_i0_fu_roundAndPackFloat64_428528_428554));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428583 (.out1(out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_428583),
    .in1(out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_428825));
  read_cond_FU #(.BITSIZE_in1(1)) fu_roundAndPackFloat64_428528_428584 (.out1(out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_428584),
    .in1(out_reg_1_reg_1));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428588 (.out1(out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_428588),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428599_0),
    .in2(out_const_8));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428590 (.out1(out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_428590),
    .in1(out_conv_in_port_zSign_32_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428591 (.out1(out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_428591),
    .in1(out_UUdata_converter_FU_17_i0_fu_roundAndPackFloat64_428528_428590),
    .in2(out_const_16));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_428592 (.out1(out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_428592),
    .in1(out_ui_lshift_expr_FU_64_0_64_63_i0_fu_roundAndPackFloat64_428528_428591),
    .in2(out_const_20));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428657 (.out1(out_ui_bit_ior_expr_FU_32_0_32_51_i0_fu_roundAndPackFloat64_428528_428657),
    .in1(out_reg_13_reg_13),
    .in2(out_const_4));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428664 (.out1(out_ui_bit_ior_expr_FU_32_0_32_52_i0_fu_roundAndPackFloat64_428528_428664),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428599_0),
    .in2(out_const_5));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_in3(6),
    .BITSIZE_out1(64),
    .OFFSET_PARAMETER(52)) fu_roundAndPackFloat64_428528_428676 (.out1(out_ui_bit_ior_concat_expr_FU_48_i0_fu_roundAndPackFloat64_428528_428676),
    .in1(out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_428990),
    .in2(out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_428994),
    .in3(out_const_12));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_428680 (.out1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_428680),
    .in1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_428684),
    .in2(out_reg_3_reg_3));
  ui_bit_and_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(54),
    .BITSIZE_out1(54)) fu_roundAndPackFloat64_428528_428684 (.out1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_428684),
    .in1(out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_428689),
    .in2(out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_428883));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(54),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428689 (.out1(out_ui_rshift_expr_FU_64_0_64_72_i0_fu_roundAndPackFloat64_428528_428689),
    .in1(out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_428960),
    .in2(out_const_9));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_428704 (.out1(out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_428704),
    .in1(out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_428708),
    .in2(out_reg_5_reg_5));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428708 (.out1(out_ui_rshift_expr_FU_64_64_64_75_i0_fu_roundAndPackFloat64_428528_428708),
    .in1(in_port_zSig),
    .in2(out_reg_6_reg_6));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_428711 (.out1(out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_428711),
    .in1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_428716));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428716 (.out1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_428716),
    .in1(in_port_zExp));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428719 (.out1(out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_428719),
    .in1(out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_428722));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428722 (.out1(out_UUdata_converter_FU_12_i0_fu_roundAndPackFloat64_428528_428722),
    .in1(out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_428866));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428725 (.out1(out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_428725),
    .in1(in_port_zSig),
    .in2(out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_428728));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_428728 (.out1(out_UUdata_converter_FU_11_i0_fu_roundAndPackFloat64_428528_428728),
    .in1(out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_428731));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_roundAndPackFloat64_428528_428731 (.out1(out_ui_bit_and_expr_FU_8_0_8_47_i0_fu_roundAndPackFloat64_428528_428731),
    .in1(in_port_zExp),
    .in2(out_const_16));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428734 (.out1(out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_428734),
    .in1(out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_428737));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428737 (.out1(out_UUdata_converter_FU_8_i0_fu_roundAndPackFloat64_428528_428737),
    .in1(out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_428869));
  IIdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) fu_roundAndPackFloat64_428528_428740 (.out1(out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_428740),
    .in1(out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_428879));
  ui_bit_xor_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428746 (.out1(out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_428746),
    .in1(out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_428750),
    .in2(out_const_22));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428750 (.out1(out_UUdata_converter_FU_32_i0_fu_roundAndPackFloat64_428528_428750),
    .in1(out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_428753));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428753 (.out1(out_UUdata_converter_FU_31_i0_fu_roundAndPackFloat64_428528_428753),
    .in1(out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_428875));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_428761 (.out1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_428761),
    .in1(out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_428764),
    .in2(out_const_19));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(10)) fu_roundAndPackFloat64_428528_428764 (.out1(out_UUdata_converter_FU_25_i0_fu_roundAndPackFloat64_428528_428764),
    .in1(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_429024));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428766 (.out1(out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_428766),
    .in1(out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_428769),
    .in2(out_const_16));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428769 (.out1(out_UUdata_converter_FU_16_i0_fu_roundAndPackFloat64_428528_428769),
    .in1(out_conv_in_port_zSign_32_1));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_428771 (.out1(out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_428771),
    .in1(out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_428885),
    .in2(out_const_0),
    .in3(out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_428974));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428778 (.out1(out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_428778),
    .in1(out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_428782),
    .in2(out_const_12));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_428782 (.out1(out_UUdata_converter_FU_36_i0_fu_roundAndPackFloat64_428528_428782),
    .in1(out_reg_14_reg_14));
  ui_gt_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428816 (.out1(out_ui_gt_expr_FU_16_0_16_62_i0_fu_roundAndPackFloat64_428528_428816),
    .in1(out_ui_bit_and_expr_FU_16_0_16_44_i0_fu_roundAndPackFloat64_428528_428553),
    .in2(out_const_17));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428820 (.out1(out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_428820),
    .in1(in_port_zExp));
  gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428822 (.out1(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_428822),
    .in1(out_UIdata_converter_FU_5_i0_fu_roundAndPackFloat64_428528_428820),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428825 (.out1(out_ui_eq_expr_FU_16_0_16_58_i0_fu_roundAndPackFloat64_428528_428825),
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i0_fu_roundAndPackFloat64_428528_428552),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428843 (.out1(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_428843),
    .in1(in_port_zExp),
    .in2(out_const_18));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_roundAndPackFloat64_428528_428861 (.out1(out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_428861),
    .in1(out_ui_negate_expr_FU_32_32_69_i0_fu_roundAndPackFloat64_428528_428716));
  lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(8),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428863 (.out1(out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_428863),
    .in1(out_reg_7_reg_7),
    .in2(out_const_2));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428866 (.out1(out_ui_ne_expr_FU_64_0_64_68_i0_fu_roundAndPackFloat64_428528_428866),
    .in1(out_ui_lshift_expr_FU_64_64_64_67_i0_fu_roundAndPackFloat64_428528_428725),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428869 (.out1(out_ui_ne_expr_FU_64_0_64_68_i1_fu_roundAndPackFloat64_428528_428869),
    .in1(in_port_zSig),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428872 (.out1(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_428872),
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_428761),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428875 (.out1(out_ui_eq_expr_FU_16_0_16_59_i0_fu_roundAndPackFloat64_428528_428875),
    .in1(out_reg_15_reg_15),
    .in2(out_const_7));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(2)) fu_roundAndPackFloat64_428528_428879 (.out1(out_UIdata_converter_FU_33_i0_fu_roundAndPackFloat64_428528_428879),
    .in1(out_ui_bit_xor_expr_FU_32_0_32_55_i0_fu_roundAndPackFloat64_428528_428746));
  IUdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(54)) fu_roundAndPackFloat64_428528_428883 (.out1(out_IUdata_converter_FU_35_i0_fu_roundAndPackFloat64_428528_428883),
    .in1(out_IIdata_converter_FU_34_i0_fu_roundAndPackFloat64_428528_428740));
  ui_eq_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_428885 (.out1(out_ui_eq_expr_FU_64_0_64_61_i0_fu_roundAndPackFloat64_428528_428885),
    .in1(out_ui_bit_and_expr_FU_64_64_64_46_i0_fu_roundAndPackFloat64_428528_428684),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) fu_roundAndPackFloat64_428528_428897 (.out1(out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_428897),
    .in1(out_conv_out_const_11_11_32));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428938 (.out1(out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_428938),
    .in1(in_port_zSig),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_roundAndPackFloat64_428528_428942 (.out1(out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_428942),
    .in1(out_ui_rshift_expr_FU_64_0_64_73_i0_fu_roundAndPackFloat64_428528_428938),
    .in2(out_const_4));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428955 (.out1(out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_428955),
    .in1(out_reg_11_reg_11),
    .in2(out_const_8));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_roundAndPackFloat64_428528_428957 (.out1(out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_428957),
    .in1(out_ui_rshift_expr_FU_64_0_64_73_i1_fu_roundAndPackFloat64_428528_428955),
    .in2(out_const_4));
  ui_lshift_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(4),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428960 (.out1(out_ui_lshift_expr_FU_64_0_64_65_i0_fu_roundAndPackFloat64_428528_428960),
    .in1(out_ui_plus_expr_FU_64_0_64_71_i1_fu_roundAndPackFloat64_428528_428957),
    .in2(out_const_8));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428974 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i0_fu_roundAndPackFloat64_428528_428974),
    .in1(out_ui_lshift_expr_FU_64_0_64_64_i0_fu_roundAndPackFloat64_428528_428778),
    .in2(out_const_12));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428979 (.out1(out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_428979),
    .in1(out_ui_cond_expr_FU_16_16_16_16_56_i0_fu_roundAndPackFloat64_428528_428771),
    .in2(out_const_12));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428982 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_428982),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_428680),
    .in2(out_const_12));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428985 (.out1(out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_428985),
    .in1(out_ui_lshift_expr_FU_64_0_64_66_i0_fu_roundAndPackFloat64_428528_428979),
    .in2(out_const_12));
  ui_plus_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_roundAndPackFloat64_428528_428987 (.out1(out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_428987),
    .in1(out_ui_rshift_expr_FU_64_0_64_74_i1_fu_roundAndPackFloat64_428528_428982),
    .in2(out_ui_rshift_expr_FU_64_0_64_74_i2_fu_roundAndPackFloat64_428528_428985));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_roundAndPackFloat64_428528_428990 (.out1(out_ui_lshift_expr_FU_64_0_64_66_i1_fu_roundAndPackFloat64_428528_428990),
    .in1(out_ui_plus_expr_FU_16_16_16_70_i0_fu_roundAndPackFloat64_428528_428987),
    .in2(out_const_12));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_roundAndPackFloat64_428528_428994 (.out1(out_ui_bit_and_expr_FU_64_0_64_45_i0_fu_roundAndPackFloat64_428528_428994),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_49_i0_fu_roundAndPackFloat64_428528_428680),
    .in2(out_const_23));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429010 (.out1(out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_429010),
    .in1(out_const_15),
    .in2(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_429092),
    .in3(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_428843),
    .in4(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_428822),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(1),
    .BITSIZE_out1(64)) fu_roundAndPackFloat64_428528_429024 (.out1(out_ui_cond_expr_FU_64_64_64_64_57_i0_fu_roundAndPackFloat64_428528_429024),
    .in1(out_lt_expr_FU_32_0_32_42_i0_fu_roundAndPackFloat64_428528_428863),
    .in2(out_ui_bit_ior_expr_FU_64_64_64_54_i0_fu_roundAndPackFloat64_428528_428704),
    .in3(out_reg_4_reg_4));
  lut_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429034 (.out1(out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_429034),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_429072),
    .in3(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_429092),
    .in4(out_ui_eq_expr_FU_32_0_32_60_i0_fu_roundAndPackFloat64_428528_428843),
    .in5(out_gt_expr_FU_32_0_32_41_i0_fu_roundAndPackFloat64_428528_428822),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_roundAndPackFloat64_428528_429072 (.out1(out_ui_extract_bit_expr_FU_6_i0_fu_roundAndPackFloat64_428528_429072),
    .in1(in_port_zExp),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(6)) fu_roundAndPackFloat64_428528_429092 (.out1(out_ui_extract_bit_expr_FU_18_i0_fu_roundAndPackFloat64_428528_429092),
    .in1(out_ui_plus_expr_FU_64_0_64_71_i0_fu_roundAndPackFloat64_428528_428942),
    .in2(out_const_13));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(3)) fu_roundAndPackFloat64_428528_429094 (.out1(out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_429094),
    .in1({out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_429106,
      out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_429100,
      out_reg_9_reg_9}));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429100 (.out1(out_lut_expr_FU_26_i0_fu_roundAndPackFloat64_428528_429100),
    .in1(out_const_6),
    .in2(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_428872),
    .in3(out_reg_10_reg_10),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_roundAndPackFloat64_428528_429106 (.out1(out_lut_expr_FU_27_i0_fu_roundAndPackFloat64_428528_429106),
    .in1(out_const_5),
    .in2(out_ui_eq_expr_FU_16_0_16_58_i1_fu_roundAndPackFloat64_428528_428872),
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
    .in1(out_UUdata_converter_FU_15_i0_fu_roundAndPackFloat64_428528_428583),
    .wenable(wrenable_reg_1));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_20_i0_fu_roundAndPackFloat64_428528_429034),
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
    .in1(out_ui_bit_and_expr_FU_16_0_16_43_i1_fu_roundAndPackFloat64_428528_428761),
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
    .in1(out_ui_bit_ior_expr_FU_32_0_32_50_i0_fu_roundAndPackFloat64_428528_428588),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_53_i0_fu_roundAndPackFloat64_428528_428592),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_63_i1_fu_roundAndPackFloat64_428528_428766),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_9_i0_fu_roundAndPackFloat64_428528_428734),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_13_i0_fu_roundAndPackFloat64_428528_428719),
    .wenable(wrenable_reg_5));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_10_i0_fu_roundAndPackFloat64_428528_428711),
    .wenable(wrenable_reg_6));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_UIdata_converter_FU_7_i0_fu_roundAndPackFloat64_428528_428861),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_14_i0_fu_roundAndPackFloat64_428528_428897),
    .wenable(wrenable_reg_8));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_19_i0_fu_roundAndPackFloat64_428528_429010),
    .wenable(wrenable_reg_9));
  // io-signal post fix
  assign return_port = out_MUX_31_gimple_return_FU_24_i0_0_0_0;
  assign OUT_CONDITION_roundAndPackFloat64_428528_428555 = out_read_cond_FU_21_i0_fu_roundAndPackFloat64_428528_428555;
  assign OUT_CONDITION_roundAndPackFloat64_428528_428584 = out_read_cond_FU_22_i0_fu_roundAndPackFloat64_428528_428584;
  assign OUT_MULTIIF_roundAndPackFloat64_428528_429094 = out_multi_read_cond_FU_28_i0_fu_roundAndPackFloat64_428528_429094;

endmodule

// FSM based controller description for roundAndPackFloat64
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_roundAndPackFloat64(done_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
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
  OUT_CONDITION_roundAndPackFloat64_428528_428555,
  OUT_CONDITION_roundAndPackFloat64_428528_428584,
  OUT_MULTIIF_roundAndPackFloat64_428528_429094,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_roundAndPackFloat64_428528_428555;
  input OUT_CONDITION_roundAndPackFloat64_428528_428584;
  input [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_429094;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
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
  parameter [9:0] S_0 = 10'b0000000001,
    S_5 = 10'b0000100000,
    S_7 = 10'b0010000000,
    S_1 = 10'b0000000010,
    S_9 = 10'b1000000000,
    S_8 = 10'b0100000000,
    S_6 = 10'b0001000000,
    S_2 = 10'b0000000100,
    S_3 = 10'b0000001000,
    S_4 = 10'b0000010000;
  reg [9:0] _present_state=S_0, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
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
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b0;
    fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 = 1'b0;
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
          if (OUT_CONDITION_roundAndPackFloat64_428528_428555 == 1'b1)
            begin
              _next_state = S_5;
            end
          else
            begin
              _next_state = S_1;
              wrenable_reg_10 = 1'b0;
              wrenable_reg_2 = 1'b0;
              wrenable_reg_4 = 1'b0;
              wrenable_reg_5 = 1'b0;
              wrenable_reg_6 = 1'b0;
              wrenable_reg_7 = 1'b0;
              wrenable_reg_9 = 1'b0;
            end
        end
        else
        begin
          _next_state = S_0;
        end
      S_5 :
        begin
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          casez (OUT_MULTIIF_roundAndPackFloat64_428528_429094)
            3'b??1 :
              begin
                _next_state = S_2;
                wrenable_reg_11 = 1'b0;
                wrenable_reg_12 = 1'b0;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
            3'b?10 :
              begin
                _next_state = S_6;
                done_port = 1'b1;
                wrenable_reg_12 = 1'b0;
              end
            3'b100 :
              begin
                _next_state = S_7;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
            default:
              begin
                _next_state = S_1;
                wrenable_reg_11 = 1'b0;
                wrenable_reg_12 = 1'b0;
                wrenable_reg_14 = 1'b0;
                wrenable_reg_15 = 1'b0;
              end
          endcase
        end
      S_7 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          selector_MUX_56_reg_0_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          _next_state = S_8;
        end
      S_1 :
        begin
          selector_MUX_59_reg_11_0_0_0 = 1'b1;
          selector_MUX_62_reg_14_0_0_0 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          if (OUT_CONDITION_roundAndPackFloat64_428528_428584 == 1'b1)
            begin
              _next_state = S_6;
              done_port = 1'b1;
            end
          else
            begin
              _next_state = S_9;
              selector_MUX_59_reg_11_0_0_0 = 1'b0;
              selector_MUX_62_reg_14_0_0_0 = 1'b0;
              wrenable_reg_11 = 1'b0;
              wrenable_reg_14 = 1'b0;
              wrenable_reg_15 = 1'b0;
            end
        end
      S_9 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          selector_MUX_59_reg_11_0_0_0 = 1'b1;
          selector_MUX_61_reg_13_0_0_0 = 1'b1;
          selector_MUX_62_reg_14_0_0_1 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          _next_state = S_8;
        end
      S_8 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_63_reg_15_0_0_0 = 1'b1;
          wrenable_reg_15 = 1'b1;
          _next_state = S_6;
          done_port = 1'b1;
        end
      S_6 :
        begin
          _next_state = S_0;
        end
      S_2 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_16 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 = 1'b1;
          _next_state = S_4;
          done_port = 1'b1;
        end
      S_4 :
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
module _roundAndPackFloat64(clock,
  reset,
  start_port,
  done_port,
  zSign,
  zExp,
  zSig,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] zSign;
  input [31:0] zExp;
  input [63:0] zSig;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire OUT_CONDITION_roundAndPackFloat64_428528_428555;
  wire OUT_CONDITION_roundAndPackFloat64_428528_428584;
  wire [2:0] OUT_MULTIIF_roundAndPackFloat64_428528_429094;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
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
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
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
    .OUT_CONDITION_roundAndPackFloat64_428528_428555(OUT_CONDITION_roundAndPackFloat64_428528_428555),
    .OUT_CONDITION_roundAndPackFloat64_428528_428584(OUT_CONDITION_roundAndPackFloat64_428528_428584),
    .OUT_MULTIIF_roundAndPackFloat64_428528_429094(OUT_MULTIIF_roundAndPackFloat64_428528_429094),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_roundAndPackFloat64 #(.MEM_var_428599_428528(1024)) Datapath_i (.return_port(return_port),
    .OUT_CONDITION_roundAndPackFloat64_428528_428555(OUT_CONDITION_roundAndPackFloat64_428528_428555),
    .OUT_CONDITION_roundAndPackFloat64_428528_428584(OUT_CONDITION_roundAndPackFloat64_428528_428584),
    .OUT_MULTIIF_roundAndPackFloat64_428528_429094(OUT_MULTIIF_roundAndPackFloat64_428528_429094),
    .clock(clock),
    .reset(reset),
    .in_port_zSign(zSign),
    .in_port_zExp(zExp),
    .in_port_zSig(zSig),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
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

// Minimal interface for function: roundAndPackFloat64
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module roundAndPackFloat64(clock,
  reset,
  start_port,
  zSign,
  zExp,
  zSig,
  done_port,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] zSign;
  input [31:0] zExp;
  input [63:0] zSig;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire [63:0] out_return_port_ui_view_convert_expr_FU;
  
  _roundAndPackFloat64 _roundAndPackFloat64_i0 (.done_port(done_port),
    .return_port(out_return_port_ui_view_convert_expr_FU),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .zSign(zSign),
    .zExp(zExp),
    .zSig(zSig));
  ui_view_convert_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


