// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-17T12:58:47
// Bambu executed with: /tmp/.mount_bambu-IkQCCv/usr/bin/bambu --top-fname=addFloat64Sigs --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/CHStone/dfadd/softfloat.c 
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

// Datapath RTL description for addFloat64Sigs
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_addFloat64Sigs(clock,
  reset,
  in_port_a,
  in_port_b,
  in_port_zSign,
  return_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0,
  selector_MUX_190_reg_0_0_0_0,
  selector_MUX_190_reg_0_0_0_1,
  selector_MUX_202_reg_2_0_0_0,
  selector_MUX_216_reg_32_0_0_0,
  selector_MUX_231_reg_46_0_0_0,
  selector_MUX_231_reg_46_0_0_1,
  selector_MUX_232_reg_47_0_0_0,
  selector_MUX_233_reg_48_0_0_0,
  selector_MUX_237_reg_51_0_0_0,
  selector_MUX_238_reg_52_0_0_0,
  selector_MUX_238_reg_52_0_0_1,
  selector_MUX_239_reg_53_0_0_0,
  selector_MUX_240_reg_54_0_0_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_1,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_2,
  selector_MUX_49_gimple_return_FU_71_i0_0_1_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_1_1,
  selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0,
  selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0,
  selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0,
  selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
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
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_addFloat64Sigs_428528_428625,
  OUT_CONDITION_addFloat64Sigs_428528_429170,
  OUT_MULTIIF_addFloat64Sigs_428528_430065,
  OUT_MULTIIF_addFloat64Sigs_428528_430078,
  OUT_MULTIIF_addFloat64Sigs_428528_430088,
  OUT_MULTIIF_addFloat64Sigs_428528_430767);
  parameter MEM_var_428685_428528=1024;
  // IN
  input clock;
  input reset;
  input [63:0] in_port_a;
  input [63:0] in_port_b;
  input [31:0] in_port_zSign;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  input fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  input selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  input selector_MUX_190_reg_0_0_0_0;
  input selector_MUX_190_reg_0_0_0_1;
  input selector_MUX_202_reg_2_0_0_0;
  input selector_MUX_216_reg_32_0_0_0;
  input selector_MUX_231_reg_46_0_0_0;
  input selector_MUX_231_reg_46_0_0_1;
  input selector_MUX_232_reg_47_0_0_0;
  input selector_MUX_233_reg_48_0_0_0;
  input selector_MUX_237_reg_51_0_0_0;
  input selector_MUX_238_reg_52_0_0_0;
  input selector_MUX_238_reg_52_0_0_1;
  input selector_MUX_239_reg_53_0_0_0;
  input selector_MUX_240_reg_54_0_0_0;
  input selector_MUX_49_gimple_return_FU_71_i0_0_0_0;
  input selector_MUX_49_gimple_return_FU_71_i0_0_0_1;
  input selector_MUX_49_gimple_return_FU_71_i0_0_0_2;
  input selector_MUX_49_gimple_return_FU_71_i0_0_1_0;
  input selector_MUX_49_gimple_return_FU_71_i0_0_1_1;
  input selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0;
  input selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0;
  input selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0;
  input selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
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
  input wrenable_reg_6;
  input wrenable_reg_7;
  input wrenable_reg_8;
  input wrenable_reg_9;
  // OUT
  output [63:0] return_port;
  output OUT_CONDITION_addFloat64Sigs_428528_428625;
  output OUT_CONDITION_addFloat64Sigs_428528_429170;
  output [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430065;
  output [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430078;
  output [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430088;
  output [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430767;
  // Component and signal declarations
  wire null_out_signal_array_428685_0_Sout_DataRdy_0;
  wire null_out_signal_array_428685_0_Sout_DataRdy_1;
  wire null_out_signal_array_428685_0_Sout_DataRdy_2;
  wire null_out_signal_array_428685_0_Sout_DataRdy_3;
  wire [31:0] null_out_signal_array_428685_0_Sout_Rdata_ram_0;
  wire [31:0] null_out_signal_array_428685_0_Sout_Rdata_ram_1;
  wire [31:0] null_out_signal_array_428685_0_Sout_Rdata_ram_2;
  wire [31:0] null_out_signal_array_428685_0_Sout_Rdata_ram_3;
  wire [31:0] null_out_signal_array_428685_0_out1_1;
  wire [31:0] null_out_signal_array_428685_0_out1_2;
  wire [31:0] null_out_signal_array_428685_0_out1_3;
  wire [31:0] null_out_signal_array_428685_0_proxy_out1_0;
  wire [31:0] null_out_signal_array_428685_0_proxy_out1_1;
  wire [31:0] null_out_signal_array_428685_0_proxy_out1_2;
  wire [31:0] null_out_signal_array_428685_0_proxy_out1_3;
  wire [31:0] out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0;
  wire signed [1:0] out_IIdata_converter_FU_107_i0_fu_addFloat64Sigs_428528_429096;
  wire [53:0] out_IUdata_converter_FU_108_i0_fu_addFloat64Sigs_428528_429521;
  wire [31:0] out_IUdata_converter_FU_85_i0_fu_addFloat64Sigs_428528_429359;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  wire [31:0] out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  wire [61:0] out_MUX_190_reg_0_0_0_0;
  wire [61:0] out_MUX_190_reg_0_0_0_1;
  wire [10:0] out_MUX_202_reg_2_0_0_0;
  wire [60:0] out_MUX_216_reg_32_0_0_0;
  wire [63:0] out_MUX_231_reg_46_0_0_0;
  wire [63:0] out_MUX_231_reg_46_0_0_1;
  wire [31:0] out_MUX_232_reg_47_0_0_0;
  wire [9:0] out_MUX_233_reg_48_0_0_0;
  wire [31:0] out_MUX_237_reg_51_0_0_0;
  wire [11:0] out_MUX_238_reg_52_0_0_0;
  wire [11:0] out_MUX_238_reg_52_0_0_1;
  wire [63:0] out_MUX_239_reg_53_0_0_0;
  wire [9:0] out_MUX_240_reg_54_0_0_0;
  wire [63:0] out_MUX_49_gimple_return_FU_71_i0_0_0_0;
  wire [63:0] out_MUX_49_gimple_return_FU_71_i0_0_0_1;
  wire [63:0] out_MUX_49_gimple_return_FU_71_i0_0_0_2;
  wire [63:0] out_MUX_49_gimple_return_FU_71_i0_0_1_0;
  wire [63:0] out_MUX_49_gimple_return_FU_71_i0_0_1_1;
  wire [61:0] out_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0;
  wire [5:0] out_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0;
  wire [61:0] out_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0;
  wire [5:0] out_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0;
  wire signed [1:0] out_UIdata_converter_FU_106_i0_fu_addFloat64Sigs_428528_429517;
  wire signed [63:0] out_UIdata_converter_FU_82_i0_fu_addFloat64Sigs_428528_429350;
  wire signed [1:0] out_UIdata_converter_FU_84_i0_fu_addFloat64Sigs_428528_429367;
  wire signed [31:0] out_UIdata_converter_FU_92_i0_fu_addFloat64Sigs_428528_429473;
  wire out_UUdata_converter_FU_104_i0_fu_addFloat64Sigs_428528_429108;
  wire out_UUdata_converter_FU_105_i0_fu_addFloat64Sigs_428528_429105;
  wire [11:0] out_UUdata_converter_FU_109_i0_fu_addFloat64Sigs_428528_429143;
  wire [10:0] out_UUdata_converter_FU_3_i0_fu_addFloat64Sigs_428528_428618;
  wire out_UUdata_converter_FU_44_i0_fu_addFloat64Sigs_428528_428624;
  wire out_UUdata_converter_FU_45_i0_fu_addFloat64Sigs_428528_428596;
  wire out_UUdata_converter_FU_49_i0_fu_addFloat64Sigs_428528_429014;
  wire [10:0] out_UUdata_converter_FU_4_i0_fu_addFloat64Sigs_428528_428621;
  wire out_UUdata_converter_FU_50_i0_fu_addFloat64Sigs_428528_429011;
  wire out_UUdata_converter_FU_51_i0_fu_addFloat64Sigs_428528_429034;
  wire out_UUdata_converter_FU_52_i0_fu_addFloat64Sigs_428528_429031;
  wire out_UUdata_converter_FU_53_i0_fu_addFloat64Sigs_428528_428873;
  wire out_UUdata_converter_FU_54_i0_fu_addFloat64Sigs_428528_429131;
  wire out_UUdata_converter_FU_55_i0_fu_addFloat64Sigs_428528_428931;
  wire out_UUdata_converter_FU_56_i0_fu_addFloat64Sigs_428528_429085;
  wire out_UUdata_converter_FU_57_i0_fu_addFloat64Sigs_428528_429082;
  wire out_UUdata_converter_FU_62_i0_fu_addFloat64Sigs_428528_428655;
  wire [5:0] out_UUdata_converter_FU_69_i0_fu_addFloat64Sigs_428528_429056;
  wire [5:0] out_UUdata_converter_FU_72_i0_fu_addFloat64Sigs_428528_429025;
  wire [5:0] out_UUdata_converter_FU_75_i0_fu_addFloat64Sigs_428528_429073;
  wire out_UUdata_converter_FU_78_i0_fu_addFloat64Sigs_428528_429067;
  wire out_UUdata_converter_FU_79_i0_fu_addFloat64Sigs_428528_429064;
  wire out_UUdata_converter_FU_83_i0_fu_addFloat64Sigs_428528_428972;
  wire [5:0] out_UUdata_converter_FU_86_i0_fu_addFloat64Sigs_428528_429002;
  wire out_UUdata_converter_FU_87_i0_fu_addFloat64Sigs_428528_429019;
  wire out_UUdata_converter_FU_88_i0_fu_addFloat64Sigs_428528_429016;
  wire [9:0] out_UUdata_converter_FU_91_i0_fu_addFloat64Sigs_428528_429126;
  wire [9:0] out_UUdata_converter_FU_94_i0_fu_addFloat64Sigs_428528_429121;
  wire [10:0] out_addr_expr_FU_46_i0_fu_addFloat64Sigs_428528_429453;
  wire out_const_0;
  wire [6:0] out_const_1;
  wire [32:0] out_const_10;
  wire [51:0] out_const_11;
  wire [61:0] out_const_12;
  wire [62:0] out_const_13;
  wire [4:0] out_const_14;
  wire [3:0] out_const_15;
  wire [4:0] out_const_16;
  wire [4:0] out_const_17;
  wire [2:0] out_const_18;
  wire [3:0] out_const_19;
  wire [11:0] out_const_2;
  wire [4:0] out_const_20;
  wire [4:0] out_const_21;
  wire [21:0] out_const_22;
  wire [53:0] out_const_23;
  wire [54:0] out_const_24;
  wire [62:0] out_const_25;
  wire [15:0] out_const_26;
  wire [30:0] out_const_27;
  wire [3:0] out_const_28;
  wire [4:0] out_const_29;
  wire out_const_3;
  wire [4:0] out_const_30;
  wire [10:0] out_const_31;
  wire [1:0] out_const_32;
  wire [2:0] out_const_33;
  wire [3:0] out_const_34;
  wire [4:0] out_const_35;
  wire [4:0] out_const_36;
  wire [5:0] out_const_37;
  wire [3:0] out_const_38;
  wire [4:0] out_const_39;
  wire [1:0] out_const_4;
  wire [5:0] out_const_40;
  wire [4:0] out_const_41;
  wire [5:0] out_const_42;
  wire [2:0] out_const_43;
  wire [3:0] out_const_44;
  wire [4:0] out_const_45;
  wire [4:0] out_const_46;
  wire [10:0] out_const_47;
  wire [3:0] out_const_48;
  wire [4:0] out_const_49;
  wire [2:0] out_const_5;
  wire [15:0] out_const_50;
  wire [4:0] out_const_51;
  wire [7:0] out_const_52;
  wire [31:0] out_const_53;
  wire [5:0] out_const_54;
  wire [10:0] out_const_55;
  wire [10:0] out_const_56;
  wire [9:0] out_const_57;
  wire [10:0] out_const_58;
  wire [11:0] out_const_59;
  wire [3:0] out_const_6;
  wire [62:0] out_const_60;
  wire [63:0] out_const_61;
  wire [11:0] out_const_62;
  wire [15:0] out_const_63;
  wire [31:0] out_const_64;
  wire [50:0] out_const_65;
  wire [51:0] out_const_66;
  wire [4:0] out_const_7;
  wire [6:0] out_const_8;
  wire [9:0] out_const_9;
  wire out_conv_in_port_zSign_32_1;
  wire [9:0] out_conv_out_const_0_1_10;
  wire [11:0] out_conv_out_const_0_1_12;
  wire [5:0] out_conv_out_const_1_7_6;
  wire [31:0] out_conv_out_const_31_11_32;
  wire [31:0] out_conv_out_reg_2_reg_2_11_32;
  wire [11:0] out_conv_out_reg_47_reg_47_32_12;
  wire [63:0] out_conv_out_reg_49_reg_49_63_64;
  wire [63:0] out_conv_out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626_63_64;
  wire [61:0] out_conv_out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657_61_62;
  wire [60:0] out_conv_out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0_62_61;
  wire out_gt_expr_FU_32_0_32_114_i0_fu_addFloat64Sigs_428528_429475;
  wire out_gt_expr_FU_64_0_64_115_i0_fu_addFloat64Sigs_428528_429352;
  wire signed [31:0] out_lshift_expr_FU_32_0_32_116_i0_fu_addFloat64Sigs_428528_429364;
  wire out_lut_expr_FU_37_i0_fu_addFloat64Sigs_428528_430707;
  wire out_lut_expr_FU_38_i0_fu_addFloat64Sigs_428528_430710;
  wire out_lut_expr_FU_39_i0_fu_addFloat64Sigs_428528_430713;
  wire out_lut_expr_FU_40_i0_fu_addFloat64Sigs_428528_430716;
  wire out_lut_expr_FU_41_i0_fu_addFloat64Sigs_428528_430719;
  wire out_lut_expr_FU_42_i0_fu_addFloat64Sigs_428528_430722;
  wire out_lut_expr_FU_43_i0_fu_addFloat64Sigs_428528_429287;
  wire out_lut_expr_FU_47_i0_fu_addFloat64Sigs_428528_429464;
  wire out_lut_expr_FU_48_i0_fu_addFloat64Sigs_428528_429782;
  wire out_lut_expr_FU_58_i0_fu_addFloat64Sigs_428528_430081;
  wire out_lut_expr_FU_59_i0_fu_addFloat64Sigs_428528_430084;
  wire out_lut_expr_FU_60_i0_fu_addFloat64Sigs_428528_430091;
  wire out_lut_expr_FU_61_i0_fu_addFloat64Sigs_428528_430094;
  wire out_lut_expr_FU_63_i0_fu_addFloat64Sigs_428528_430068;
  wire out_lut_expr_FU_64_i0_fu_addFloat64Sigs_428528_430074;
  wire out_lut_expr_FU_65_i0_fu_addFloat64Sigs_428528_430742;
  wire out_lut_expr_FU_66_i0_fu_addFloat64Sigs_428528_430121;
  wire out_lut_expr_FU_68_i0_fu_addFloat64Sigs_428528_430006;
  wire out_lut_expr_FU_96_i0_fu_addFloat64Sigs_428528_430757;
  wire out_lut_expr_FU_97_i0_fu_addFloat64Sigs_428528_430760;
  wire out_lut_expr_FU_98_i0_fu_addFloat64Sigs_428528_430763;
  wire out_lut_expr_FU_99_i0_fu_addFloat64Sigs_428528_430791;
  wire [2:0] out_multi_read_cond_FU_100_i0_fu_addFloat64Sigs_428528_430767;
  wire [1:0] out_multi_read_cond_FU_70_i0_fu_addFloat64Sigs_428528_430088;
  wire [2:0] out_multi_read_cond_FU_73_i0_fu_addFloat64Sigs_428528_430065;
  wire [1:0] out_multi_read_cond_FU_89_i0_fu_addFloat64Sigs_428528_430078;
  wire out_read_cond_FU_67_i0_fu_addFloat64Sigs_428528_428625;
  wire out_read_cond_FU_76_i0_fu_addFloat64Sigs_428528_429170;
  wire [61:0] out_reg_0_reg_0;
  wire [61:0] out_reg_10_reg_10;
  wire out_reg_11_reg_11;
  wire [10:0] out_reg_12_reg_12;
  wire [53:0] out_reg_13_reg_13;
  wire [51:0] out_reg_14_reg_14;
  wire [51:0] out_reg_15_reg_15;
  wire [63:0] out_reg_16_reg_16;
  wire [63:0] out_reg_17_reg_17;
  wire out_reg_18_reg_18;
  wire out_reg_19_reg_19;
  wire [63:0] out_reg_1_reg_1;
  wire out_reg_20_reg_20;
  wire out_reg_21_reg_21;
  wire out_reg_22_reg_22;
  wire [63:0] out_reg_23_reg_23;
  wire [31:0] out_reg_24_reg_24;
  wire [31:0] out_reg_25_reg_25;
  wire [5:0] out_reg_26_reg_26;
  wire out_reg_27_reg_27;
  wire [31:0] out_reg_28_reg_28;
  wire out_reg_29_reg_29;
  wire [10:0] out_reg_2_reg_2;
  wire [5:0] out_reg_30_reg_30;
  wire [31:0] out_reg_31_reg_31;
  wire [60:0] out_reg_32_reg_32;
  wire out_reg_33_reg_33;
  wire out_reg_34_reg_34;
  wire [61:0] out_reg_35_reg_35;
  wire [63:0] out_reg_36_reg_36;
  wire out_reg_37_reg_37;
  wire out_reg_38_reg_38;
  wire [31:0] out_reg_39_reg_39;
  wire [10:0] out_reg_3_reg_3;
  wire [5:0] out_reg_40_reg_40;
  wire [31:0] out_reg_41_reg_41;
  wire out_reg_42_reg_42;
  wire [61:0] out_reg_43_reg_43;
  wire [5:0] out_reg_44_reg_44;
  wire out_reg_45_reg_45;
  wire [63:0] out_reg_46_reg_46;
  wire [31:0] out_reg_47_reg_47;
  wire [9:0] out_reg_48_reg_48;
  wire [62:0] out_reg_49_reg_49;
  wire [31:0] out_reg_4_reg_4;
  wire [9:0] out_reg_50_reg_50;
  wire [31:0] out_reg_51_reg_51;
  wire [11:0] out_reg_52_reg_52;
  wire [63:0] out_reg_53_reg_53;
  wire [9:0] out_reg_54_reg_54;
  wire [31:0] out_reg_55_reg_55;
  wire out_reg_5_reg_5;
  wire [63:0] out_reg_6_reg_6;
  wire [63:0] out_reg_7_reg_7;
  wire [63:0] out_reg_8_reg_8;
  wire out_reg_9_reg_9;
  wire signed [0:0] out_rshift_expr_FU_32_0_32_117_i0_fu_addFloat64Sigs_428528_429355;
  wire [10:0] out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619;
  wire [10:0] out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622;
  wire [11:0] out_ui_bit_and_expr_FU_16_0_16_119_i0_fu_addFloat64Sigs_428528_428887;
  wire [11:0] out_ui_bit_and_expr_FU_16_0_16_119_i1_fu_addFloat64Sigs_428528_428911;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_120_i0_fu_addFloat64Sigs_428528_429118;
  wire [9:0] out_ui_bit_and_expr_FU_16_0_16_120_i1_fu_addFloat64Sigs_428528_429123;
  wire [15:0] out_ui_bit_and_expr_FU_16_0_16_121_i0_fu_addFloat64Sigs_428528_429207;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_122_i0_fu_addFloat64Sigs_428528_429093;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_123_i0_fu_addFloat64Sigs_428528_428559;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_123_i1_fu_addFloat64Sigs_428528_428573;
  wire [51:0] out_ui_bit_and_expr_FU_64_0_64_123_i2_fu_addFloat64Sigs_428528_429833;
  wire [50:0] out_ui_bit_and_expr_FU_64_0_64_124_i0_fu_addFloat64Sigs_428528_428892;
  wire [50:0] out_ui_bit_and_expr_FU_64_0_64_124_i1_fu_addFloat64Sigs_428528_428916;
  wire [53:0] out_ui_bit_and_expr_FU_64_64_64_125_i0_fu_addFloat64Sigs_428528_428941;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_126_i0_fu_addFloat64Sigs_428528_429028;
  wire [5:0] out_ui_bit_and_expr_FU_8_0_8_126_i1_fu_addFloat64Sigs_428528_429076;
  wire [63:0] out_ui_bit_ior_concat_expr_FU_127_i0_fu_addFloat64Sigs_428528_428933;
  wire [63:0] out_ui_bit_ior_expr_FU_0_64_64_128_i0_fu_addFloat64Sigs_428528_428598;
  wire [63:0] out_ui_bit_ior_expr_FU_0_64_64_129_i0_fu_addFloat64Sigs_428528_428937;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_130_i0_fu_addFloat64Sigs_428528_428688;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_130_i1_fu_addFloat64Sigs_428528_428735;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_130_i2_fu_addFloat64Sigs_428528_428747;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_131_i0_fu_addFloat64Sigs_428528_428699;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_addFloat64Sigs_428528_428712;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_addFloat64Sigs_428528_428719;
  wire [62:0] out_ui_bit_ior_expr_FU_64_0_64_134_i0_fu_addFloat64Sigs_428528_428550;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_135_i0_fu_addFloat64Sigs_428528_428867;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_135_i1_fu_addFloat64Sigs_428528_428925;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_136_i0_fu_addFloat64Sigs_428528_428894;
  wire [63:0] out_ui_bit_ior_expr_FU_64_0_64_136_i1_fu_addFloat64Sigs_428528_428923;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_137_i0_fu_addFloat64Sigs_428528_428987;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_137_i1_fu_addFloat64Sigs_428528_429039;
  wire [61:0] out_ui_bit_ior_expr_FU_64_0_64_137_i2_fu_addFloat64Sigs_428528_429054;
  wire [60:0] out_ui_bit_ior_expr_FU_64_64_64_138_i0_fu_addFloat64Sigs_428528_428581;
  wire [60:0] out_ui_bit_ior_expr_FU_64_64_64_138_i1_fu_addFloat64Sigs_428528_428995;
  wire [61:0] out_ui_bit_ior_expr_FU_64_64_64_138_i2_fu_addFloat64Sigs_428528_429044;
  wire [62:0] out_ui_bit_ior_expr_FU_64_64_64_138_i3_fu_addFloat64Sigs_428528_429087;
  wire [31:0] out_ui_bit_xor_expr_FU_32_0_32_139_i0_fu_addFloat64Sigs_428528_429101;
  wire [11:0] out_ui_cond_expr_FU_16_16_16_16_140_i0_fu_addFloat64Sigs_428528_429133;
  wire [11:0] out_ui_cond_expr_FU_16_16_16_16_140_i1_fu_addFloat64Sigs_428528_430797;
  wire [31:0] out_ui_cond_expr_FU_32_32_32_32_141_i0_fu_addFloat64Sigs_428528_429957;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875;
  wire [60:0] out_ui_cond_expr_FU_64_64_64_64_142_i10_fu_addFloat64Sigs_428528_430112;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i11_fu_addFloat64Sigs_428528_430124;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i12_fu_addFloat64Sigs_428528_430800;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i1_fu_addFloat64Sigs_428528_428896;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i2_fu_addFloat64Sigs_428528_428967;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_142_i3_fu_addFloat64Sigs_428528_429036;
  wire [60:0] out_ui_cond_expr_FU_64_64_64_64_142_i4_fu_addFloat64Sigs_428528_429946;
  wire [52:0] out_ui_cond_expr_FU_64_64_64_64_142_i5_fu_addFloat64Sigs_428528_429960;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i6_fu_addFloat64Sigs_428528_429968;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i7_fu_addFloat64Sigs_428528_429979;
  wire [63:0] out_ui_cond_expr_FU_64_64_64_64_142_i8_fu_addFloat64Sigs_428528_429990;
  wire [61:0] out_ui_cond_expr_FU_64_64_64_64_142_i9_fu_addFloat64Sigs_428528_430103;
  wire out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274;
  wire out_ui_eq_expr_FU_16_0_16_143_i1_fu_addFloat64Sigs_428528_429375;
  wire out_ui_eq_expr_FU_16_0_16_144_i0_fu_addFloat64Sigs_428528_429277;
  wire out_ui_eq_expr_FU_16_0_16_144_i1_fu_addFloat64Sigs_428528_429302;
  wire out_ui_eq_expr_FU_16_0_16_144_i2_fu_addFloat64Sigs_428528_429478;
  wire out_ui_eq_expr_FU_16_0_16_144_i3_fu_addFloat64Sigs_428528_429510;
  wire out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434;
  wire out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440;
  wire out_ui_eq_expr_FU_16_0_16_146_i0_fu_addFloat64Sigs_428528_429513;
  wire out_ui_eq_expr_FU_32_0_32_147_i0_fu_addFloat64Sigs_428528_429341;
  wire out_ui_eq_expr_FU_32_0_32_147_i1_fu_addFloat64Sigs_428528_429387;
  wire out_ui_eq_expr_FU_32_0_32_148_i0_fu_addFloat64Sigs_428528_429495;
  wire out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279;
  wire out_ui_eq_expr_FU_64_0_64_149_i1_fu_addFloat64Sigs_428528_429299;
  wire out_ui_eq_expr_FU_64_0_64_149_i2_fu_addFloat64Sigs_428528_429378;
  wire out_ui_eq_expr_FU_64_0_64_150_i0_fu_addFloat64Sigs_428528_429523;
  wire out_ui_extract_bit_expr_FU_10_i0_fu_addFloat64Sigs_428528_430517;
  wire out_ui_extract_bit_expr_FU_11_i0_fu_addFloat64Sigs_428528_430521;
  wire out_ui_extract_bit_expr_FU_12_i0_fu_addFloat64Sigs_428528_430525;
  wire out_ui_extract_bit_expr_FU_13_i0_fu_addFloat64Sigs_428528_430529;
  wire out_ui_extract_bit_expr_FU_14_i0_fu_addFloat64Sigs_428528_430533;
  wire out_ui_extract_bit_expr_FU_15_i0_fu_addFloat64Sigs_428528_430537;
  wire out_ui_extract_bit_expr_FU_16_i0_fu_addFloat64Sigs_428528_430541;
  wire out_ui_extract_bit_expr_FU_17_i0_fu_addFloat64Sigs_428528_430545;
  wire out_ui_extract_bit_expr_FU_18_i0_fu_addFloat64Sigs_428528_430549;
  wire out_ui_extract_bit_expr_FU_19_i0_fu_addFloat64Sigs_428528_430553;
  wire out_ui_extract_bit_expr_FU_20_i0_fu_addFloat64Sigs_428528_430557;
  wire out_ui_extract_bit_expr_FU_21_i0_fu_addFloat64Sigs_428528_430561;
  wire out_ui_extract_bit_expr_FU_22_i0_fu_addFloat64Sigs_428528_430565;
  wire out_ui_extract_bit_expr_FU_23_i0_fu_addFloat64Sigs_428528_430569;
  wire out_ui_extract_bit_expr_FU_24_i0_fu_addFloat64Sigs_428528_430573;
  wire out_ui_extract_bit_expr_FU_25_i0_fu_addFloat64Sigs_428528_430577;
  wire out_ui_extract_bit_expr_FU_26_i0_fu_addFloat64Sigs_428528_430581;
  wire out_ui_extract_bit_expr_FU_27_i0_fu_addFloat64Sigs_428528_430585;
  wire out_ui_extract_bit_expr_FU_28_i0_fu_addFloat64Sigs_428528_430589;
  wire out_ui_extract_bit_expr_FU_29_i0_fu_addFloat64Sigs_428528_430593;
  wire out_ui_extract_bit_expr_FU_30_i0_fu_addFloat64Sigs_428528_430597;
  wire out_ui_extract_bit_expr_FU_31_i0_fu_addFloat64Sigs_428528_430601;
  wire out_ui_extract_bit_expr_FU_32_i0_fu_addFloat64Sigs_428528_430605;
  wire out_ui_extract_bit_expr_FU_33_i0_fu_addFloat64Sigs_428528_430609;
  wire out_ui_extract_bit_expr_FU_34_i0_fu_addFloat64Sigs_428528_430613;
  wire out_ui_extract_bit_expr_FU_35_i0_fu_addFloat64Sigs_428528_430617;
  wire out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621;
  wire out_ui_extract_bit_expr_FU_5_i0_fu_addFloat64Sigs_428528_430497;
  wire out_ui_extract_bit_expr_FU_6_i0_fu_addFloat64Sigs_428528_430501;
  wire out_ui_extract_bit_expr_FU_7_i0_fu_addFloat64Sigs_428528_430505;
  wire out_ui_extract_bit_expr_FU_8_i0_fu_addFloat64Sigs_428528_430509;
  wire out_ui_extract_bit_expr_FU_93_i0_fu_addFloat64Sigs_428528_430678;
  wire out_ui_extract_bit_expr_FU_95_i0_fu_addFloat64Sigs_428528_430703;
  wire out_ui_extract_bit_expr_FU_9_i0_fu_addFloat64Sigs_428528_430513;
  wire out_ui_gt_expr_FU_16_0_16_151_i0_fu_addFloat64Sigs_428528_429469;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_152_i0_fu_addFloat64Sigs_428528_428563;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_152_i1_fu_addFloat64Sigs_428528_428576;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_153_i0_fu_addFloat64Sigs_428528_428597;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_153_i1_fu_addFloat64Sigs_428528_428870;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_153_i2_fu_addFloat64Sigs_428528_428928;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_153_i3_fu_addFloat64Sigs_428528_429128;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_154_i0_fu_addFloat64Sigs_428528_428921;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_154_i1_fu_addFloat64Sigs_428528_428979;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_155_i0_fu_addFloat64Sigs_428528_429140;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_156_i1_fu_addFloat64Sigs_428528_429642;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650;
  wire [60:0] out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_156_i4_fu_addFloat64Sigs_428528_429723;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_156_i5_fu_addFloat64Sigs_428528_429807;
  wire [61:0] out_ui_lshift_expr_FU_64_0_64_156_i6_fu_addFloat64Sigs_428528_430041;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_157_i0_fu_addFloat64Sigs_428528_429762;
  wire [62:0] out_ui_lshift_expr_FU_64_0_64_157_i1_fu_addFloat64Sigs_428528_429772;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_158_i0_fu_addFloat64Sigs_428528_429819;
  wire [63:0] out_ui_lshift_expr_FU_64_0_64_158_i1_fu_addFloat64Sigs_428528_429830;
  wire [63:0] out_ui_lshift_expr_FU_64_64_64_159_i0_ui_lshift_expr_FU_64_64_64_159_i0;
  wire out_ui_lt_expr_FU_32_0_32_160_i0_fu_addFloat64Sigs_428528_429344;
  wire out_ui_lt_expr_FU_32_0_32_160_i1_fu_addFloat64Sigs_428528_429425;
  wire out_ui_lt_expr_FU_64_0_64_161_i0_fu_addFloat64Sigs_428528_429460;
  wire [31:0] out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623;
  wire out_ui_ne_expr_FU_64_0_64_163_i0_fu_addFloat64Sigs_428528_429369;
  wire out_ui_ne_expr_FU_64_0_64_163_i1_fu_addFloat64Sigs_428528_429428;
  wire out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437;
  wire out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443;
  wire out_ui_ne_expr_FU_64_0_64_164_i0_fu_addFloat64Sigs_428528_429372;
  wire out_ui_ne_expr_FU_64_0_64_164_i1_fu_addFloat64Sigs_428528_429431;
  wire [31:0] out_ui_negate_expr_FU_32_32_165_i0_fu_addFloat64Sigs_428528_429005;
  wire [5:0] out_ui_negate_expr_FU_8_8_166_i0_fu_addFloat64Sigs_428528_429079;
  wire [11:0] out_ui_plus_expr_FU_16_16_16_167_i0_fu_addFloat64Sigs_428528_429827;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_168_i0_fu_addFloat64Sigs_428528_429061;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_169_i0_fu_addFloat64Sigs_428528_429008;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_169_i1_fu_addFloat64Sigs_428528_429152;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_170_i0_fu_addFloat64Sigs_428528_429790;
  wire [54:0] out_ui_plus_expr_FU_64_0_64_170_i1_fu_addFloat64Sigs_428528_429804;
  wire [62:0] out_ui_plus_expr_FU_64_64_64_171_i0_fu_addFloat64Sigs_428528_428982;
  wire [53:0] out_ui_plus_expr_FU_64_64_64_171_i1_fu_addFloat64Sigs_428528_429623;
  wire [52:0] out_ui_plus_expr_FU_64_64_64_171_i2_fu_addFloat64Sigs_428528_429638;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_172_i0_fu_addFloat64Sigs_428528_428595;
  wire [10:0] out_ui_rshift_expr_FU_64_0_64_173_i0_fu_addFloat64Sigs_428528_428617;
  wire [10:0] out_ui_rshift_expr_FU_64_0_64_173_i1_fu_addFloat64Sigs_428528_428620;
  wire [53:0] out_ui_rshift_expr_FU_64_0_64_174_i0_fu_addFloat64Sigs_428528_428946;
  wire [62:0] out_ui_rshift_expr_FU_64_0_64_175_i0_fu_addFloat64Sigs_428528_429091;
  wire [53:0] out_ui_rshift_expr_FU_64_0_64_176_i0_fu_addFloat64Sigs_428528_429616;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_176_i10_fu_addFloat64Sigs_428528_429802;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_176_i11_fu_addFloat64Sigs_428528_430037;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_176_i1_fu_addFloat64Sigs_428528_429630;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_176_i2_fu_addFloat64Sigs_428528_429633;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_176_i3_fu_addFloat64Sigs_428528_429636;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_176_i4_fu_addFloat64Sigs_428528_429646;
  wire [51:0] out_ui_rshift_expr_FU_64_0_64_176_i5_fu_addFloat64Sigs_428528_429653;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_176_i6_fu_addFloat64Sigs_428528_429706;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_176_i7_fu_addFloat64Sigs_428528_429719;
  wire [52:0] out_ui_rshift_expr_FU_64_0_64_176_i8_fu_addFloat64Sigs_428528_429755;
  wire [54:0] out_ui_rshift_expr_FU_64_0_64_176_i9_fu_addFloat64Sigs_428528_429786;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_177_i0_fu_addFloat64Sigs_428528_429758;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_177_i1_fu_addFloat64Sigs_428528_429765;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_177_i2_fu_addFloat64Sigs_428528_429768;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_177_i3_fu_addFloat64Sigs_428528_429775;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_178_i0_fu_addFloat64Sigs_428528_429815;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_178_i1_fu_addFloat64Sigs_428528_429822;
  wire [11:0] out_ui_rshift_expr_FU_64_0_64_178_i2_fu_addFloat64Sigs_428528_429825;
  wire [61:0] out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [63:0] out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [61:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_5;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_6;
  wire [63:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_7;
  wire [9:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_8;
  wire [31:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_9;
  wire [11:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_10;
  wire [11:0] out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_11;
  
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .in1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_5),
    .in2(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .in1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_9),
    .in2(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 (.out1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .sel(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .in1(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .in2(out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_190_reg_0_0_0_0 (.out1(out_MUX_190_reg_0_0_0_0),
    .sel(selector_MUX_190_reg_0_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i9_fu_addFloat64Sigs_428528_430103),
    .in2(out_conv_out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657_61_62));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_190_reg_0_0_0_1 (.out1(out_MUX_190_reg_0_0_0_1),
    .sel(selector_MUX_190_reg_0_0_0_1),
    .in1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_4),
    .in2(out_MUX_190_reg_0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) MUX_202_reg_2_0_0_0 (.out1(out_MUX_202_reg_2_0_0_0),
    .sel(selector_MUX_202_reg_2_0_0_0),
    .in1(out_reg_3_reg_3),
    .in2(out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619));
  MUX_GATE #(.BITSIZE_in1(61),
    .BITSIZE_in2(61),
    .BITSIZE_out1(61)) MUX_216_reg_32_0_0_0 (.out1(out_MUX_216_reg_32_0_0_0),
    .sel(selector_MUX_216_reg_32_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i10_fu_addFloat64Sigs_428528_430112),
    .in2(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_231_reg_46_0_0_0 (.out1(out_MUX_231_reg_46_0_0_0),
    .sel(selector_MUX_231_reg_46_0_0_0),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i2_fu_addFloat64Sigs_428528_428967),
    .in2(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_231_reg_46_0_0_1 (.out1(out_MUX_231_reg_46_0_0_1),
    .sel(selector_MUX_231_reg_46_0_0_1),
    .in1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_7),
    .in2(out_MUX_231_reg_46_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_232_reg_47_0_0_0 (.out1(out_MUX_232_reg_47_0_0_0),
    .sel(selector_MUX_232_reg_47_0_0_0),
    .in1(out_ui_plus_expr_FU_32_32_32_169_i1_fu_addFloat64Sigs_428528_429152),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) MUX_233_reg_48_0_0_0 (.out1(out_MUX_233_reg_48_0_0_0),
    .sel(selector_MUX_233_reg_48_0_0_0),
    .in1(out_reg_50_reg_50),
    .in2(out_ui_bit_and_expr_FU_16_0_16_120_i1_fu_addFloat64Sigs_428528_429123));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_237_reg_51_0_0_0 (.out1(out_MUX_237_reg_51_0_0_0),
    .sel(selector_MUX_237_reg_51_0_0_0),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_addFloat64Sigs_428528_428719));
  MUX_GATE #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) MUX_238_reg_52_0_0_0 (.out1(out_MUX_238_reg_52_0_0_0),
    .sel(selector_MUX_238_reg_52_0_0_0),
    .in1(out_ui_cond_expr_FU_16_16_16_16_140_i1_fu_addFloat64Sigs_428528_430797),
    .in2(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_10));
  MUX_GATE #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) MUX_238_reg_52_0_0_1 (.out1(out_MUX_238_reg_52_0_0_1),
    .sel(selector_MUX_238_reg_52_0_0_1),
    .in1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_11),
    .in2(out_MUX_238_reg_52_0_0_0));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_239_reg_53_0_0_0 (.out1(out_MUX_239_reg_53_0_0_0),
    .sel(selector_MUX_239_reg_53_0_0_0),
    .in1(out_reg_46_reg_46),
    .in2(out_ui_cond_expr_FU_64_64_64_64_142_i12_fu_addFloat64Sigs_428528_430800));
  MUX_GATE #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) MUX_240_reg_54_0_0_0 (.out1(out_MUX_240_reg_54_0_0_0),
    .sel(selector_MUX_240_reg_54_0_0_0),
    .in1(out_reg_48_reg_48),
    .in2(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_8));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_49_gimple_return_FU_71_i0_0_0_0 (.out1(out_MUX_49_gimple_return_FU_71_i0_0_0_0),
    .sel(selector_MUX_49_gimple_return_FU_71_i0_0_0_0),
    .in1(out_reg_7_reg_7),
    .in2(out_reg_6_reg_6));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_49_gimple_return_FU_71_i0_0_0_1 (.out1(out_MUX_49_gimple_return_FU_71_i0_0_0_1),
    .sel(selector_MUX_49_gimple_return_FU_71_i0_0_0_1),
    .in1(out_reg_36_reg_36),
    .in2(out_reg_23_reg_23));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_49_gimple_return_FU_71_i0_0_0_2 (.out1(out_MUX_49_gimple_return_FU_71_i0_0_0_2),
    .sel(selector_MUX_49_gimple_return_FU_71_i0_0_0_2),
    .in1(out_reg_17_reg_17),
    .in2(out_ui_bit_ior_concat_expr_FU_127_i0_fu_addFloat64Sigs_428528_428933));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_49_gimple_return_FU_71_i0_0_1_0 (.out1(out_MUX_49_gimple_return_FU_71_i0_0_1_0),
    .sel(selector_MUX_49_gimple_return_FU_71_i0_0_1_0),
    .in1(out_MUX_49_gimple_return_FU_71_i0_0_0_0),
    .in2(out_MUX_49_gimple_return_FU_71_i0_0_0_1));
  MUX_GATE #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) MUX_49_gimple_return_FU_71_i0_0_1_1 (.out1(out_MUX_49_gimple_return_FU_71_i0_0_1_1),
    .sel(selector_MUX_49_gimple_return_FU_71_i0_0_1_1),
    .in1(out_MUX_49_gimple_return_FU_71_i0_0_0_2),
    .in2(out_MUX_49_gimple_return_FU_71_i0_0_1_0));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0 (.out1(out_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0),
    .sel(selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0),
    .in1(out_reg_35_reg_35),
    .in2(out_reg_10_reg_10));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0 (.out1(out_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0),
    .sel(selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0),
    .in1(out_reg_44_reg_44),
    .in2(out_reg_26_reg_26));
  MUX_GATE #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0 (.out1(out_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0),
    .sel(selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0),
    .in1(out_reg_35_reg_35),
    .in2(out_reg_10_reg_10));
  MUX_GATE #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0 (.out1(out_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0),
    .sel(selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0),
    .in1(out_reg_40_reg_40),
    .in2(out_reg_30_reg_30));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_reg_2_reg_2_11_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_39_reg_39));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) UUdata_converter_FU_uu_conv_10 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_10),
    .in1(out_conv_out_const_0_1_12));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) UUdata_converter_FU_uu_conv_11 (.out1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_11),
    .in1(out_conv_out_reg_47_reg_47_32_12));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_10_UUdata_converter_FU_uu_conv_2),
    .in1(out_conv_out_reg_49_reg_49_63_64));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_11_UUdata_converter_FU_uu_conv_3),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_addFloat64Sigs_428528_428712));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_0_reg_0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_28_reg_28));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_6),
    .in1(out_reg_24_reg_24));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_7),
    .in1(out_conv_out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626_63_64));
  UUdata_converter_FU #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_8),
    .in1(out_conv_out_const_0_1_10));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_9 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_9),
    .in1(out_reg_55_reg_55));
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
    .MEMORY_INIT_file("array_ref_428685.mem"),
    .n_elements(1),
    .data_size(32),
    .address_space_begin(MEM_var_428685_428528),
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
    .PORTSIZE_proxy_out1(4)) array_428685_0 (.out1({null_out_signal_array_428685_0_out1_3,
      null_out_signal_array_428685_0_out1_2,
      null_out_signal_array_428685_0_out1_1,
      out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0}),
    .Sout_Rdata_ram({null_out_signal_array_428685_0_Sout_Rdata_ram_3,
      null_out_signal_array_428685_0_Sout_Rdata_ram_2,
      null_out_signal_array_428685_0_Sout_Rdata_ram_1,
      null_out_signal_array_428685_0_Sout_Rdata_ram_0}),
    .Sout_DataRdy({null_out_signal_array_428685_0_Sout_DataRdy_3,
      null_out_signal_array_428685_0_Sout_DataRdy_2,
      null_out_signal_array_428685_0_Sout_DataRdy_1,
      null_out_signal_array_428685_0_Sout_DataRdy_0}),
    .proxy_out1({null_out_signal_array_428685_0_proxy_out1_3,
      null_out_signal_array_428685_0_proxy_out1_2,
      null_out_signal_array_428685_0_proxy_out1_1,
      null_out_signal_array_428685_0_proxy_out1_0}),
    .clock(clock),
    .reset(reset),
    .in1({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      out_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0}),
    .in2r({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_12_reg_12}),
    .in2w({11'b00000000000,
      11'b00000000000,
      11'b00000000000,
      out_reg_12_reg_12}),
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
      out_const_3}),
    .in4w({1'b0,
      1'b0,
      1'b0,
      out_const_3}),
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
  constant_value #(.BITSIZE_out1(33),
    .value(33'b100000000000000000000000000000000)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(52),
    .value(52'b1000000000000000000000000000000000000000000000000000)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(62),
    .value(62'b10000000000000000000000000000000000000000000000000000000000000)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b100000000000000000000000000000000000000000000000000000000000000)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10001)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10010)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10011)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b011111111101)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10100)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10101)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(22),
    .value(22'b1010100000000000000000)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(54),
    .value(54'b101010000000000000000000000000000000000000000000000000)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(55),
    .value(55'b1010101000000000000000000000000010000000000000000000000)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b101010100000000000000000000000001010101000101010000000000000000)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(16),
    .value(16'b1010101010000000)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1010101010100000101010101000000)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10110)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10111)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(11),
    .value(MEM_var_428685_428528)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1100)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11000)) const_35 (.out1(out_const_35));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11001)) const_36 (.out1(out_const_36));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110011)) const_37 (.out1(out_const_37));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1101)) const_38 (.out1(out_const_38));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11010)) const_39 (.out1(out_const_39));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110100)) const_40 (.out1(out_const_40));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11011)) const_41 (.out1(out_const_41));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b110110)) const_42 (.out1(out_const_42));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_43 (.out1(out_const_43));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1110)) const_44 (.out1(out_const_44));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11100)) const_45 (.out1(out_const_45));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11101)) const_46 (.out1(out_const_46));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11101110111)) const_47 (.out1(out_const_47));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_48 (.out1(out_const_48));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11110)) const_49 (.out1(out_const_49));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(16),
    .value(16'b1111000011110010)) const_50 (.out1(out_const_50));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_51 (.out1(out_const_51));
  constant_value #(.BITSIZE_out1(8),
    .value(8'b11111000)) const_52 (.out1(out_const_52));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111000100010000000000000000000)) const_53 (.out1(out_const_53));
  constant_value #(.BITSIZE_out1(6),
    .value(6'b111111)) const_54 (.out1(out_const_54));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111100)) const_55 (.out1(out_const_55));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111101)) const_56 (.out1(out_const_56));
  constant_value #(.BITSIZE_out1(10),
    .value(10'b1111111111)) const_57 (.out1(out_const_57));
  constant_value #(.BITSIZE_out1(11),
    .value(11'b11111111111)) const_58 (.out1(out_const_58));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b111111111110)) const_59 (.out1(out_const_59));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(63),
    .value(63'b111111111110000000000000000000000000000000000000000000000000000)) const_60 (.out1(out_const_60));
  constant_value #(.BITSIZE_out1(64),
    .value(64'b1111111111100000000000000000000000000000000000000000000000000001)) const_61 (.out1(out_const_61));
  constant_value #(.BITSIZE_out1(12),
    .value(12'b111111111111)) const_62 (.out1(out_const_62));
  constant_value #(.BITSIZE_out1(16),
    .value(16'b1111111111111111)) const_63 (.out1(out_const_63));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111111)) const_64 (.out1(out_const_64));
  constant_value #(.BITSIZE_out1(51),
    .value(51'b111111111111111111111111111111111111111111111111111)) const_65 (.out1(out_const_65));
  constant_value #(.BITSIZE_out1(52),
    .value(52'b1111111111111111111111111111111111111111111111111111)) const_66 (.out1(out_const_66));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b1000000)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(10),
    .value(10'b1000000000)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) conv_in_port_zSign_32_1 (.out1(out_conv_in_port_zSign_32_1),
    .in1(in_port_zSign));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(10)) conv_out_const_0_1_10 (.out1(out_conv_out_const_0_1_10),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(12)) conv_out_const_0_1_12 (.out1(out_conv_out_const_0_1_12),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_1_7_6 (.out1(out_conv_out_const_1_7_6),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_const_31_11_32 (.out1(out_conv_out_const_31_11_32),
    .in1(out_const_31));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(32)) conv_out_reg_2_reg_2_11_32 (.out1(out_conv_out_reg_2_reg_2_11_32),
    .in1(out_reg_2_reg_2));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(12)) conv_out_reg_47_reg_47_32_12 (.out1(out_conv_out_reg_47_reg_47_32_12),
    .in1(out_reg_47_reg_47));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(64)) conv_out_reg_49_reg_49_63_64 (.out1(out_conv_out_reg_49_reg_49_63_64),
    .in1(out_reg_49_reg_49));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(64)) conv_out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626_63_64 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626_63_64),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626));
  UUdata_converter_FU #(.BITSIZE_in1(61),
    .BITSIZE_out1(62)) conv_out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657_61_62 (.out1(out_conv_out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657_61_62),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657));
  UUdata_converter_FU #(.BITSIZE_in1(62),
    .BITSIZE_out1(61)) conv_out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0_62_61 (.out1(out_conv_out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0_62_61),
    .in1(out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(63),
    .BITSIZE_out1(63)) fu_addFloat64Sigs_428528_428550 (.out1(out_ui_bit_ior_expr_FU_64_0_64_134_i0_fu_addFloat64Sigs_428528_428550),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650),
    .in2(out_const_13));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_addFloat64Sigs_428528_428559 (.out1(out_ui_bit_and_expr_FU_64_0_64_123_i0_fu_addFloat64Sigs_428528_428559),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i4_fu_addFloat64Sigs_428528_429646),
    .in2(out_const_66));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428563 (.out1(out_ui_lshift_expr_FU_64_0_64_152_i0_fu_addFloat64Sigs_428528_428563),
    .in1(in_port_a),
    .in2(out_const_15));
  ui_bit_and_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_addFloat64Sigs_428528_428573 (.out1(out_ui_bit_and_expr_FU_64_0_64_123_i1_fu_addFloat64Sigs_428528_428573),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i5_fu_addFloat64Sigs_428528_429653),
    .in2(out_const_66));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428576 (.out1(out_ui_lshift_expr_FU_64_0_64_152_i1_fu_addFloat64Sigs_428528_428576),
    .in1(in_port_b),
    .in2(out_const_15));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(61),
    .BITSIZE_out1(61)) fu_addFloat64Sigs_428528_428581 (.out1(out_ui_bit_ior_expr_FU_64_64_64_138_i0_fu_addFloat64Sigs_428528_428581),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657),
    .in2(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428595 (.out1(out_ui_rshift_expr_FU_64_0_64_172_i0_fu_addFloat64Sigs_428528_428595),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i1_fu_addFloat64Sigs_428528_429642),
    .in2(out_const_15));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428596 (.out1(out_UUdata_converter_FU_45_i0_fu_addFloat64Sigs_428528_428596),
    .in1(out_conv_in_port_zSign_32_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428597 (.out1(out_ui_lshift_expr_FU_64_0_64_153_i0_fu_addFloat64Sigs_428528_428597),
    .in1(out_UUdata_converter_FU_45_i0_fu_addFloat64Sigs_428528_428596),
    .in2(out_const_54));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428598 (.out1(out_ui_bit_ior_expr_FU_0_64_64_128_i0_fu_addFloat64Sigs_428528_428598),
    .in1(out_ui_rshift_expr_FU_64_0_64_172_i0_fu_addFloat64Sigs_428528_428595),
    .in2(out_reg_1_reg_1));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(11),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428617 (.out1(out_ui_rshift_expr_FU_64_0_64_173_i0_fu_addFloat64Sigs_428528_428617),
    .in1(in_port_a),
    .in2(out_const_40));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) fu_addFloat64Sigs_428528_428618 (.out1(out_UUdata_converter_FU_3_i0_fu_addFloat64Sigs_428528_428618),
    .in1(out_ui_rshift_expr_FU_64_0_64_173_i0_fu_addFloat64Sigs_428528_428617));
  ui_bit_and_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) fu_addFloat64Sigs_428528_428619 (.out1(out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619),
    .in1(out_UUdata_converter_FU_3_i0_fu_addFloat64Sigs_428528_428618),
    .in2(out_const_58));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(11),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428620 (.out1(out_ui_rshift_expr_FU_64_0_64_173_i1_fu_addFloat64Sigs_428528_428620),
    .in1(in_port_b),
    .in2(out_const_40));
  UUdata_converter_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) fu_addFloat64Sigs_428528_428621 (.out1(out_UUdata_converter_FU_4_i0_fu_addFloat64Sigs_428528_428621),
    .in1(out_ui_rshift_expr_FU_64_0_64_173_i1_fu_addFloat64Sigs_428528_428620));
  ui_bit_and_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(11)) fu_addFloat64Sigs_428528_428622 (.out1(out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622),
    .in1(out_UUdata_converter_FU_4_i0_fu_addFloat64Sigs_428528_428621),
    .in2(out_const_58));
  ui_minus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428623 (.out1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619),
    .in2(out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428624 (.out1(out_UUdata_converter_FU_44_i0_fu_addFloat64Sigs_428528_428624),
    .in1(out_lut_expr_FU_43_i0_fu_addFloat64Sigs_428528_429287));
  read_cond_FU #(.BITSIZE_in1(1)) fu_addFloat64Sigs_428528_428625 (.out1(out_read_cond_FU_67_i0_fu_addFloat64Sigs_428528_428625),
    .in1(out_UUdata_converter_FU_44_i0_fu_addFloat64Sigs_428528_428624));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428655 (.out1(out_UUdata_converter_FU_62_i0_fu_addFloat64Sigs_428528_428655),
    .in1(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428688 (.out1(out_ui_bit_ior_expr_FU_32_0_32_130_i0_fu_addFloat64Sigs_428528_428688),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_const_7));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428699 (.out1(out_ui_bit_ior_expr_FU_32_0_32_131_i0_fu_addFloat64Sigs_428528_428699),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_const_15));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428712 (.out1(out_ui_bit_ior_expr_FU_32_0_32_132_i0_fu_addFloat64Sigs_428528_428712),
    .in1(out_reg_51_reg_51),
    .in2(out_const_3));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428719 (.out1(out_ui_bit_ior_expr_FU_32_0_32_133_i0_fu_addFloat64Sigs_428528_428719),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_const_5));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428735 (.out1(out_ui_bit_ior_expr_FU_32_0_32_130_i1_fu_addFloat64Sigs_428528_428735),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_const_7));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_428747 (.out1(out_ui_bit_ior_expr_FU_32_0_32_130_i2_fu_addFloat64Sigs_428528_428747),
    .in1(out_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_array_428685_0),
    .in2(out_const_7));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428867 (.out1(out_ui_bit_ior_expr_FU_64_0_64_135_i0_fu_addFloat64Sigs_428528_428867),
    .in1(out_ui_lshift_expr_FU_64_0_64_153_i1_fu_addFloat64Sigs_428528_428870),
    .in2(out_const_60));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428870 (.out1(out_ui_lshift_expr_FU_64_0_64_153_i1_fu_addFloat64Sigs_428528_428870),
    .in1(out_UUdata_converter_FU_53_i0_fu_addFloat64Sigs_428528_428873),
    .in2(out_const_54));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428873 (.out1(out_UUdata_converter_FU_53_i0_fu_addFloat64Sigs_428528_428873),
    .in1(out_conv_in_port_zSign_32_1));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428875 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875),
    .in1(out_lut_expr_FU_48_i0_fu_addFloat64Sigs_428528_429782),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_136_i0_fu_addFloat64Sigs_428528_428894),
    .in3(out_ui_cond_expr_FU_64_64_64_64_142_i1_fu_addFloat64Sigs_428528_428896));
  ui_bit_and_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_428887 (.out1(out_ui_bit_and_expr_FU_16_0_16_119_i0_fu_addFloat64Sigs_428528_428887),
    .in1(out_ui_rshift_expr_FU_64_0_64_177_i2_fu_addFloat64Sigs_428528_429768),
    .in2(out_const_62));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(51),
    .BITSIZE_out1(51)) fu_addFloat64Sigs_428528_428892 (.out1(out_ui_bit_and_expr_FU_64_0_64_124_i0_fu_addFloat64Sigs_428528_428892),
    .in1(in_port_b),
    .in2(out_const_65));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428894 (.out1(out_ui_bit_ior_expr_FU_64_0_64_136_i0_fu_addFloat64Sigs_428528_428894),
    .in1(in_port_b),
    .in2(out_const_11));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428896 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i1_fu_addFloat64Sigs_428528_428896),
    .in1(out_lut_expr_FU_47_i0_fu_addFloat64Sigs_428528_429464),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_136_i1_fu_addFloat64Sigs_428528_428923),
    .in3(out_ui_bit_ior_expr_FU_64_0_64_136_i0_fu_addFloat64Sigs_428528_428894));
  ui_bit_and_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_428911 (.out1(out_ui_bit_and_expr_FU_16_0_16_119_i1_fu_addFloat64Sigs_428528_428911),
    .in1(out_ui_rshift_expr_FU_64_0_64_177_i0_fu_addFloat64Sigs_428528_429758),
    .in2(out_const_62));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(51),
    .BITSIZE_out1(51)) fu_addFloat64Sigs_428528_428916 (.out1(out_ui_bit_and_expr_FU_64_0_64_124_i1_fu_addFloat64Sigs_428528_428916),
    .in1(in_port_a),
    .in2(out_const_65));
  ui_lshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428921 (.out1(out_ui_lshift_expr_FU_64_0_64_154_i0_fu_addFloat64Sigs_428528_428921),
    .in1(in_port_b),
    .in2(out_const_3));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428923 (.out1(out_ui_bit_ior_expr_FU_64_0_64_136_i1_fu_addFloat64Sigs_428528_428923),
    .in1(in_port_a),
    .in2(out_const_11));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(63),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428925 (.out1(out_ui_bit_ior_expr_FU_64_0_64_135_i1_fu_addFloat64Sigs_428528_428925),
    .in1(out_ui_lshift_expr_FU_64_0_64_153_i2_fu_addFloat64Sigs_428528_428928),
    .in2(out_const_60));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428928 (.out1(out_ui_lshift_expr_FU_64_0_64_153_i2_fu_addFloat64Sigs_428528_428928),
    .in1(out_UUdata_converter_FU_55_i0_fu_addFloat64Sigs_428528_428931),
    .in2(out_const_54));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428931 (.out1(out_UUdata_converter_FU_55_i0_fu_addFloat64Sigs_428528_428931),
    .in1(out_conv_in_port_zSign_32_1));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_in3(6),
    .BITSIZE_out1(64),
    .OFFSET_PARAMETER(52)) fu_addFloat64Sigs_428528_428933 (.out1(out_ui_bit_ior_concat_expr_FU_127_i0_fu_addFloat64Sigs_428528_428933),
    .in1(out_ui_lshift_expr_FU_64_0_64_158_i1_fu_addFloat64Sigs_428528_429830),
    .in2(out_ui_bit_and_expr_FU_64_0_64_123_i2_fu_addFloat64Sigs_428528_429833),
    .in3(out_const_40));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428937 (.out1(out_ui_bit_ior_expr_FU_0_64_64_129_i0_fu_addFloat64Sigs_428528_428937),
    .in1(out_ui_bit_and_expr_FU_64_64_64_125_i0_fu_addFloat64Sigs_428528_428941),
    .in2(out_reg_8_reg_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(54),
    .BITSIZE_out1(54)) fu_addFloat64Sigs_428528_428941 (.out1(out_ui_bit_and_expr_FU_64_64_64_125_i0_fu_addFloat64Sigs_428528_428941),
    .in1(out_ui_rshift_expr_FU_64_0_64_174_i0_fu_addFloat64Sigs_428528_428946),
    .in2(out_IUdata_converter_FU_108_i0_fu_addFloat64Sigs_428528_429521));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(54),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428946 (.out1(out_ui_rshift_expr_FU_64_0_64_174_i0_fu_addFloat64Sigs_428528_428946),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i5_fu_addFloat64Sigs_428528_429807),
    .in2(out_const_19));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(63),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_428967 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i2_fu_addFloat64Sigs_428528_428967),
    .in1(out_gt_expr_FU_64_0_64_115_i0_fu_addFloat64Sigs_428528_429352),
    .in2(out_ui_lshift_expr_FU_64_0_64_154_i1_fu_addFloat64Sigs_428528_428979),
    .in3(out_ui_plus_expr_FU_64_64_64_171_i0_fu_addFloat64Sigs_428528_428982));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_428972 (.out1(out_UUdata_converter_FU_83_i0_fu_addFloat64Sigs_428528_428972),
    .in1(out_gt_expr_FU_64_0_64_115_i0_fu_addFloat64Sigs_428528_429352));
  ui_lshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(1),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_428979 (.out1(out_ui_lshift_expr_FU_64_0_64_154_i1_fu_addFloat64Sigs_428528_428979),
    .in1(out_ui_plus_expr_FU_64_64_64_171_i0_fu_addFloat64Sigs_428528_428982),
    .in2(out_const_3));
  ui_plus_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(62),
    .BITSIZE_out1(63)) fu_addFloat64Sigs_428528_428982 (.out1(out_ui_plus_expr_FU_64_64_64_171_i0_fu_addFloat64Sigs_428528_428982),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_137_i0_fu_addFloat64Sigs_428528_428987),
    .in2(out_reg_0_reg_0));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_addFloat64Sigs_428528_428987 (.out1(out_ui_bit_ior_expr_FU_64_0_64_137_i0_fu_addFloat64Sigs_428528_428987),
    .in1(out_reg_32_reg_32),
    .in2(out_const_12));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(1),
    .BITSIZE_out1(61)) fu_addFloat64Sigs_428528_428995 (.out1(out_ui_bit_ior_expr_FU_64_64_64_138_i1_fu_addFloat64Sigs_428528_428995),
    .in1(out_conv_out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0_62_61),
    .in2(out_reg_29_reg_29));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429002 (.out1(out_UUdata_converter_FU_86_i0_fu_addFloat64Sigs_428528_429002),
    .in1(out_ui_negate_expr_FU_32_32_165_i0_fu_addFloat64Sigs_428528_429005));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429005 (.out1(out_ui_negate_expr_FU_32_32_165_i0_fu_addFloat64Sigs_428528_429005),
    .in1(out_reg_25_reg_25));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429008 (.out1(out_ui_plus_expr_FU_32_32_32_169_i0_fu_addFloat64Sigs_428528_429008),
    .in1(out_reg_4_reg_4),
    .in2(out_reg_11_reg_11));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429011 (.out1(out_UUdata_converter_FU_50_i0_fu_addFloat64Sigs_428528_429011),
    .in1(out_UUdata_converter_FU_49_i0_fu_addFloat64Sigs_428528_429014));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429014 (.out1(out_UUdata_converter_FU_49_i0_fu_addFloat64Sigs_428528_429014),
    .in1(out_ui_eq_expr_FU_16_0_16_144_i0_fu_addFloat64Sigs_428528_429277));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429016 (.out1(out_UUdata_converter_FU_88_i0_fu_addFloat64Sigs_428528_429016),
    .in1(out_UUdata_converter_FU_87_i0_fu_addFloat64Sigs_428528_429019));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429019 (.out1(out_UUdata_converter_FU_87_i0_fu_addFloat64Sigs_428528_429019),
    .in1(out_ui_ne_expr_FU_64_0_64_163_i1_fu_addFloat64Sigs_428528_429428));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429025 (.out1(out_UUdata_converter_FU_72_i0_fu_addFloat64Sigs_428528_429025),
    .in1(out_ui_bit_and_expr_FU_8_0_8_126_i0_fu_addFloat64Sigs_428528_429028));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429028 (.out1(out_ui_bit_and_expr_FU_8_0_8_126_i0_fu_addFloat64Sigs_428528_429028),
    .in1(out_ui_plus_expr_FU_32_32_32_169_i0_fu_addFloat64Sigs_428528_429008),
    .in2(out_const_54));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429031 (.out1(out_UUdata_converter_FU_52_i0_fu_addFloat64Sigs_428528_429031),
    .in1(out_UUdata_converter_FU_51_i0_fu_addFloat64Sigs_428528_429034));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429034 (.out1(out_UUdata_converter_FU_51_i0_fu_addFloat64Sigs_428528_429034),
    .in1(out_ui_ne_expr_FU_64_0_64_164_i1_fu_addFloat64Sigs_428528_429431));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_addFloat64Sigs_428528_429036 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i3_fu_addFloat64Sigs_428528_429036),
    .in1(out_ui_eq_expr_FU_16_0_16_144_i0_fu_addFloat64Sigs_428528_429277),
    .in2(out_ui_rshift_expr_FU_64_0_64_176_i3_fu_addFloat64Sigs_428528_429636),
    .in3(out_ui_rshift_expr_FU_64_0_64_176_i7_fu_addFloat64Sigs_428528_429719));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_addFloat64Sigs_428528_429039 (.out1(out_ui_bit_ior_expr_FU_64_0_64_137_i1_fu_addFloat64Sigs_428528_429039),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650),
    .in2(out_const_12));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(1),
    .BITSIZE_out1(62)) fu_addFloat64Sigs_428528_429044 (.out1(out_ui_bit_ior_expr_FU_64_64_64_138_i2_fu_addFloat64Sigs_428528_429044),
    .in1(out_reg_43_reg_43),
    .in2(out_UUdata_converter_FU_79_i0_fu_addFloat64Sigs_428528_429064));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(62),
    .BITSIZE_out1(62)) fu_addFloat64Sigs_428528_429054 (.out1(out_ui_bit_ior_expr_FU_64_0_64_137_i2_fu_addFloat64Sigs_428528_429054),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657),
    .in2(out_const_12));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429056 (.out1(out_UUdata_converter_FU_69_i0_fu_addFloat64Sigs_428528_429056),
    .in1(out_ui_cond_expr_FU_32_32_32_32_141_i0_fu_addFloat64Sigs_428528_429957));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429061 (.out1(out_ui_plus_expr_FU_32_0_32_168_i0_fu_addFloat64Sigs_428528_429061),
    .in1(out_reg_4_reg_4),
    .in2(out_const_64));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429064 (.out1(out_UUdata_converter_FU_79_i0_fu_addFloat64Sigs_428528_429064),
    .in1(out_UUdata_converter_FU_78_i0_fu_addFloat64Sigs_428528_429067));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429067 (.out1(out_UUdata_converter_FU_78_i0_fu_addFloat64Sigs_428528_429067),
    .in1(out_ui_ne_expr_FU_64_0_64_163_i0_fu_addFloat64Sigs_428528_429369));
  UUdata_converter_FU #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429073 (.out1(out_UUdata_converter_FU_75_i0_fu_addFloat64Sigs_428528_429073),
    .in1(out_ui_bit_and_expr_FU_8_0_8_126_i1_fu_addFloat64Sigs_428528_429076));
  ui_bit_and_expr_FU #(.BITSIZE_in1(6),
    .BITSIZE_in2(6),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429076 (.out1(out_ui_bit_and_expr_FU_8_0_8_126_i1_fu_addFloat64Sigs_428528_429076),
    .in1(out_ui_negate_expr_FU_8_8_166_i0_fu_addFloat64Sigs_428528_429079),
    .in2(out_const_54));
  ui_negate_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(6)) fu_addFloat64Sigs_428528_429079 (.out1(out_ui_negate_expr_FU_8_8_166_i0_fu_addFloat64Sigs_428528_429079),
    .in1(out_reg_41_reg_41));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429082 (.out1(out_UUdata_converter_FU_57_i0_fu_addFloat64Sigs_428528_429082),
    .in1(out_UUdata_converter_FU_56_i0_fu_addFloat64Sigs_428528_429085));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429085 (.out1(out_UUdata_converter_FU_56_i0_fu_addFloat64Sigs_428528_429085),
    .in1(out_ui_ne_expr_FU_64_0_64_164_i0_fu_addFloat64Sigs_428528_429372));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(1),
    .BITSIZE_out1(63)) fu_addFloat64Sigs_428528_429087 (.out1(out_ui_bit_ior_expr_FU_64_64_64_138_i3_fu_addFloat64Sigs_428528_429087),
    .in1(out_ui_rshift_expr_FU_64_0_64_175_i0_fu_addFloat64Sigs_428528_429091),
    .in2(out_ui_bit_and_expr_FU_1_0_1_122_i0_fu_addFloat64Sigs_428528_429093));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429091 (.out1(out_ui_rshift_expr_FU_64_0_64_175_i0_fu_addFloat64Sigs_428528_429091),
    .in1(out_reg_46_reg_46),
    .in2(out_const_3));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429093 (.out1(out_ui_bit_and_expr_FU_1_0_1_122_i0_fu_addFloat64Sigs_428528_429093),
    .in1(out_reg_46_reg_46),
    .in2(out_const_3));
  IIdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) fu_addFloat64Sigs_428528_429096 (.out1(out_IIdata_converter_FU_107_i0_fu_addFloat64Sigs_428528_429096),
    .in1(out_UIdata_converter_FU_106_i0_fu_addFloat64Sigs_428528_429517));
  ui_bit_xor_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429101 (.out1(out_ui_bit_xor_expr_FU_32_0_32_139_i0_fu_addFloat64Sigs_428528_429101),
    .in1(out_UUdata_converter_FU_105_i0_fu_addFloat64Sigs_428528_429105),
    .in2(out_const_64));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429105 (.out1(out_UUdata_converter_FU_105_i0_fu_addFloat64Sigs_428528_429105),
    .in1(out_UUdata_converter_FU_104_i0_fu_addFloat64Sigs_428528_429108));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429108 (.out1(out_UUdata_converter_FU_104_i0_fu_addFloat64Sigs_428528_429108),
    .in1(out_ui_eq_expr_FU_16_0_16_146_i0_fu_addFloat64Sigs_428528_429513));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_addFloat64Sigs_428528_429118 (.out1(out_ui_bit_and_expr_FU_16_0_16_120_i0_fu_addFloat64Sigs_428528_429118),
    .in1(out_UUdata_converter_FU_94_i0_fu_addFloat64Sigs_428528_429121),
    .in2(out_const_57));
  UUdata_converter_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(10)) fu_addFloat64Sigs_428528_429121 (.out1(out_UUdata_converter_FU_94_i0_fu_addFloat64Sigs_428528_429121),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_138_i3_fu_addFloat64Sigs_428528_429087));
  ui_bit_and_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(10)) fu_addFloat64Sigs_428528_429123 (.out1(out_ui_bit_and_expr_FU_16_0_16_120_i1_fu_addFloat64Sigs_428528_429123),
    .in1(out_UUdata_converter_FU_91_i0_fu_addFloat64Sigs_428528_429126),
    .in2(out_const_57));
  UUdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(10)) fu_addFloat64Sigs_428528_429126 (.out1(out_UUdata_converter_FU_91_i0_fu_addFloat64Sigs_428528_429126),
    .in1(out_reg_46_reg_46));
  ui_lshift_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429128 (.out1(out_ui_lshift_expr_FU_64_0_64_153_i3_fu_addFloat64Sigs_428528_429128),
    .in1(out_UUdata_converter_FU_54_i0_fu_addFloat64Sigs_428528_429131),
    .in2(out_const_54));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429131 (.out1(out_UUdata_converter_FU_54_i0_fu_addFloat64Sigs_428528_429131),
    .in1(out_conv_in_port_zSign_32_1));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(12),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_429133 (.out1(out_ui_cond_expr_FU_16_16_16_16_140_i0_fu_addFloat64Sigs_428528_429133),
    .in1(out_ui_eq_expr_FU_64_0_64_150_i0_fu_addFloat64Sigs_428528_429523),
    .in2(out_const_0),
    .in3(out_ui_rshift_expr_FU_64_0_64_178_i0_fu_addFloat64Sigs_428528_429815));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429140 (.out1(out_ui_lshift_expr_FU_64_0_64_155_i0_fu_addFloat64Sigs_428528_429140),
    .in1(out_UUdata_converter_FU_109_i0_fu_addFloat64Sigs_428528_429143),
    .in2(out_const_40));
  UUdata_converter_FU #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_429143 (.out1(out_UUdata_converter_FU_109_i0_fu_addFloat64Sigs_428528_429143),
    .in1(out_reg_52_reg_52));
  ui_plus_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429152 (.out1(out_ui_plus_expr_FU_32_32_32_169_i1_fu_addFloat64Sigs_428528_429152),
    .in1(out_reg_2_reg_2),
    .in2(out_IUdata_converter_FU_85_i0_fu_addFloat64Sigs_428528_429359));
  read_cond_FU #(.BITSIZE_in1(1)) fu_addFloat64Sigs_428528_429170 (.out1(out_read_cond_FU_76_i0_fu_addFloat64Sigs_428528_429170),
    .in1(out_reg_42_reg_42));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(16),
    .BITSIZE_out1(16)) fu_addFloat64Sigs_428528_429207 (.out1(out_ui_bit_and_expr_FU_16_0_16_121_i0_fu_addFloat64Sigs_428528_429207),
    .in1(out_reg_47_reg_47),
    .in2(out_const_63));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429274 (.out1(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619),
    .in2(out_const_58));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429277 (.out1(out_ui_eq_expr_FU_16_0_16_144_i0_fu_addFloat64Sigs_428528_429277),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i0_fu_addFloat64Sigs_428528_428619),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429279 (.out1(out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i1_fu_addFloat64Sigs_428528_429630),
    .in2(out_const_0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429287 (.out1(out_lut_expr_FU_43_i0_fu_addFloat64Sigs_428528_429287),
    .in1(out_const_3),
    .in2(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621),
    .in3(out_lut_expr_FU_42_i0_fu_addFloat64Sigs_428528_430722),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429299 (.out1(out_ui_eq_expr_FU_64_0_64_149_i1_fu_addFloat64Sigs_428528_429299),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i3_fu_addFloat64Sigs_428528_429636),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429302 (.out1(out_ui_eq_expr_FU_16_0_16_144_i1_fu_addFloat64Sigs_428528_429302),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429341 (.out1(out_ui_eq_expr_FU_32_0_32_147_i0_fu_addFloat64Sigs_428528_429341),
    .in1(out_ui_plus_expr_FU_32_0_32_168_i0_fu_addFloat64Sigs_428528_429061),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429344 (.out1(out_ui_lt_expr_FU_32_0_32_160_i0_fu_addFloat64Sigs_428528_429344),
    .in1(out_reg_41_reg_41),
    .in2(out_const_8));
  UIdata_converter_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_429350 (.out1(out_UIdata_converter_FU_82_i0_fu_addFloat64Sigs_428528_429350),
    .in1(out_ui_lshift_expr_FU_64_0_64_154_i1_fu_addFloat64Sigs_428528_428979));
  gt_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429352 (.out1(out_gt_expr_FU_64_0_64_115_i0_fu_addFloat64Sigs_428528_429352),
    .in1(out_UIdata_converter_FU_82_i0_fu_addFloat64Sigs_428528_429350),
    .in2(out_const_3));
  rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5),
    .BITSIZE_out1(1),
    .PRECISION(32)) fu_addFloat64Sigs_428528_429355 (.out1(out_rshift_expr_FU_32_0_32_117_i0_fu_addFloat64Sigs_428528_429355),
    .in1(out_lshift_expr_FU_32_0_32_116_i0_fu_addFloat64Sigs_428528_429364),
    .in2(out_const_51));
  IUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429359 (.out1(out_IUdata_converter_FU_85_i0_fu_addFloat64Sigs_428528_429359),
    .in1(out_rshift_expr_FU_32_0_32_117_i0_fu_addFloat64Sigs_428528_429355));
  lshift_expr_FU #(.BITSIZE_in1(2),
    .BITSIZE_in2(5),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_addFloat64Sigs_428528_429364 (.out1(out_lshift_expr_FU_32_0_32_116_i0_fu_addFloat64Sigs_428528_429364),
    .in1(out_UIdata_converter_FU_84_i0_fu_addFloat64Sigs_428528_429367),
    .in2(out_const_51));
  UIdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(2)) fu_addFloat64Sigs_428528_429367 (.out1(out_UIdata_converter_FU_84_i0_fu_addFloat64Sigs_428528_429367),
    .in1(out_UUdata_converter_FU_83_i0_fu_addFloat64Sigs_428528_428972));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429369 (.out1(out_ui_ne_expr_FU_64_0_64_163_i0_fu_addFloat64Sigs_428528_429369),
    .in1(out_ui_lshift_expr_FU_64_64_64_159_i0_ui_lshift_expr_FU_64_64_64_159_i0),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429372 (.out1(out_ui_ne_expr_FU_64_0_64_164_i0_fu_addFloat64Sigs_428528_429372),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i6_fu_addFloat64Sigs_428528_429706),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429375 (.out1(out_ui_eq_expr_FU_16_0_16_143_i1_fu_addFloat64Sigs_428528_429375),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622),
    .in2(out_const_58));
  ui_eq_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429378 (.out1(out_ui_eq_expr_FU_64_0_64_149_i2_fu_addFloat64Sigs_428528_429378),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i2_fu_addFloat64Sigs_428528_429633),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429387 (.out1(out_ui_eq_expr_FU_32_0_32_147_i1_fu_addFloat64Sigs_428528_429387),
    .in1(out_ui_plus_expr_FU_32_32_32_169_i0_fu_addFloat64Sigs_428528_429008),
    .in2(out_const_0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(7),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429425 (.out1(out_ui_lt_expr_FU_32_0_32_160_i1_fu_addFloat64Sigs_428528_429425),
    .in1(out_reg_31_reg_31),
    .in2(out_const_8));
  ui_ne_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429428 (.out1(out_ui_ne_expr_FU_64_0_64_163_i1_fu_addFloat64Sigs_428528_429428),
    .in1(out_ui_lshift_expr_FU_64_64_64_159_i0_ui_lshift_expr_FU_64_64_64_159_i0),
    .in2(out_const_0));
  ui_ne_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429431 (.out1(out_ui_ne_expr_FU_64_0_64_164_i1_fu_addFloat64Sigs_428528_429431),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i8_fu_addFloat64Sigs_428528_429755),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429434 (.out1(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in1(out_ui_rshift_expr_FU_64_0_64_177_i1_fu_addFloat64Sigs_428528_429765),
    .in2(out_const_59));
  ui_ne_expr_FU #(.BITSIZE_in1(51),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429437 (.out1(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in1(out_ui_bit_and_expr_FU_64_0_64_124_i1_fu_addFloat64Sigs_428528_428916),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429440 (.out1(out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440),
    .in1(out_ui_rshift_expr_FU_64_0_64_177_i3_fu_addFloat64Sigs_428528_429775),
    .in2(out_const_59));
  ui_ne_expr_FU #(.BITSIZE_in1(51),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429443 (.out1(out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443),
    .in1(out_ui_bit_and_expr_FU_64_0_64_124_i0_fu_addFloat64Sigs_428528_428892),
    .in2(out_const_0));
  addr_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(11)) fu_addFloat64Sigs_428528_429453 (.out1(out_addr_expr_FU_46_i0_fu_addFloat64Sigs_428528_429453),
    .in1(out_conv_out_const_31_11_32));
  ui_lt_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(64),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429460 (.out1(out_ui_lt_expr_FU_64_0_64_161_i0_fu_addFloat64Sigs_428528_429460),
    .in1(out_ui_lshift_expr_FU_64_0_64_154_i0_fu_addFloat64Sigs_428528_428921),
    .in2(out_const_61));
  lut_expr_FU #(.BITSIZE_in1(8),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429464 (.out1(out_lut_expr_FU_47_i0_fu_addFloat64Sigs_428528_429464),
    .in1(out_const_52),
    .in2(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in3(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in4(out_ui_lt_expr_FU_64_0_64_161_i0_fu_addFloat64Sigs_428528_429460),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_gt_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429469 (.out1(out_ui_gt_expr_FU_16_0_16_151_i0_fu_addFloat64Sigs_428528_429469),
    .in1(out_ui_bit_and_expr_FU_16_0_16_121_i0_fu_addFloat64Sigs_428528_429207),
    .in2(out_const_55));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429473 (.out1(out_UIdata_converter_FU_92_i0_fu_addFloat64Sigs_428528_429473),
    .in1(out_reg_47_reg_47));
  gt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(12),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429475 (.out1(out_gt_expr_FU_32_0_32_114_i0_fu_addFloat64Sigs_428528_429475),
    .in1(out_UIdata_converter_FU_92_i0_fu_addFloat64Sigs_428528_429473),
    .in2(out_const_2));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429478 (.out1(out_ui_eq_expr_FU_16_0_16_144_i2_fu_addFloat64Sigs_428528_429478),
    .in1(out_ui_bit_and_expr_FU_16_0_16_120_i1_fu_addFloat64Sigs_428528_429123),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(11),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429495 (.out1(out_ui_eq_expr_FU_32_0_32_148_i0_fu_addFloat64Sigs_428528_429495),
    .in1(out_reg_47_reg_47),
    .in2(out_const_56));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429510 (.out1(out_ui_eq_expr_FU_16_0_16_144_i3_fu_addFloat64Sigs_428528_429510),
    .in1(out_ui_bit_and_expr_FU_16_0_16_120_i0_fu_addFloat64Sigs_428528_429118),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(10),
    .BITSIZE_in2(10),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429513 (.out1(out_ui_eq_expr_FU_16_0_16_146_i0_fu_addFloat64Sigs_428528_429513),
    .in1(out_reg_54_reg_54),
    .in2(out_const_9));
  UIdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(2)) fu_addFloat64Sigs_428528_429517 (.out1(out_UIdata_converter_FU_106_i0_fu_addFloat64Sigs_428528_429517),
    .in1(out_ui_bit_xor_expr_FU_32_0_32_139_i0_fu_addFloat64Sigs_428528_429101));
  IUdata_converter_FU #(.BITSIZE_in1(2),
    .BITSIZE_out1(54)) fu_addFloat64Sigs_428528_429521 (.out1(out_IUdata_converter_FU_108_i0_fu_addFloat64Sigs_428528_429521),
    .in1(out_IIdata_converter_FU_107_i0_fu_addFloat64Sigs_428528_429096));
  ui_eq_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429523 (.out1(out_ui_eq_expr_FU_64_0_64_150_i0_fu_addFloat64Sigs_428528_429523),
    .in1(out_ui_bit_and_expr_FU_64_64_64_125_i0_fu_addFloat64Sigs_428528_428941),
    .in2(out_const_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(4),
    .BITSIZE_out1(54),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429616 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i0_fu_addFloat64Sigs_428528_429616),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_134_i0_fu_addFloat64Sigs_428528_428550),
    .in2(out_const_15));
  ui_plus_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(52),
    .BITSIZE_out1(54)) fu_addFloat64Sigs_428528_429623 (.out1(out_ui_plus_expr_FU_64_64_64_171_i1_fu_addFloat64Sigs_428528_429623),
    .in1(out_reg_13_reg_13),
    .in2(out_reg_14_reg_14));
  ui_lshift_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_in2(4),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429626 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i0_fu_addFloat64Sigs_428528_429626),
    .in1(out_ui_plus_expr_FU_64_64_64_171_i1_fu_addFloat64Sigs_428528_429623),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429630 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i1_fu_addFloat64Sigs_428528_429630),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_138_i0_fu_addFloat64Sigs_428528_428581),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429633 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i2_fu_addFloat64Sigs_428528_429633),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429636 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i3_fu_addFloat64Sigs_428528_429636),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650),
    .in2(out_const_15));
  ui_plus_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(52),
    .BITSIZE_out1(53)) fu_addFloat64Sigs_428528_429638 (.out1(out_ui_plus_expr_FU_64_64_64_171_i2_fu_addFloat64Sigs_428528_429638),
    .in1(out_reg_14_reg_14),
    .in2(out_reg_15_reg_15));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429642 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i1_fu_addFloat64Sigs_428528_429642),
    .in1(out_ui_plus_expr_FU_64_64_64_171_i2_fu_addFloat64Sigs_428528_429638),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429646 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i4_fu_addFloat64Sigs_428528_429646),
    .in1(out_ui_lshift_expr_FU_64_0_64_152_i0_fu_addFloat64Sigs_428528_428563),
    .in2(out_const_15));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429650 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i2_fu_addFloat64Sigs_428528_429650),
    .in1(out_ui_bit_and_expr_FU_64_0_64_123_i0_fu_addFloat64Sigs_428528_428559),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(61),
    .BITSIZE_in2(4),
    .BITSIZE_out1(52),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429653 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i5_fu_addFloat64Sigs_428528_429653),
    .in1(out_ui_lshift_expr_FU_64_0_64_152_i1_fu_addFloat64Sigs_428528_428576),
    .in2(out_const_15));
  ui_lshift_expr_FU #(.BITSIZE_in1(52),
    .BITSIZE_in2(4),
    .BITSIZE_out1(61),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429657 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i3_fu_addFloat64Sigs_428528_429657),
    .in1(out_ui_bit_and_expr_FU_64_0_64_123_i1_fu_addFloat64Sigs_428528_428573),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429706 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i6_fu_addFloat64Sigs_428528_429706),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i6_fu_addFloat64Sigs_428528_430041),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429719 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i7_fu_addFloat64Sigs_428528_429719),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_137_i1_fu_addFloat64Sigs_428528_429039),
    .in2(out_const_15));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429723 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i4_fu_addFloat64Sigs_428528_429723),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i3_fu_addFloat64Sigs_428528_429036),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429755 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i8_fu_addFloat64Sigs_428528_429755),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i4_fu_addFloat64Sigs_428528_429723),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429758 (.out1(out_ui_rshift_expr_FU_64_0_64_177_i0_fu_addFloat64Sigs_428528_429758),
    .in1(in_port_a),
    .in2(out_const_37));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429762 (.out1(out_ui_lshift_expr_FU_64_0_64_157_i0_fu_addFloat64Sigs_428528_429762),
    .in1(out_ui_bit_and_expr_FU_16_0_16_119_i1_fu_addFloat64Sigs_428528_428911),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429765 (.out1(out_ui_rshift_expr_FU_64_0_64_177_i1_fu_addFloat64Sigs_428528_429765),
    .in1(out_ui_lshift_expr_FU_64_0_64_157_i0_fu_addFloat64Sigs_428528_429762),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429768 (.out1(out_ui_rshift_expr_FU_64_0_64_177_i2_fu_addFloat64Sigs_428528_429768),
    .in1(in_port_b),
    .in2(out_const_37));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(63),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429772 (.out1(out_ui_lshift_expr_FU_64_0_64_157_i1_fu_addFloat64Sigs_428528_429772),
    .in1(out_ui_bit_and_expr_FU_16_0_16_119_i0_fu_addFloat64Sigs_428528_428887),
    .in2(out_const_37));
  ui_rshift_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429775 (.out1(out_ui_rshift_expr_FU_64_0_64_177_i3_fu_addFloat64Sigs_428528_429775),
    .in1(out_ui_lshift_expr_FU_64_0_64_157_i1_fu_addFloat64Sigs_428528_429772),
    .in2(out_const_37));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_429782 (.out1(out_lut_expr_FU_48_i0_fu_addFloat64Sigs_428528_429782),
    .in1(out_const_6),
    .in2(out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440),
    .in3(out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429786 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i9_fu_addFloat64Sigs_428528_429786),
    .in1(out_reg_46_reg_46),
    .in2(out_const_15));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_addFloat64Sigs_428528_429790 (.out1(out_ui_plus_expr_FU_64_0_64_170_i0_fu_addFloat64Sigs_428528_429790),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i9_fu_addFloat64Sigs_428528_429786),
    .in2(out_const_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(4),
    .BITSIZE_out1(55),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429802 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i10_fu_addFloat64Sigs_428528_429802),
    .in1(out_reg_53_reg_53),
    .in2(out_const_15));
  ui_plus_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(1),
    .BITSIZE_out1(55)) fu_addFloat64Sigs_428528_429804 (.out1(out_ui_plus_expr_FU_64_0_64_170_i1_fu_addFloat64Sigs_428528_429804),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i10_fu_addFloat64Sigs_428528_429802),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(4),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429807 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i5_fu_addFloat64Sigs_428528_429807),
    .in1(out_ui_plus_expr_FU_64_0_64_170_i1_fu_addFloat64Sigs_428528_429804),
    .in2(out_const_15));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429815 (.out1(out_ui_rshift_expr_FU_64_0_64_178_i0_fu_addFloat64Sigs_428528_429815),
    .in1(out_ui_lshift_expr_FU_64_0_64_155_i0_fu_addFloat64Sigs_428528_429140),
    .in2(out_const_40));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429819 (.out1(out_ui_lshift_expr_FU_64_0_64_158_i0_fu_addFloat64Sigs_428528_429819),
    .in1(out_ui_cond_expr_FU_16_16_16_16_140_i0_fu_addFloat64Sigs_428528_429133),
    .in2(out_const_40));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429822 (.out1(out_ui_rshift_expr_FU_64_0_64_178_i1_fu_addFloat64Sigs_428528_429822),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_129_i0_fu_addFloat64Sigs_428528_428937),
    .in2(out_const_40));
  ui_rshift_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(6),
    .BITSIZE_out1(12),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429825 (.out1(out_ui_rshift_expr_FU_64_0_64_178_i2_fu_addFloat64Sigs_428528_429825),
    .in1(out_ui_lshift_expr_FU_64_0_64_158_i0_fu_addFloat64Sigs_428528_429819),
    .in2(out_const_40));
  ui_plus_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(12),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_429827 (.out1(out_ui_plus_expr_FU_16_16_16_167_i0_fu_addFloat64Sigs_428528_429827),
    .in1(out_ui_rshift_expr_FU_64_0_64_178_i1_fu_addFloat64Sigs_428528_429822),
    .in2(out_ui_rshift_expr_FU_64_0_64_178_i2_fu_addFloat64Sigs_428528_429825));
  ui_lshift_expr_FU #(.BITSIZE_in1(12),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) fu_addFloat64Sigs_428528_429830 (.out1(out_ui_lshift_expr_FU_64_0_64_158_i1_fu_addFloat64Sigs_428528_429830),
    .in1(out_ui_plus_expr_FU_16_16_16_167_i0_fu_addFloat64Sigs_428528_429827),
    .in2(out_const_40));
  ui_bit_and_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_in2(52),
    .BITSIZE_out1(52)) fu_addFloat64Sigs_428528_429833 (.out1(out_ui_bit_and_expr_FU_64_0_64_123_i2_fu_addFloat64Sigs_428528_429833),
    .in1(out_ui_bit_ior_expr_FU_0_64_64_129_i0_fu_addFloat64Sigs_428528_428937),
    .in2(out_const_66));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(61),
    .BITSIZE_in3(1),
    .BITSIZE_out1(61)) fu_addFloat64Sigs_428528_429946 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i4_fu_addFloat64Sigs_428528_429946),
    .in1(out_ui_lt_expr_FU_32_0_32_160_i1_fu_addFloat64Sigs_428528_429425),
    .in2(out_ui_bit_ior_expr_FU_64_64_64_138_i1_fu_addFloat64Sigs_428528_428995),
    .in3(out_reg_9_reg_9));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(32),
    .BITSIZE_in3(32),
    .BITSIZE_out1(32)) fu_addFloat64Sigs_428528_429957 (.out1(out_ui_cond_expr_FU_32_32_32_32_141_i0_fu_addFloat64Sigs_428528_429957),
    .in1(out_reg_34_reg_34),
    .in2(out_ui_plus_expr_FU_32_0_32_168_i0_fu_addFloat64Sigs_428528_429061),
    .in3(out_reg_4_reg_4));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(52),
    .BITSIZE_in3(53),
    .BITSIZE_out1(53)) fu_addFloat64Sigs_428528_429960 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i5_fu_addFloat64Sigs_428528_429960),
    .in1(out_ui_eq_expr_FU_16_0_16_144_i1_fu_addFloat64Sigs_428528_429302),
    .in2(out_ui_rshift_expr_FU_64_0_64_176_i2_fu_addFloat64Sigs_428528_429633),
    .in3(out_ui_rshift_expr_FU_64_0_64_176_i11_fu_addFloat64Sigs_428528_430037));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_429968 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i6_fu_addFloat64Sigs_428528_429968),
    .in1(out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279),
    .in2(in_port_a),
    .in3(out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_429979 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i7_fu_addFloat64Sigs_428528_429979),
    .in1(out_ui_eq_expr_FU_64_0_64_149_i1_fu_addFloat64Sigs_428528_429299),
    .in2(in_port_a),
    .in3(out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_429990 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i8_fu_addFloat64Sigs_428528_429990),
    .in1(out_ui_eq_expr_FU_64_0_64_149_i2_fu_addFloat64Sigs_428528_429378),
    .in2(out_ui_bit_ior_expr_FU_64_0_64_135_i0_fu_addFloat64Sigs_428528_428867),
    .in3(out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430006 (.out1(out_lut_expr_FU_68_i0_fu_addFloat64Sigs_428528_430006),
    .in1(out_const_6),
    .in2(out_ui_eq_expr_FU_32_0_32_147_i0_fu_addFloat64Sigs_428528_429341),
    .in3(out_reg_34_reg_34),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(4),
    .BITSIZE_out1(53),
    .PRECISION(64)) fu_addFloat64Sigs_428528_430037 (.out1(out_ui_rshift_expr_FU_64_0_64_176_i11_fu_addFloat64Sigs_428528_430037),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_137_i2_fu_addFloat64Sigs_428528_429054),
    .in2(out_const_15));
  ui_lshift_expr_FU #(.BITSIZE_in1(53),
    .BITSIZE_in2(4),
    .BITSIZE_out1(62),
    .PRECISION(64)) fu_addFloat64Sigs_428528_430041 (.out1(out_ui_lshift_expr_FU_64_0_64_156_i6_fu_addFloat64Sigs_428528_430041),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i5_fu_addFloat64Sigs_428528_429960),
    .in2(out_const_15));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(3)) fu_addFloat64Sigs_428528_430065 (.out1(out_multi_read_cond_FU_73_i0_fu_addFloat64Sigs_428528_430065),
    .in1({out_reg_5_reg_5,
      out_reg_18_reg_18,
      out_reg_22_reg_22}));
  lut_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430068 (.out1(out_lut_expr_FU_63_i0_fu_addFloat64Sigs_428528_430068),
    .in1(out_const_24),
    .in2(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621),
    .in3(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in4(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in5(out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279),
    .in6(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in7(out_lut_expr_FU_48_i0_fu_addFloat64Sigs_428528_429782),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(63),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430074 (.out1(out_lut_expr_FU_64_i0_fu_addFloat64Sigs_428528_430074),
    .in1(out_const_25),
    .in2(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621),
    .in3(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in4(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in5(out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279),
    .in6(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in7(out_lut_expr_FU_48_i0_fu_addFloat64Sigs_428528_429782),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_addFloat64Sigs_428528_430078 (.out1(out_multi_read_cond_FU_89_i0_fu_addFloat64Sigs_428528_430078),
    .in1({out_reg_21_reg_21,
      out_reg_20_reg_20}));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430081 (.out1(out_lut_expr_FU_58_i0_fu_addFloat64Sigs_428528_430081),
    .in1(out_const_3),
    .in2(out_ui_eq_expr_FU_16_0_16_143_i1_fu_addFloat64Sigs_428528_429375),
    .in3(1'b0),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430084 (.out1(out_lut_expr_FU_59_i0_fu_addFloat64Sigs_428528_430084),
    .in1(out_const_53),
    .in2(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in3(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in4(out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440),
    .in5(out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443),
    .in6(out_ui_eq_expr_FU_16_0_16_143_i1_fu_addFloat64Sigs_428528_429375),
    .in7(out_ui_eq_expr_FU_64_0_64_149_i2_fu_addFloat64Sigs_428528_429378),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_addFloat64Sigs_428528_430088 (.out1(out_multi_read_cond_FU_70_i0_fu_addFloat64Sigs_428528_430088),
    .in1({out_reg_38_reg_38,
      out_reg_37_reg_37}));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430091 (.out1(out_lut_expr_FU_60_i0_fu_addFloat64Sigs_428528_430091),
    .in1(out_const_3),
    .in2(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in3(1'b0),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430094 (.out1(out_lut_expr_FU_61_i0_fu_addFloat64Sigs_428528_430094),
    .in1(out_const_53),
    .in2(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in3(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in4(out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440),
    .in5(out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443),
    .in6(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in7(out_ui_eq_expr_FU_64_0_64_149_i1_fu_addFloat64Sigs_428528_429299),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(62),
    .BITSIZE_in3(1),
    .BITSIZE_out1(62)) fu_addFloat64Sigs_428528_430103 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i9_fu_addFloat64Sigs_428528_430103),
    .in1(out_reg_45_reg_45),
    .in2(out_ui_bit_ior_expr_FU_64_64_64_138_i2_fu_addFloat64Sigs_428528_429044),
    .in3(out_reg_33_reg_33));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(62),
    .BITSIZE_in3(61),
    .BITSIZE_out1(61)) fu_addFloat64Sigs_428528_430112 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i10_fu_addFloat64Sigs_428528_430112),
    .in1(out_reg_27_reg_27),
    .in2(out_reg_10_reg_10),
    .in3(out_ui_cond_expr_FU_64_64_64_64_142_i4_fu_addFloat64Sigs_428528_429946));
  lut_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430121 (.out1(out_lut_expr_FU_66_i0_fu_addFloat64Sigs_428528_430121),
    .in1(out_const_27),
    .in2(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621),
    .in3(out_ui_eq_expr_FU_64_0_64_149_i0_fu_addFloat64Sigs_428528_429279),
    .in4(out_ui_eq_expr_FU_16_0_16_143_i0_fu_addFloat64Sigs_428528_429274),
    .in5(out_ui_eq_expr_FU_16_0_16_144_i0_fu_addFloat64Sigs_428528_429277),
    .in6(out_lut_expr_FU_65_i0_fu_addFloat64Sigs_428528_430742),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(64),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_430124 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i11_fu_addFloat64Sigs_428528_430124),
    .in1(out_reg_19_reg_19),
    .in2(out_reg_16_reg_16),
    .in3(out_ui_bit_ior_expr_FU_0_64_64_128_i0_fu_addFloat64Sigs_428528_428598));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_addFloat64Sigs_428528_430497 (.out1(out_ui_extract_bit_expr_FU_5_i0_fu_addFloat64Sigs_428528_430497),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_addFloat64Sigs_428528_430501 (.out1(out_ui_extract_bit_expr_FU_6_i0_fu_addFloat64Sigs_428528_430501),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_3));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_addFloat64Sigs_428528_430505 (.out1(out_ui_extract_bit_expr_FU_7_i0_fu_addFloat64Sigs_428528_430505),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_4));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_addFloat64Sigs_428528_430509 (.out1(out_ui_extract_bit_expr_FU_8_i0_fu_addFloat64Sigs_428528_430509),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_32));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_addFloat64Sigs_428528_430513 (.out1(out_ui_extract_bit_expr_FU_9_i0_fu_addFloat64Sigs_428528_430513),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_5));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_addFloat64Sigs_428528_430517 (.out1(out_ui_extract_bit_expr_FU_10_i0_fu_addFloat64Sigs_428528_430517),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_18));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_addFloat64Sigs_428528_430521 (.out1(out_ui_extract_bit_expr_FU_11_i0_fu_addFloat64Sigs_428528_430521),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_33));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_addFloat64Sigs_428528_430525 (.out1(out_ui_extract_bit_expr_FU_12_i0_fu_addFloat64Sigs_428528_430525),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_43));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430529 (.out1(out_ui_extract_bit_expr_FU_13_i0_fu_addFloat64Sigs_428528_430529),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_6));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430533 (.out1(out_ui_extract_bit_expr_FU_14_i0_fu_addFloat64Sigs_428528_430533),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_15));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430537 (.out1(out_ui_extract_bit_expr_FU_15_i0_fu_addFloat64Sigs_428528_430537),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_19));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430541 (.out1(out_ui_extract_bit_expr_FU_16_i0_fu_addFloat64Sigs_428528_430541),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_28));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430545 (.out1(out_ui_extract_bit_expr_FU_17_i0_fu_addFloat64Sigs_428528_430545),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_34));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430549 (.out1(out_ui_extract_bit_expr_FU_18_i0_fu_addFloat64Sigs_428528_430549),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_38));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430553 (.out1(out_ui_extract_bit_expr_FU_19_i0_fu_addFloat64Sigs_428528_430553),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_44));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_addFloat64Sigs_428528_430557 (.out1(out_ui_extract_bit_expr_FU_20_i0_fu_addFloat64Sigs_428528_430557),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_48));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430561 (.out1(out_ui_extract_bit_expr_FU_21_i0_fu_addFloat64Sigs_428528_430561),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_7));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430565 (.out1(out_ui_extract_bit_expr_FU_22_i0_fu_addFloat64Sigs_428528_430565),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430569 (.out1(out_ui_extract_bit_expr_FU_23_i0_fu_addFloat64Sigs_428528_430569),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_16));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430573 (.out1(out_ui_extract_bit_expr_FU_24_i0_fu_addFloat64Sigs_428528_430573),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_17));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430577 (.out1(out_ui_extract_bit_expr_FU_25_i0_fu_addFloat64Sigs_428528_430577),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_20));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430581 (.out1(out_ui_extract_bit_expr_FU_26_i0_fu_addFloat64Sigs_428528_430581),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_21));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430585 (.out1(out_ui_extract_bit_expr_FU_27_i0_fu_addFloat64Sigs_428528_430585),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_29));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430589 (.out1(out_ui_extract_bit_expr_FU_28_i0_fu_addFloat64Sigs_428528_430589),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_30));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430593 (.out1(out_ui_extract_bit_expr_FU_29_i0_fu_addFloat64Sigs_428528_430593),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_35));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430597 (.out1(out_ui_extract_bit_expr_FU_30_i0_fu_addFloat64Sigs_428528_430597),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_36));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430601 (.out1(out_ui_extract_bit_expr_FU_31_i0_fu_addFloat64Sigs_428528_430601),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_39));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430605 (.out1(out_ui_extract_bit_expr_FU_32_i0_fu_addFloat64Sigs_428528_430605),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_41));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430609 (.out1(out_ui_extract_bit_expr_FU_33_i0_fu_addFloat64Sigs_428528_430609),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_45));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430613 (.out1(out_ui_extract_bit_expr_FU_34_i0_fu_addFloat64Sigs_428528_430613),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_46));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430617 (.out1(out_ui_extract_bit_expr_FU_35_i0_fu_addFloat64Sigs_428528_430617),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_49));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430621 (.out1(out_ui_extract_bit_expr_FU_36_i0_fu_addFloat64Sigs_428528_430621),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .in2(out_const_51));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_addFloat64Sigs_428528_430678 (.out1(out_ui_extract_bit_expr_FU_93_i0_fu_addFloat64Sigs_428528_430678),
    .in1(out_reg_47_reg_47),
    .in2(out_const_51));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(55),
    .BITSIZE_in2(6)) fu_addFloat64Sigs_428528_430703 (.out1(out_ui_extract_bit_expr_FU_95_i0_fu_addFloat64Sigs_428528_430703),
    .in1(out_ui_plus_expr_FU_64_0_64_170_i0_fu_addFloat64Sigs_428528_429790),
    .in2(out_const_42));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430707 (.out1(out_lut_expr_FU_37_i0_fu_addFloat64Sigs_428528_430707),
    .in1(out_const_3),
    .in2(out_ui_extract_bit_expr_FU_5_i0_fu_addFloat64Sigs_428528_430497),
    .in3(out_ui_extract_bit_expr_FU_6_i0_fu_addFloat64Sigs_428528_430501),
    .in4(out_ui_extract_bit_expr_FU_7_i0_fu_addFloat64Sigs_428528_430505),
    .in5(out_ui_extract_bit_expr_FU_8_i0_fu_addFloat64Sigs_428528_430509),
    .in6(out_ui_extract_bit_expr_FU_9_i0_fu_addFloat64Sigs_428528_430513),
    .in7(out_ui_extract_bit_expr_FU_10_i0_fu_addFloat64Sigs_428528_430517),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430710 (.out1(out_lut_expr_FU_38_i0_fu_addFloat64Sigs_428528_430710),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_11_i0_fu_addFloat64Sigs_428528_430521),
    .in3(out_ui_extract_bit_expr_FU_12_i0_fu_addFloat64Sigs_428528_430525),
    .in4(out_ui_extract_bit_expr_FU_13_i0_fu_addFloat64Sigs_428528_430529),
    .in5(out_ui_extract_bit_expr_FU_14_i0_fu_addFloat64Sigs_428528_430533),
    .in6(out_ui_extract_bit_expr_FU_15_i0_fu_addFloat64Sigs_428528_430537),
    .in7(out_lut_expr_FU_37_i0_fu_addFloat64Sigs_428528_430707),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430713 (.out1(out_lut_expr_FU_39_i0_fu_addFloat64Sigs_428528_430713),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_16_i0_fu_addFloat64Sigs_428528_430541),
    .in3(out_ui_extract_bit_expr_FU_17_i0_fu_addFloat64Sigs_428528_430545),
    .in4(out_ui_extract_bit_expr_FU_18_i0_fu_addFloat64Sigs_428528_430549),
    .in5(out_ui_extract_bit_expr_FU_19_i0_fu_addFloat64Sigs_428528_430553),
    .in6(out_ui_extract_bit_expr_FU_20_i0_fu_addFloat64Sigs_428528_430557),
    .in7(out_lut_expr_FU_38_i0_fu_addFloat64Sigs_428528_430710),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430716 (.out1(out_lut_expr_FU_40_i0_fu_addFloat64Sigs_428528_430716),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_21_i0_fu_addFloat64Sigs_428528_430561),
    .in3(out_ui_extract_bit_expr_FU_22_i0_fu_addFloat64Sigs_428528_430565),
    .in4(out_ui_extract_bit_expr_FU_23_i0_fu_addFloat64Sigs_428528_430569),
    .in5(out_ui_extract_bit_expr_FU_24_i0_fu_addFloat64Sigs_428528_430573),
    .in6(out_ui_extract_bit_expr_FU_25_i0_fu_addFloat64Sigs_428528_430577),
    .in7(out_lut_expr_FU_39_i0_fu_addFloat64Sigs_428528_430713),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430719 (.out1(out_lut_expr_FU_41_i0_fu_addFloat64Sigs_428528_430719),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_26_i0_fu_addFloat64Sigs_428528_430581),
    .in3(out_ui_extract_bit_expr_FU_27_i0_fu_addFloat64Sigs_428528_430585),
    .in4(out_ui_extract_bit_expr_FU_28_i0_fu_addFloat64Sigs_428528_430589),
    .in5(out_ui_extract_bit_expr_FU_29_i0_fu_addFloat64Sigs_428528_430593),
    .in6(out_ui_extract_bit_expr_FU_30_i0_fu_addFloat64Sigs_428528_430597),
    .in7(out_lut_expr_FU_40_i0_fu_addFloat64Sigs_428528_430716),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430722 (.out1(out_lut_expr_FU_42_i0_fu_addFloat64Sigs_428528_430722),
    .in1(out_const_10),
    .in2(out_ui_extract_bit_expr_FU_31_i0_fu_addFloat64Sigs_428528_430601),
    .in3(out_ui_extract_bit_expr_FU_32_i0_fu_addFloat64Sigs_428528_430605),
    .in4(out_ui_extract_bit_expr_FU_33_i0_fu_addFloat64Sigs_428528_430609),
    .in5(out_ui_extract_bit_expr_FU_34_i0_fu_addFloat64Sigs_428528_430613),
    .in6(out_ui_extract_bit_expr_FU_35_i0_fu_addFloat64Sigs_428528_430617),
    .in7(out_lut_expr_FU_41_i0_fu_addFloat64Sigs_428528_430719),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(11),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430742 (.out1(out_lut_expr_FU_65_i0_fu_addFloat64Sigs_428528_430742),
    .in1(out_const_47),
    .in2(out_ui_eq_expr_FU_16_0_16_145_i0_fu_addFloat64Sigs_428528_429434),
    .in3(out_ui_ne_expr_FU_64_0_64_163_i2_fu_addFloat64Sigs_428528_429437),
    .in4(out_ui_eq_expr_FU_16_0_16_145_i1_fu_addFloat64Sigs_428528_429440),
    .in5(out_ui_ne_expr_FU_64_0_64_163_i3_fu_addFloat64Sigs_428528_429443),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430757 (.out1(out_lut_expr_FU_96_i0_fu_addFloat64Sigs_428528_430757),
    .in1(out_const_26),
    .in2(out_ui_gt_expr_FU_16_0_16_151_i0_fu_addFloat64Sigs_428528_429469),
    .in3(out_ui_extract_bit_expr_FU_95_i0_fu_addFloat64Sigs_428528_430703),
    .in4(out_ui_eq_expr_FU_32_0_32_148_i0_fu_addFloat64Sigs_428528_429495),
    .in5(out_gt_expr_FU_32_0_32_114_i0_fu_addFloat64Sigs_428528_429475),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(54),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430760 (.out1(out_lut_expr_FU_97_i0_fu_addFloat64Sigs_428528_430760),
    .in1(out_const_23),
    .in2(out_ui_gt_expr_FU_16_0_16_151_i0_fu_addFloat64Sigs_428528_429469),
    .in3(out_ui_extract_bit_expr_FU_95_i0_fu_addFloat64Sigs_428528_430703),
    .in4(out_ui_eq_expr_FU_32_0_32_148_i0_fu_addFloat64Sigs_428528_429495),
    .in5(out_gt_expr_FU_32_0_32_114_i0_fu_addFloat64Sigs_428528_429475),
    .in6(out_ui_extract_bit_expr_FU_93_i0_fu_addFloat64Sigs_428528_430678),
    .in7(out_ui_eq_expr_FU_16_0_16_144_i3_fu_addFloat64Sigs_428528_429510),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(22),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430763 (.out1(out_lut_expr_FU_98_i0_fu_addFloat64Sigs_428528_430763),
    .in1(out_const_22),
    .in2(out_ui_gt_expr_FU_16_0_16_151_i0_fu_addFloat64Sigs_428528_429469),
    .in3(out_ui_extract_bit_expr_FU_95_i0_fu_addFloat64Sigs_428528_430703),
    .in4(out_ui_eq_expr_FU_32_0_32_148_i0_fu_addFloat64Sigs_428528_429495),
    .in5(out_gt_expr_FU_32_0_32_114_i0_fu_addFloat64Sigs_428528_429475),
    .in6(out_ui_extract_bit_expr_FU_93_i0_fu_addFloat64Sigs_428528_430678),
    .in7(out_ui_eq_expr_FU_16_0_16_144_i3_fu_addFloat64Sigs_428528_429510),
    .in8(1'b0),
    .in9(1'b0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(3),
    .BITSIZE_out1(3)) fu_addFloat64Sigs_428528_430767 (.out1(out_multi_read_cond_FU_100_i0_fu_addFloat64Sigs_428528_430767),
    .in1({out_lut_expr_FU_98_i0_fu_addFloat64Sigs_428528_430763,
      out_lut_expr_FU_99_i0_fu_addFloat64Sigs_428528_430791,
      out_lut_expr_FU_96_i0_fu_addFloat64Sigs_428528_430757}));
  lut_expr_FU #(.BITSIZE_in1(16),
    .BITSIZE_out1(1)) fu_addFloat64Sigs_428528_430791 (.out1(out_lut_expr_FU_99_i0_fu_addFloat64Sigs_428528_430791),
    .in1(out_const_50),
    .in2(out_ui_eq_expr_FU_16_0_16_144_i2_fu_addFloat64Sigs_428528_429478),
    .in3(out_lut_expr_FU_96_i0_fu_addFloat64Sigs_428528_430757),
    .in4(out_lut_expr_FU_97_i0_fu_addFloat64Sigs_428528_430760),
    .in5(out_lut_expr_FU_98_i0_fu_addFloat64Sigs_428528_430763),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(1),
    .BITSIZE_in3(32),
    .BITSIZE_out1(12)) fu_addFloat64Sigs_428528_430797 (.out1(out_ui_cond_expr_FU_16_16_16_16_140_i1_fu_addFloat64Sigs_428528_430797),
    .in1(out_lut_expr_FU_97_i0_fu_addFloat64Sigs_428528_430760),
    .in2(out_const_0),
    .in3(out_reg_47_reg_47));
  ui_cond_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_in2(63),
    .BITSIZE_in3(64),
    .BITSIZE_out1(64)) fu_addFloat64Sigs_428528_430800 (.out1(out_ui_cond_expr_FU_64_64_64_64_142_i12_fu_addFloat64Sigs_428528_430800),
    .in1(out_lut_expr_FU_97_i0_fu_addFloat64Sigs_428528_430760),
    .in2(out_ui_bit_ior_expr_FU_64_64_64_138_i3_fu_addFloat64Sigs_428528_429087),
    .in3(out_reg_46_reg_46));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_190_reg_0_0_0_1),
    .wenable(wrenable_reg_0));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_153_i0_fu_addFloat64Sigs_428528_428597),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i4_fu_addFloat64Sigs_428528_429723),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_50_i0_fu_addFloat64Sigs_428528_429011),
    .wenable(wrenable_reg_11));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_addr_expr_FU_46_i0_fu_addFloat64Sigs_428528_429453),
    .wenable(wrenable_reg_12));
  register_STD #(.BITSIZE_in1(54),
    .BITSIZE_out1(54)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i0_fu_addFloat64Sigs_428528_429616),
    .wenable(wrenable_reg_13));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i2_fu_addFloat64Sigs_428528_429633),
    .wenable(wrenable_reg_14));
  register_STD #(.BITSIZE_in1(52),
    .BITSIZE_out1(52)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_0_64_176_i3_fu_addFloat64Sigs_428528_429636),
    .wenable(wrenable_reg_15));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i6_fu_addFloat64Sigs_428528_429968),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i8_fu_addFloat64Sigs_428528_429990),
    .wenable(wrenable_reg_17));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_63_i0_fu_addFloat64Sigs_428528_430068),
    .wenable(wrenable_reg_18));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_19 (.out1(out_reg_19_reg_19),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_64_i0_fu_addFloat64Sigs_428528_430074),
    .wenable(wrenable_reg_19));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_202_reg_2_0_0_0),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_20 (.out1(out_reg_20_reg_20),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_58_i0_fu_addFloat64Sigs_428528_430081),
    .wenable(wrenable_reg_20));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_21 (.out1(out_reg_21_reg_21),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_59_i0_fu_addFloat64Sigs_428528_430084),
    .wenable(wrenable_reg_21));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_22 (.out1(out_reg_22_reg_22),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_66_i0_fu_addFloat64Sigs_428528_430121),
    .wenable(wrenable_reg_22));
  register_STD #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_23 (.out1(out_reg_23_reg_23),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i11_fu_addFloat64Sigs_428528_430124),
    .wenable(wrenable_reg_23));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_24 (.out1(out_reg_24_reg_24),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_130_i2_fu_addFloat64Sigs_428528_428747),
    .wenable(wrenable_reg_24));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_25 (.out1(out_reg_25_reg_25),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_169_i0_fu_addFloat64Sigs_428528_429008),
    .wenable(wrenable_reg_25));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_26 (.out1(out_reg_26_reg_26),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_72_i0_fu_addFloat64Sigs_428528_429025),
    .wenable(wrenable_reg_26));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_27 (.out1(out_reg_27_reg_27),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_eq_expr_FU_32_0_32_147_i1_fu_addFloat64Sigs_428528_429387),
    .wenable(wrenable_reg_27));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_28 (.out1(out_reg_28_reg_28),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_130_i1_fu_addFloat64Sigs_428528_428735),
    .wenable(wrenable_reg_28));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_29 (.out1(out_reg_29_reg_29),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_88_i0_fu_addFloat64Sigs_428528_429016),
    .wenable(wrenable_reg_29));
  register_SE #(.BITSIZE_in1(11),
    .BITSIZE_out1(11)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_16_0_16_118_i1_fu_addFloat64Sigs_428528_428622),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_30 (.out1(out_reg_30_reg_30),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_86_i0_fu_addFloat64Sigs_428528_429002),
    .wenable(wrenable_reg_30));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_31 (.out1(out_reg_31_reg_31),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_negate_expr_FU_32_32_165_i0_fu_addFloat64Sigs_428528_429005),
    .wenable(wrenable_reg_31));
  register_SE #(.BITSIZE_in1(61),
    .BITSIZE_out1(61)) reg_32 (.out1(out_reg_32_reg_32),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_216_reg_32_0_0_0),
    .wenable(wrenable_reg_32));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_33 (.out1(out_reg_33_reg_33),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_57_i0_fu_addFloat64Sigs_428528_429082),
    .wenable(wrenable_reg_33));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_34 (.out1(out_reg_34_reg_34),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_eq_expr_FU_16_0_16_144_i1_fu_addFloat64Sigs_428528_429302),
    .wenable(wrenable_reg_34));
  register_SE #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_35 (.out1(out_reg_35_reg_35),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_156_i6_fu_addFloat64Sigs_428528_430041),
    .wenable(wrenable_reg_35));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_36 (.out1(out_reg_36_reg_36),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i7_fu_addFloat64Sigs_428528_429979),
    .wenable(wrenable_reg_36));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_37 (.out1(out_reg_37_reg_37),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_60_i0_fu_addFloat64Sigs_428528_430091),
    .wenable(wrenable_reg_37));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_38 (.out1(out_reg_38_reg_38),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_61_i0_fu_addFloat64Sigs_428528_430094),
    .wenable(wrenable_reg_38));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_39 (.out1(out_reg_39_reg_39),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_130_i0_fu_addFloat64Sigs_428528_428688),
    .wenable(wrenable_reg_39));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_minus_expr_FU_16_16_16_162_i0_fu_addFloat64Sigs_428528_428623),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_40 (.out1(out_reg_40_reg_40),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_69_i0_fu_addFloat64Sigs_428528_429056),
    .wenable(wrenable_reg_40));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_41 (.out1(out_reg_41_reg_41),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_32_32_32_32_141_i0_fu_addFloat64Sigs_428528_429957),
    .wenable(wrenable_reg_41));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_42 (.out1(out_reg_42_reg_42),
    .clock(clock),
    .reset(reset),
    .in1(out_lut_expr_FU_68_i0_fu_addFloat64Sigs_428528_430006),
    .wenable(wrenable_reg_42));
  register_STD #(.BITSIZE_in1(62),
    .BITSIZE_out1(62)) reg_43 (.out1(out_reg_43_reg_43),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0),
    .wenable(wrenable_reg_43));
  register_STD #(.BITSIZE_in1(6),
    .BITSIZE_out1(6)) reg_44 (.out1(out_reg_44_reg_44),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_75_i0_fu_addFloat64Sigs_428528_429073),
    .wenable(wrenable_reg_44));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_45 (.out1(out_reg_45_reg_45),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lt_expr_FU_32_0_32_160_i0_fu_addFloat64Sigs_428528_429344),
    .wenable(wrenable_reg_45));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_46 (.out1(out_reg_46_reg_46),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_231_reg_46_0_0_1),
    .wenable(wrenable_reg_46));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_47 (.out1(out_reg_47_reg_47),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_232_reg_47_0_0_0),
    .wenable(wrenable_reg_47));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_48 (.out1(out_reg_48_reg_48),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_233_reg_48_0_0_0),
    .wenable(wrenable_reg_48));
  register_SE #(.BITSIZE_in1(63),
    .BITSIZE_out1(63)) reg_49 (.out1(out_reg_49_reg_49),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_64_64_64_138_i3_fu_addFloat64Sigs_428528_429087),
    .wenable(wrenable_reg_49));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_62_i0_fu_addFloat64Sigs_428528_428655),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_50 (.out1(out_reg_50_reg_50),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_16_0_16_120_i0_fu_addFloat64Sigs_428528_429118),
    .wenable(wrenable_reg_50));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_51 (.out1(out_reg_51_reg_51),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_237_reg_51_0_0_0),
    .wenable(wrenable_reg_51));
  register_SE #(.BITSIZE_in1(12),
    .BITSIZE_out1(12)) reg_52 (.out1(out_reg_52_reg_52),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_238_reg_52_0_0_1),
    .wenable(wrenable_reg_52));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_53 (.out1(out_reg_53_reg_53),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_239_reg_53_0_0_0),
    .wenable(wrenable_reg_53));
  register_SE #(.BITSIZE_in1(10),
    .BITSIZE_out1(10)) reg_54 (.out1(out_reg_54_reg_54),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_240_reg_54_0_0_0),
    .wenable(wrenable_reg_54));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_55 (.out1(out_reg_55_reg_55),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_131_i0_fu_addFloat64Sigs_428528_428699),
    .wenable(wrenable_reg_55));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_cond_expr_FU_64_64_64_64_142_i0_fu_addFloat64Sigs_428528_428875),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_64_0_64_135_i1_fu_addFloat64Sigs_428528_428925),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_lshift_expr_FU_64_0_64_153_i3_fu_addFloat64Sigs_428528_429128),
    .wenable(wrenable_reg_8));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_52_i0_fu_addFloat64Sigs_428528_429031),
    .wenable(wrenable_reg_9));
  ui_lshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(6),
    .BITSIZE_out1(64),
    .PRECISION(64)) ui_lshift_expr_FU_64_64_64_159_i0 (.out1(out_ui_lshift_expr_FU_64_64_64_159_i0_ui_lshift_expr_FU_64_64_64_159_i0),
    .in1(out_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0),
    .in2(out_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0));
  ui_rshift_expr_FU #(.BITSIZE_in1(62),
    .BITSIZE_in2(6),
    .BITSIZE_out1(62),
    .PRECISION(64)) ui_rshift_expr_FU_64_64_64_179_i0 (.out1(out_ui_rshift_expr_FU_64_64_64_179_i0_ui_rshift_expr_FU_64_64_64_179_i0),
    .in1(out_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0),
    .in2(out_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0));
  // io-signal post fix
  assign return_port = out_MUX_49_gimple_return_FU_71_i0_0_1_1;
  assign OUT_CONDITION_addFloat64Sigs_428528_428625 = out_read_cond_FU_67_i0_fu_addFloat64Sigs_428528_428625;
  assign OUT_CONDITION_addFloat64Sigs_428528_429170 = out_read_cond_FU_76_i0_fu_addFloat64Sigs_428528_429170;
  assign OUT_MULTIIF_addFloat64Sigs_428528_430065 = out_multi_read_cond_FU_73_i0_fu_addFloat64Sigs_428528_430065;
  assign OUT_MULTIIF_addFloat64Sigs_428528_430078 = out_multi_read_cond_FU_89_i0_fu_addFloat64Sigs_428528_430078;
  assign OUT_MULTIIF_addFloat64Sigs_428528_430088 = out_multi_read_cond_FU_70_i0_fu_addFloat64Sigs_428528_430088;
  assign OUT_MULTIIF_addFloat64Sigs_428528_430767 = out_multi_read_cond_FU_100_i0_fu_addFloat64Sigs_428528_430767;

endmodule

// FSM based controller description for addFloat64Sigs
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_addFloat64Sigs(done_port,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD,
  fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2,
  selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0,
  selector_MUX_190_reg_0_0_0_0,
  selector_MUX_190_reg_0_0_0_1,
  selector_MUX_202_reg_2_0_0_0,
  selector_MUX_216_reg_32_0_0_0,
  selector_MUX_231_reg_46_0_0_0,
  selector_MUX_231_reg_46_0_0_1,
  selector_MUX_232_reg_47_0_0_0,
  selector_MUX_233_reg_48_0_0_0,
  selector_MUX_237_reg_51_0_0_0,
  selector_MUX_238_reg_52_0_0_0,
  selector_MUX_238_reg_52_0_0_1,
  selector_MUX_239_reg_53_0_0_0,
  selector_MUX_240_reg_54_0_0_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_1,
  selector_MUX_49_gimple_return_FU_71_i0_0_0_2,
  selector_MUX_49_gimple_return_FU_71_i0_0_1_0,
  selector_MUX_49_gimple_return_FU_71_i0_0_1_1,
  selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0,
  selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0,
  selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0,
  selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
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
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_addFloat64Sigs_428528_428625,
  OUT_CONDITION_addFloat64Sigs_428528_429170,
  OUT_MULTIIF_addFloat64Sigs_428528_430065,
  OUT_MULTIIF_addFloat64Sigs_428528_430078,
  OUT_MULTIIF_addFloat64Sigs_428528_430088,
  OUT_MULTIIF_addFloat64Sigs_428528_430767,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_addFloat64Sigs_428528_428625;
  input OUT_CONDITION_addFloat64Sigs_428528_429170;
  input [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430065;
  input [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430078;
  input [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430088;
  input [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430767;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  output fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  output selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  output selector_MUX_190_reg_0_0_0_0;
  output selector_MUX_190_reg_0_0_0_1;
  output selector_MUX_202_reg_2_0_0_0;
  output selector_MUX_216_reg_32_0_0_0;
  output selector_MUX_231_reg_46_0_0_0;
  output selector_MUX_231_reg_46_0_0_1;
  output selector_MUX_232_reg_47_0_0_0;
  output selector_MUX_233_reg_48_0_0_0;
  output selector_MUX_237_reg_51_0_0_0;
  output selector_MUX_238_reg_52_0_0_0;
  output selector_MUX_238_reg_52_0_0_1;
  output selector_MUX_239_reg_53_0_0_0;
  output selector_MUX_240_reg_54_0_0_0;
  output selector_MUX_49_gimple_return_FU_71_i0_0_0_0;
  output selector_MUX_49_gimple_return_FU_71_i0_0_0_1;
  output selector_MUX_49_gimple_return_FU_71_i0_0_0_2;
  output selector_MUX_49_gimple_return_FU_71_i0_0_1_0;
  output selector_MUX_49_gimple_return_FU_71_i0_0_1_1;
  output selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0;
  output selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0;
  output selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0;
  output selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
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
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [27:0] S_0 = 28'b0000000000000000000000000001,
    S_2 = 28'b0000000000000000000000000100,
    S_25 = 28'b0010000000000000000000000000,
    S_14 = 28'b0000000000000100000000000000,
    S_15 = 28'b0000000000001000000000000000,
    S_16 = 28'b0000000000010000000000000000,
    S_9 = 28'b0000000000000000001000000000,
    S_27 = 28'b1000000000000000000000000000,
    S_11 = 28'b0000000000000000100000000000,
    S_12 = 28'b0000000000000001000000000000,
    S_13 = 28'b0000000000000010000000000000,
    S_10 = 28'b0000000000000000010000000000,
    S_1 = 28'b0000000000000000000000000010,
    S_26 = 28'b0100000000000000000000000000,
    S_3 = 28'b0000000000000000000000001000,
    S_4 = 28'b0000000000000000000000010000,
    S_5 = 28'b0000000000000000000000100000,
    S_6 = 28'b0000000000000000000001000000,
    S_7 = 28'b0000000000000000000010000000,
    S_8 = 28'b0000000000000000000100000000,
    S_17 = 28'b0000000000100000000000000000,
    S_24 = 28'b0001000000000000000000000000,
    S_22 = 28'b0000010000000000000000000000,
    S_23 = 28'b0000100000000000000000000000,
    S_21 = 28'b0000001000000000000000000000,
    S_18 = 28'b0000000001000000000000000000,
    S_19 = 28'b0000000010000000000000000000,
    S_20 = 28'b0000000100000000000000000000;
  reg [27:0] _present_state=S_0, _next_state;
  reg done_port;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  reg fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  reg selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  reg selector_MUX_190_reg_0_0_0_0;
  reg selector_MUX_190_reg_0_0_0_1;
  reg selector_MUX_202_reg_2_0_0_0;
  reg selector_MUX_216_reg_32_0_0_0;
  reg selector_MUX_231_reg_46_0_0_0;
  reg selector_MUX_231_reg_46_0_0_1;
  reg selector_MUX_232_reg_47_0_0_0;
  reg selector_MUX_233_reg_48_0_0_0;
  reg selector_MUX_237_reg_51_0_0_0;
  reg selector_MUX_238_reg_52_0_0_0;
  reg selector_MUX_238_reg_52_0_0_1;
  reg selector_MUX_239_reg_53_0_0_0;
  reg selector_MUX_240_reg_54_0_0_0;
  reg selector_MUX_49_gimple_return_FU_71_i0_0_0_0;
  reg selector_MUX_49_gimple_return_FU_71_i0_0_0_1;
  reg selector_MUX_49_gimple_return_FU_71_i0_0_0_2;
  reg selector_MUX_49_gimple_return_FU_71_i0_0_1_0;
  reg selector_MUX_49_gimple_return_FU_71_i0_0_1_1;
  reg selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0;
  reg selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0;
  reg selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0;
  reg selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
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
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 = 1'b0;
    selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b0;
    selector_MUX_190_reg_0_0_0_0 = 1'b0;
    selector_MUX_190_reg_0_0_0_1 = 1'b0;
    selector_MUX_202_reg_2_0_0_0 = 1'b0;
    selector_MUX_216_reg_32_0_0_0 = 1'b0;
    selector_MUX_231_reg_46_0_0_0 = 1'b0;
    selector_MUX_231_reg_46_0_0_1 = 1'b0;
    selector_MUX_232_reg_47_0_0_0 = 1'b0;
    selector_MUX_233_reg_48_0_0_0 = 1'b0;
    selector_MUX_237_reg_51_0_0_0 = 1'b0;
    selector_MUX_238_reg_52_0_0_0 = 1'b0;
    selector_MUX_238_reg_52_0_0_1 = 1'b0;
    selector_MUX_239_reg_53_0_0_0 = 1'b0;
    selector_MUX_240_reg_54_0_0_0 = 1'b0;
    selector_MUX_49_gimple_return_FU_71_i0_0_0_0 = 1'b0;
    selector_MUX_49_gimple_return_FU_71_i0_0_0_1 = 1'b0;
    selector_MUX_49_gimple_return_FU_71_i0_0_0_2 = 1'b0;
    selector_MUX_49_gimple_return_FU_71_i0_0_1_0 = 1'b0;
    selector_MUX_49_gimple_return_FU_71_i0_0_1_1 = 1'b0;
    selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0 = 1'b0;
    selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0 = 1'b0;
    selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0 = 1'b0;
    selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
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
          wrenable_reg_3 = 1'b1;
          wrenable_reg_32 = 1'b1;
          wrenable_reg_33 = 1'b1;
          wrenable_reg_34 = 1'b1;
          wrenable_reg_35 = 1'b1;
          wrenable_reg_36 = 1'b1;
          wrenable_reg_37 = 1'b1;
          wrenable_reg_38 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          if (OUT_CONDITION_addFloat64Sigs_428528_428625 == 1'b1)
            begin
              _next_state = S_1;
              wrenable_reg_1 = 1'b0;
              wrenable_reg_10 = 1'b0;
              wrenable_reg_11 = 1'b0;
              wrenable_reg_13 = 1'b0;
              wrenable_reg_14 = 1'b0;
              wrenable_reg_15 = 1'b0;
              wrenable_reg_16 = 1'b0;
              wrenable_reg_17 = 1'b0;
              wrenable_reg_18 = 1'b0;
              wrenable_reg_19 = 1'b0;
              wrenable_reg_20 = 1'b0;
              wrenable_reg_21 = 1'b0;
              wrenable_reg_22 = 1'b0;
              wrenable_reg_3 = 1'b0;
              wrenable_reg_5 = 1'b0;
              wrenable_reg_9 = 1'b0;
            end
          else
            begin
              _next_state = S_2;
              wrenable_reg_32 = 1'b0;
              wrenable_reg_33 = 1'b0;
              wrenable_reg_34 = 1'b0;
              wrenable_reg_35 = 1'b0;
              wrenable_reg_36 = 1'b0;
              wrenable_reg_37 = 1'b0;
              wrenable_reg_38 = 1'b0;
            end
        end
        else
        begin
          _next_state = S_0;
        end
      S_2 :
        begin
          selector_MUX_231_reg_46_0_0_1 = 1'b1;
          wrenable_reg_23 = 1'b1;
          wrenable_reg_25 = 1'b1;
          wrenable_reg_26 = 1'b1;
          wrenable_reg_27 = 1'b1;
          wrenable_reg_46 = 1'b1;
          wrenable_reg_47 = 1'b1;
          casez (OUT_MULTIIF_addFloat64Sigs_428528_430065)
            3'b100 :
              begin
                _next_state = S_9;
                selector_MUX_231_reg_46_0_0_1 = 1'b0;
                wrenable_reg_23 = 1'b0;
                wrenable_reg_46 = 1'b0;
                wrenable_reg_47 = 1'b0;
              end
            3'b?10 :
              begin
                _next_state = S_14;
                selector_MUX_231_reg_46_0_0_1 = 1'b0;
                wrenable_reg_23 = 1'b0;
                wrenable_reg_25 = 1'b0;
                wrenable_reg_26 = 1'b0;
                wrenable_reg_27 = 1'b0;
                wrenable_reg_46 = 1'b0;
                wrenable_reg_47 = 1'b0;
              end
            3'b??1 :
              begin
                _next_state = S_25;
                done_port = 1'b1;
                selector_MUX_231_reg_46_0_0_1 = 1'b0;
                wrenable_reg_25 = 1'b0;
                wrenable_reg_26 = 1'b0;
                wrenable_reg_27 = 1'b0;
                wrenable_reg_46 = 1'b0;
                wrenable_reg_47 = 1'b0;
              end
            default:
              begin
                _next_state = S_17;
                wrenable_reg_23 = 1'b0;
                wrenable_reg_25 = 1'b0;
                wrenable_reg_26 = 1'b0;
                wrenable_reg_27 = 1'b0;
              end
          endcase
        end
      S_25 :
        begin
          _next_state = S_0;
        end
      S_14 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_24 = 1'b1;
          _next_state = S_15;
        end
      S_15 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b1;
          _next_state = S_16;
          done_port = 1'b1;
        end
      S_16 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_1_0 = 1'b1;
          _next_state = S_0;
        end
      S_9 :
        begin
          wrenable_reg_29 = 1'b1;
          wrenable_reg_30 = 1'b1;
          wrenable_reg_31 = 1'b1;
          casez (OUT_MULTIIF_addFloat64Sigs_428528_430078)
            2'b?1 :
              begin
                _next_state = S_10;
              end
            2'b10 :
              begin
                _next_state = S_11;
                wrenable_reg_29 = 1'b0;
                wrenable_reg_30 = 1'b0;
                wrenable_reg_31 = 1'b0;
              end
            default:
              begin
                _next_state = S_27;
                done_port = 1'b1;
                wrenable_reg_29 = 1'b0;
                wrenable_reg_30 = 1'b0;
                wrenable_reg_31 = 1'b0;
              end
          endcase
        end
      S_27 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_0_2 = 1'b1;
          selector_MUX_49_gimple_return_FU_71_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_11 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_28 = 1'b1;
          _next_state = S_12;
        end
      S_12 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1 = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0 = 1'b1;
          _next_state = S_13;
          done_port = 1'b1;
        end
      S_13 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_1_0 = 1'b1;
          _next_state = S_0;
        end
      S_10 :
        begin
          selector_MUX_190_reg_0_0_0_1 = 1'b1;
          selector_MUX_202_reg_2_0_0_0 = 1'b1;
          selector_MUX_216_reg_32_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_32 = 1'b1;
          _next_state = S_8;
        end
      S_1 :
        begin
          wrenable_reg_40 = 1'b1;
          wrenable_reg_41 = 1'b1;
          wrenable_reg_42 = 1'b1;
          casez (OUT_MULTIIF_addFloat64Sigs_428528_430088)
            2'b?1 :
              begin
                _next_state = S_6;
              end
            2'b10 :
              begin
                _next_state = S_3;
                wrenable_reg_40 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
              end
            default:
              begin
                _next_state = S_26;
                done_port = 1'b1;
                wrenable_reg_40 = 1'b0;
                wrenable_reg_41 = 1'b0;
                wrenable_reg_42 = 1'b0;
              end
          endcase
        end
      S_26 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_0_1 = 1'b1;
          _next_state = S_0;
        end
      S_3 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_39 = 1'b1;
          _next_state = S_4;
        end
      S_4 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0 = 1'b1;
          _next_state = S_5;
          done_port = 1'b1;
        end
      S_5 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_1_0 = 1'b1;
          _next_state = S_0;
        end
      S_6 :
        begin
          selector_MUX_190_reg_0_0_0_1 = 1'b1;
          selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0 = 1'b1;
          selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_43 = 1'b1;
          wrenable_reg_44 = 1'b1;
          wrenable_reg_45 = 1'b1;
          if (OUT_CONDITION_addFloat64Sigs_428528_429170 == 1'b1)
            begin
              _next_state = S_8;
              wrenable_reg_43 = 1'b0;
              wrenable_reg_44 = 1'b0;
              wrenable_reg_45 = 1'b0;
            end
          else
            begin
              _next_state = S_7;
              selector_MUX_190_reg_0_0_0_1 = 1'b0;
              wrenable_reg_0 = 1'b0;
            end
        end
      S_7 :
        begin
          selector_MUX_190_reg_0_0_0_0 = 1'b1;
          selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0 = 1'b1;
          selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          _next_state = S_8;
        end
      S_8 :
        begin
          selector_MUX_231_reg_46_0_0_0 = 1'b1;
          selector_MUX_232_reg_47_0_0_0 = 1'b1;
          wrenable_reg_46 = 1'b1;
          wrenable_reg_47 = 1'b1;
          _next_state = S_17;
        end
      S_17 :
        begin
          selector_MUX_238_reg_52_0_0_0 = 1'b1;
          wrenable_reg_48 = 1'b1;
          wrenable_reg_49 = 1'b1;
          wrenable_reg_50 = 1'b1;
          wrenable_reg_52 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_54 = 1'b1;
          casez (OUT_MULTIIF_addFloat64Sigs_428528_430767)
            3'b??1 :
              begin
                _next_state = S_18;
                selector_MUX_238_reg_52_0_0_0 = 1'b0;
                wrenable_reg_48 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_52 = 1'b0;
                wrenable_reg_53 = 1'b0;
                wrenable_reg_54 = 1'b0;
              end
            3'b?10 :
              begin
                _next_state = S_21;
                done_port = 1'b1;
                wrenable_reg_48 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_50 = 1'b0;
              end
            3'b100 :
              begin
                _next_state = S_22;
                selector_MUX_238_reg_52_0_0_0 = 1'b0;
                wrenable_reg_48 = 1'b0;
                wrenable_reg_52 = 1'b0;
                wrenable_reg_53 = 1'b0;
                wrenable_reg_54 = 1'b0;
              end
            default:
              begin
                _next_state = S_24;
                selector_MUX_238_reg_52_0_0_0 = 1'b0;
                wrenable_reg_49 = 1'b0;
                wrenable_reg_50 = 1'b0;
                wrenable_reg_52 = 1'b0;
                wrenable_reg_53 = 1'b0;
                wrenable_reg_54 = 1'b0;
              end
          endcase
        end
      S_24 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          selector_MUX_237_reg_51_0_0_0 = 1'b1;
          selector_MUX_238_reg_52_0_0_1 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_52 = 1'b1;
          _next_state = S_23;
        end
      S_22 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          selector_MUX_233_reg_48_0_0_0 = 1'b1;
          wrenable_reg_46 = 1'b1;
          wrenable_reg_48 = 1'b1;
          wrenable_reg_51 = 1'b1;
          wrenable_reg_52 = 1'b1;
          _next_state = S_23;
        end
      S_23 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_239_reg_53_0_0_0 = 1'b1;
          selector_MUX_240_reg_54_0_0_0 = 1'b1;
          wrenable_reg_53 = 1'b1;
          wrenable_reg_54 = 1'b1;
          _next_state = S_21;
          done_port = 1'b1;
        end
      S_21 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_1_1 = 1'b1;
          _next_state = S_0;
        end
      S_18 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD = 1'b1;
          wrenable_reg_55 = 1'b1;
          _next_state = S_19;
        end
      S_19 :
        begin
          fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE = 1'b1;
          selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2 = 1'b1;
          _next_state = S_20;
          done_port = 1'b1;
        end
      S_20 :
        begin
          selector_MUX_49_gimple_return_FU_71_i0_0_0_0 = 1'b1;
          selector_MUX_49_gimple_return_FU_71_i0_0_1_0 = 1'b1;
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

// Top component for addFloat64Sigs
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module _addFloat64Sigs(clock,
  reset,
  start_port,
  done_port,
  a,
  b,
  zSign,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [63:0] a;
  input [63:0] b;
  input [31:0] zSign;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire OUT_CONDITION_addFloat64Sigs_428528_428625;
  wire OUT_CONDITION_addFloat64Sigs_428528_429170;
  wire [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430065;
  wire [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430078;
  wire [1:0] OUT_MULTIIF_addFloat64Sigs_428528_430088;
  wire [2:0] OUT_MULTIIF_addFloat64Sigs_428528_430767;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD;
  wire fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2;
  wire selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0;
  wire selector_MUX_190_reg_0_0_0_0;
  wire selector_MUX_190_reg_0_0_0_1;
  wire selector_MUX_202_reg_2_0_0_0;
  wire selector_MUX_216_reg_32_0_0_0;
  wire selector_MUX_231_reg_46_0_0_0;
  wire selector_MUX_231_reg_46_0_0_1;
  wire selector_MUX_232_reg_47_0_0_0;
  wire selector_MUX_233_reg_48_0_0_0;
  wire selector_MUX_237_reg_51_0_0_0;
  wire selector_MUX_238_reg_52_0_0_0;
  wire selector_MUX_238_reg_52_0_0_1;
  wire selector_MUX_239_reg_53_0_0_0;
  wire selector_MUX_240_reg_54_0_0_0;
  wire selector_MUX_49_gimple_return_FU_71_i0_0_0_0;
  wire selector_MUX_49_gimple_return_FU_71_i0_0_0_1;
  wire selector_MUX_49_gimple_return_FU_71_i0_0_0_2;
  wire selector_MUX_49_gimple_return_FU_71_i0_0_1_0;
  wire selector_MUX_49_gimple_return_FU_71_i0_0_1_1;
  wire selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0;
  wire selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0;
  wire selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0;
  wire selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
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
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller_addFloat64Sigs Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .selector_MUX_190_reg_0_0_0_0(selector_MUX_190_reg_0_0_0_0),
    .selector_MUX_190_reg_0_0_0_1(selector_MUX_190_reg_0_0_0_1),
    .selector_MUX_202_reg_2_0_0_0(selector_MUX_202_reg_2_0_0_0),
    .selector_MUX_216_reg_32_0_0_0(selector_MUX_216_reg_32_0_0_0),
    .selector_MUX_231_reg_46_0_0_0(selector_MUX_231_reg_46_0_0_0),
    .selector_MUX_231_reg_46_0_0_1(selector_MUX_231_reg_46_0_0_1),
    .selector_MUX_232_reg_47_0_0_0(selector_MUX_232_reg_47_0_0_0),
    .selector_MUX_233_reg_48_0_0_0(selector_MUX_233_reg_48_0_0_0),
    .selector_MUX_237_reg_51_0_0_0(selector_MUX_237_reg_51_0_0_0),
    .selector_MUX_238_reg_52_0_0_0(selector_MUX_238_reg_52_0_0_0),
    .selector_MUX_238_reg_52_0_0_1(selector_MUX_238_reg_52_0_0_1),
    .selector_MUX_239_reg_53_0_0_0(selector_MUX_239_reg_53_0_0_0),
    .selector_MUX_240_reg_54_0_0_0(selector_MUX_240_reg_54_0_0_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_0(selector_MUX_49_gimple_return_FU_71_i0_0_0_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_1(selector_MUX_49_gimple_return_FU_71_i0_0_0_1),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_2(selector_MUX_49_gimple_return_FU_71_i0_0_0_2),
    .selector_MUX_49_gimple_return_FU_71_i0_0_1_0(selector_MUX_49_gimple_return_FU_71_i0_0_1_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_1_1(selector_MUX_49_gimple_return_FU_71_i0_0_1_1),
    .selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0(selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0),
    .selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0(selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0),
    .selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0(selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0),
    .selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0(selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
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
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION_addFloat64Sigs_428528_428625(OUT_CONDITION_addFloat64Sigs_428528_428625),
    .OUT_CONDITION_addFloat64Sigs_428528_429170(OUT_CONDITION_addFloat64Sigs_428528_429170),
    .OUT_MULTIIF_addFloat64Sigs_428528_430065(OUT_MULTIIF_addFloat64Sigs_428528_430065),
    .OUT_MULTIIF_addFloat64Sigs_428528_430078(OUT_MULTIIF_addFloat64Sigs_428528_430078),
    .OUT_MULTIIF_addFloat64Sigs_428528_430088(OUT_MULTIIF_addFloat64Sigs_428528_430088),
    .OUT_MULTIIF_addFloat64Sigs_428528_430767(OUT_MULTIIF_addFloat64Sigs_428528_430767),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_addFloat64Sigs #(.MEM_var_428685_428528(1024)) Datapath_i (.return_port(return_port),
    .OUT_CONDITION_addFloat64Sigs_428528_428625(OUT_CONDITION_addFloat64Sigs_428528_428625),
    .OUT_CONDITION_addFloat64Sigs_428528_429170(OUT_CONDITION_addFloat64Sigs_428528_429170),
    .OUT_MULTIIF_addFloat64Sigs_428528_430065(OUT_MULTIIF_addFloat64Sigs_428528_430065),
    .OUT_MULTIIF_addFloat64Sigs_428528_430078(OUT_MULTIIF_addFloat64Sigs_428528_430078),
    .OUT_MULTIIF_addFloat64Sigs_428528_430088(OUT_MULTIIF_addFloat64Sigs_428528_430088),
    .OUT_MULTIIF_addFloat64Sigs_428528_430767(OUT_MULTIIF_addFloat64Sigs_428528_430767),
    .clock(clock),
    .reset(reset),
    .in_port_a(a),
    .in_port_b(b),
    .in_port_zSign(zSign),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_LOAD),
    .fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE(fuselector_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_STORE),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_0),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_1),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_0_2),
    .selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0(selector_MUX_0_ARRAY_1D_STD_DISTRAM_NN_SDS_0_i0_0_1_0),
    .selector_MUX_190_reg_0_0_0_0(selector_MUX_190_reg_0_0_0_0),
    .selector_MUX_190_reg_0_0_0_1(selector_MUX_190_reg_0_0_0_1),
    .selector_MUX_202_reg_2_0_0_0(selector_MUX_202_reg_2_0_0_0),
    .selector_MUX_216_reg_32_0_0_0(selector_MUX_216_reg_32_0_0_0),
    .selector_MUX_231_reg_46_0_0_0(selector_MUX_231_reg_46_0_0_0),
    .selector_MUX_231_reg_46_0_0_1(selector_MUX_231_reg_46_0_0_1),
    .selector_MUX_232_reg_47_0_0_0(selector_MUX_232_reg_47_0_0_0),
    .selector_MUX_233_reg_48_0_0_0(selector_MUX_233_reg_48_0_0_0),
    .selector_MUX_237_reg_51_0_0_0(selector_MUX_237_reg_51_0_0_0),
    .selector_MUX_238_reg_52_0_0_0(selector_MUX_238_reg_52_0_0_0),
    .selector_MUX_238_reg_52_0_0_1(selector_MUX_238_reg_52_0_0_1),
    .selector_MUX_239_reg_53_0_0_0(selector_MUX_239_reg_53_0_0_0),
    .selector_MUX_240_reg_54_0_0_0(selector_MUX_240_reg_54_0_0_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_0(selector_MUX_49_gimple_return_FU_71_i0_0_0_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_1(selector_MUX_49_gimple_return_FU_71_i0_0_0_1),
    .selector_MUX_49_gimple_return_FU_71_i0_0_0_2(selector_MUX_49_gimple_return_FU_71_i0_0_0_2),
    .selector_MUX_49_gimple_return_FU_71_i0_0_1_0(selector_MUX_49_gimple_return_FU_71_i0_0_1_0),
    .selector_MUX_49_gimple_return_FU_71_i0_0_1_1(selector_MUX_49_gimple_return_FU_71_i0_0_1_1),
    .selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0(selector_MUX_515_ui_lshift_expr_FU_64_64_64_159_i0_0_0_0),
    .selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0(selector_MUX_516_ui_lshift_expr_FU_64_64_64_159_i0_1_0_0),
    .selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0(selector_MUX_605_ui_rshift_expr_FU_64_64_64_179_i0_0_0_0),
    .selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0(selector_MUX_606_ui_rshift_expr_FU_64_64_64_179_i0_1_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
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

// Minimal interface for function: addFloat64Sigs
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module addFloat64Sigs(clock,
  reset,
  start_port,
  a,
  b,
  zSign,
  done_port,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [63:0] a;
  input [63:0] b;
  input [31:0] zSign;
  // OUT
  output done_port;
  output [63:0] return_port;
  // Component and signal declarations
  wire [63:0] out_return_port_ui_view_convert_expr_FU;
  
  _addFloat64Sigs _addFloat64Sigs_i0 (.done_port(done_port),
    .return_port(out_return_port_ui_view_convert_expr_FU),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .a(a),
    .b(b),
    .zSign(zSign));
  ui_view_convert_expr_FU #(.BITSIZE_in1(64),
    .BITSIZE_out1(64)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


