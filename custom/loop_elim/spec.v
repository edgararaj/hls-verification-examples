// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-16T11:01:04
// Bambu executed with: /tmp/.mount_bambu-ok8vat/usr/bin/bambu --top-fname=spec --channels-number=4 --print-dot ../spec.c 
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
module ui_mult_expr_FU(clock,
  in1,
  in2,
  out1);
  parameter BITSIZE_in1=1,
    BITSIZE_in2=1,
    BITSIZE_out1=1,
    PIPE_PARAMETER=0;
  // IN
  input clock;
  input [BITSIZE_in1-1:0] in1;
  input [BITSIZE_in2-1:0] in2;
  // OUT
  output [BITSIZE_out1-1:0] out1;
  
  generate
    if(PIPE_PARAMETER==1)
    begin
      reg [BITSIZE_out1-1:0] out1_reg;
      assign out1 = out1_reg;
      always @(posedge clock)
      begin
        out1_reg <= in1 * in2;
      end
    end
    else if(PIPE_PARAMETER>1)
    begin
      reg [BITSIZE_in1-1:0] in1_in;
      reg [BITSIZE_in2-1:0] in2_in;
      wire [BITSIZE_out1-1:0] mult_res;
      reg [BITSIZE_out1-1:0] mul [PIPE_PARAMETER-2:0];
      integer i;
      assign mult_res = in1_in * in2_in;
      always @(posedge clock)
      begin
        in1_in <= in1;
        in2_in <= in2;
        mul[PIPE_PARAMETER-2] <= mult_res;
        for (i=0; i<PIPE_PARAMETER-2; i=i+1)
          mul[i] <= mul[i+1];
      end
      assign out1 = mul[0];
    end
    else
    begin
      assign out1 = in1 * in2;
    end
  endgenerate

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

// Datapath RTL description for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module datapath_spec(clock,
  reset,
  in_port_n,
  return_port,
  selector_MUX_2_gimple_return_FU_43_i0_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_2,
  wrenable_reg_3,
  OUT_CONDITION_spec_428528_428545);
  // IN
  input clock;
  input reset;
  input [31:0] in_port_n;
  input selector_MUX_2_gimple_return_FU_43_i0_0_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_2;
  input wrenable_reg_3;
  // OUT
  output [31:0] return_port;
  output OUT_CONDITION_spec_428528_428545;
  // Component and signal declarations
  wire [31:0] out_MUX_2_gimple_return_FU_43_i0_0_0_0;
  wire out_UUdata_converter_FU_41_i0_fu_spec_428528_428544;
  wire out_const_0;
  wire out_const_1;
  wire [4:0] out_const_10;
  wire [2:0] out_const_11;
  wire [3:0] out_const_12;
  wire [4:0] out_const_13;
  wire [4:0] out_const_14;
  wire [3:0] out_const_15;
  wire [4:0] out_const_16;
  wire [4:0] out_const_17;
  wire [1:0] out_const_18;
  wire [2:0] out_const_19;
  wire [1:0] out_const_2;
  wire [3:0] out_const_20;
  wire [4:0] out_const_21;
  wire [4:0] out_const_22;
  wire [3:0] out_const_23;
  wire [4:0] out_const_24;
  wire [4:0] out_const_25;
  wire [2:0] out_const_26;
  wire [3:0] out_const_27;
  wire [4:0] out_const_28;
  wire [4:0] out_const_29;
  wire [2:0] out_const_3;
  wire [3:0] out_const_30;
  wire [4:0] out_const_31;
  wire [4:0] out_const_32;
  wire [30:0] out_const_33;
  wire [31:0] out_const_34;
  wire [3:0] out_const_4;
  wire [4:0] out_const_5;
  wire [32:0] out_const_6;
  wire [4:0] out_const_7;
  wire [3:0] out_const_8;
  wire [4:0] out_const_9;
  wire [31:0] out_conv_out_const_0_1_32;
  wire out_lut_expr_FU_34_i0_fu_spec_428528_428940;
  wire out_lut_expr_FU_35_i0_fu_spec_428528_428943;
  wire out_lut_expr_FU_36_i0_fu_spec_428528_428946;
  wire out_lut_expr_FU_37_i0_fu_spec_428528_428949;
  wire out_lut_expr_FU_38_i0_fu_spec_428528_428952;
  wire out_lut_expr_FU_39_i0_fu_spec_428528_428955;
  wire out_lut_expr_FU_40_i0_fu_spec_428528_428607;
  wire out_read_cond_FU_42_i0_fu_spec_428528_428545;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_1_reg_1;
  wire [30:0] out_reg_2_reg_2;
  wire [30:0] out_reg_3_reg_3;
  wire [0:0] out_ui_bit_and_expr_FU_1_0_1_44_i0_fu_spec_428528_428628;
  wire [30:0] out_ui_bit_and_expr_FU_32_0_32_45_i0_fu_spec_428528_428563;
  wire [31:0] out_ui_bit_ior_concat_expr_FU_46_i0_fu_spec_428528_428559;
  wire out_ui_extract_bit_expr_FU_10_i0_fu_spec_428528_428844;
  wire out_ui_extract_bit_expr_FU_11_i0_fu_spec_428528_428848;
  wire out_ui_extract_bit_expr_FU_12_i0_fu_spec_428528_428852;
  wire out_ui_extract_bit_expr_FU_13_i0_fu_spec_428528_428856;
  wire out_ui_extract_bit_expr_FU_14_i0_fu_spec_428528_428860;
  wire out_ui_extract_bit_expr_FU_15_i0_fu_spec_428528_428864;
  wire out_ui_extract_bit_expr_FU_16_i0_fu_spec_428528_428868;
  wire out_ui_extract_bit_expr_FU_17_i0_fu_spec_428528_428872;
  wire out_ui_extract_bit_expr_FU_18_i0_fu_spec_428528_428876;
  wire out_ui_extract_bit_expr_FU_19_i0_fu_spec_428528_428880;
  wire out_ui_extract_bit_expr_FU_20_i0_fu_spec_428528_428884;
  wire out_ui_extract_bit_expr_FU_21_i0_fu_spec_428528_428888;
  wire out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428892;
  wire out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428896;
  wire out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428900;
  wire out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428904;
  wire out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428908;
  wire out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428912;
  wire out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_428916;
  wire out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_428920;
  wire out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428812;
  wire out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_428924;
  wire out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_428928;
  wire out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_428932;
  wire out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_428936;
  wire out_ui_extract_bit_expr_FU_3_i0_fu_spec_428528_428816;
  wire out_ui_extract_bit_expr_FU_4_i0_fu_spec_428528_428820;
  wire out_ui_extract_bit_expr_FU_5_i0_fu_spec_428528_428824;
  wire out_ui_extract_bit_expr_FU_6_i0_fu_spec_428528_428828;
  wire out_ui_extract_bit_expr_FU_7_i0_fu_spec_428528_428832;
  wire out_ui_extract_bit_expr_FU_8_i0_fu_spec_428528_428836;
  wire out_ui_extract_bit_expr_FU_9_i0_fu_spec_428528_428840;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_47_i0_fu_spec_428528_428558;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_48_i0_fu_spec_428528_428625;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_48_i1_fu_spec_428528_428641;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_48_i2_fu_spec_428528_428648;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_48_i3_fu_spec_428528_428656;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_49_i0_fu_spec_428528_428561;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_50_i0_fu_spec_428528_428560;
  wire [30:0] out_ui_plus_expr_FU_32_0_32_51_i0_fu_spec_428528_428622;
  wire [30:0] out_ui_plus_expr_FU_32_0_32_51_i1_fu_spec_428528_428653;
  wire [30:0] out_ui_plus_expr_FU_32_32_32_52_i0_fu_spec_428528_428638;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_53_i0_fu_spec_428528_428618;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_53_i1_fu_spec_428528_428633;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_53_i2_fu_spec_428528_428636;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_53_i3_fu_spec_428528_428644;
  wire [30:0] out_ui_rshift_expr_FU_32_0_32_53_i4_fu_spec_428528_428651;
  
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_2_gimple_return_FU_43_i0_0_0_0 (.out1(out_MUX_2_gimple_return_FU_43_i0_0_0_0),
    .sel(selector_MUX_2_gimple_return_FU_43_i0_0_0_0),
    .in1(out_conv_out_const_0_1_32),
    .in2(out_ui_lshift_expr_FU_32_0_32_48_i3_fu_spec_428528_428656));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10011)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10100)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10101)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10110)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10111)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1100)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11000)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11001)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1101)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11010)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11011)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1110)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11100)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11101)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11110)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(31),
    .value(31'b1111111111111111111111111111111)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(32),
    .value(32'b11111111111111111111111111111111)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(33),
    .value(33'b100000000000000000000000000000000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10001)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10010)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428544 (.out1(out_UUdata_converter_FU_41_i0_fu_spec_428528_428544),
    .in1(out_lut_expr_FU_40_i0_fu_spec_428528_428607));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428545 (.out1(out_read_cond_FU_42_i0_fu_spec_428528_428545),
    .in1(out_UUdata_converter_FU_41_i0_fu_spec_428528_428544));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428558 (.out1(out_ui_lshift_expr_FU_32_0_32_47_i0_fu_spec_428528_428558),
    .in1(in_port_n),
    .in2(out_const_1));
  ui_bit_ior_concat_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_in3(1),
    .BITSIZE_out1(32),
    .OFFSET_PARAMETER(1)) fu_spec_428528_428559 (.out1(out_ui_bit_ior_concat_expr_FU_46_i0_fu_spec_428528_428559),
    .in1(out_ui_lshift_expr_FU_32_0_32_48_i0_fu_spec_428528_428625),
    .in2(out_ui_bit_and_expr_FU_1_0_1_44_i0_fu_spec_428528_428628),
    .in3(out_const_1));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_spec_428528_428560 (.out1(out_ui_plus_expr_FU_32_0_32_50_i0_fu_spec_428528_428560),
    .in1(in_port_n),
    .in2(out_const_34));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) fu_spec_428528_428561 (.out1(out_ui_mult_expr_FU_32_32_32_0_49_i0_fu_spec_428528_428561),
    .clock(clock),
    .in1(out_reg_0_reg_0),
    .in2(out_reg_1_reg_1));
  ui_bit_and_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_spec_428528_428563 (.out1(out_ui_bit_and_expr_FU_32_0_32_45_i0_fu_spec_428528_428563),
    .in1(out_ui_rshift_expr_FU_32_0_32_53_i3_fu_spec_428528_428644),
    .in2(out_const_33));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428607 (.out1(out_lut_expr_FU_40_i0_fu_spec_428528_428607),
    .in1(out_const_1),
    .in2(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_428936),
    .in3(out_lut_expr_FU_39_i0_fu_spec_428528_428955),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_spec_428528_428618 (.out1(out_ui_rshift_expr_FU_32_0_32_53_i0_fu_spec_428528_428618),
    .in1(in_port_n),
    .in2(out_const_1));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_spec_428528_428622 (.out1(out_ui_plus_expr_FU_32_0_32_51_i0_fu_spec_428528_428622),
    .in1(out_ui_rshift_expr_FU_32_0_32_53_i0_fu_spec_428528_428618),
    .in2(out_const_33));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428625 (.out1(out_ui_lshift_expr_FU_32_0_32_48_i0_fu_spec_428528_428625),
    .in1(out_ui_plus_expr_FU_32_0_32_51_i0_fu_spec_428528_428622),
    .in2(out_const_1));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_spec_428528_428628 (.out1(out_ui_bit_and_expr_FU_1_0_1_44_i0_fu_spec_428528_428628),
    .in1(in_port_n),
    .in2(out_const_1));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_spec_428528_428633 (.out1(out_ui_rshift_expr_FU_32_0_32_53_i1_fu_spec_428528_428633),
    .in1(out_ui_lshift_expr_FU_32_0_32_47_i0_fu_spec_428528_428558),
    .in2(out_const_1));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_spec_428528_428636 (.out1(out_ui_rshift_expr_FU_32_0_32_53_i2_fu_spec_428528_428636),
    .in1(out_ui_mult_expr_FU_32_32_32_0_49_i0_fu_spec_428528_428561),
    .in2(out_const_1));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_spec_428528_428638 (.out1(out_ui_plus_expr_FU_32_32_32_52_i0_fu_spec_428528_428638),
    .in1(out_reg_2_reg_2),
    .in2(out_reg_3_reg_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428641 (.out1(out_ui_lshift_expr_FU_32_0_32_48_i1_fu_spec_428528_428641),
    .in1(out_ui_plus_expr_FU_32_32_32_52_i0_fu_spec_428528_428638),
    .in2(out_const_1));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_spec_428528_428644 (.out1(out_ui_rshift_expr_FU_32_0_32_53_i3_fu_spec_428528_428644),
    .in1(out_ui_lshift_expr_FU_32_0_32_48_i1_fu_spec_428528_428641),
    .in2(out_const_1));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428648 (.out1(out_ui_lshift_expr_FU_32_0_32_48_i2_fu_spec_428528_428648),
    .in1(out_ui_bit_and_expr_FU_32_0_32_45_i0_fu_spec_428528_428563),
    .in2(out_const_1));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(31),
    .PRECISION(32)) fu_spec_428528_428651 (.out1(out_ui_rshift_expr_FU_32_0_32_53_i4_fu_spec_428528_428651),
    .in1(out_ui_lshift_expr_FU_32_0_32_48_i2_fu_spec_428528_428648),
    .in2(out_const_1));
  ui_plus_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(31),
    .BITSIZE_out1(31)) fu_spec_428528_428653 (.out1(out_ui_plus_expr_FU_32_0_32_51_i1_fu_spec_428528_428653),
    .in1(out_ui_rshift_expr_FU_32_0_32_53_i4_fu_spec_428528_428651),
    .in2(out_const_33));
  ui_lshift_expr_FU #(.BITSIZE_in1(31),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428656 (.out1(out_ui_lshift_expr_FU_32_0_32_48_i3_fu_spec_428528_428656),
    .in1(out_ui_plus_expr_FU_32_0_32_51_i1_fu_spec_428528_428653),
    .in2(out_const_1));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_428812 (.out1(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428812),
    .in1(in_port_n),
    .in2(out_const_0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_428816 (.out1(out_ui_extract_bit_expr_FU_3_i0_fu_spec_428528_428816),
    .in1(in_port_n),
    .in2(out_const_1));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_428820 (.out1(out_ui_extract_bit_expr_FU_4_i0_fu_spec_428528_428820),
    .in1(in_port_n),
    .in2(out_const_2));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_428824 (.out1(out_ui_extract_bit_expr_FU_5_i0_fu_spec_428528_428824),
    .in1(in_port_n),
    .in2(out_const_18));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428828 (.out1(out_ui_extract_bit_expr_FU_6_i0_fu_spec_428528_428828),
    .in1(in_port_n),
    .in2(out_const_3));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428832 (.out1(out_ui_extract_bit_expr_FU_7_i0_fu_spec_428528_428832),
    .in1(in_port_n),
    .in2(out_const_11));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428836 (.out1(out_ui_extract_bit_expr_FU_8_i0_fu_spec_428528_428836),
    .in1(in_port_n),
    .in2(out_const_19));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428840 (.out1(out_ui_extract_bit_expr_FU_9_i0_fu_spec_428528_428840),
    .in1(in_port_n),
    .in2(out_const_26));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428844 (.out1(out_ui_extract_bit_expr_FU_10_i0_fu_spec_428528_428844),
    .in1(in_port_n),
    .in2(out_const_4));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428848 (.out1(out_ui_extract_bit_expr_FU_11_i0_fu_spec_428528_428848),
    .in1(in_port_n),
    .in2(out_const_8));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428852 (.out1(out_ui_extract_bit_expr_FU_12_i0_fu_spec_428528_428852),
    .in1(in_port_n),
    .in2(out_const_12));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428856 (.out1(out_ui_extract_bit_expr_FU_13_i0_fu_spec_428528_428856),
    .in1(in_port_n),
    .in2(out_const_15));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428860 (.out1(out_ui_extract_bit_expr_FU_14_i0_fu_spec_428528_428860),
    .in1(in_port_n),
    .in2(out_const_20));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428864 (.out1(out_ui_extract_bit_expr_FU_15_i0_fu_spec_428528_428864),
    .in1(in_port_n),
    .in2(out_const_23));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428868 (.out1(out_ui_extract_bit_expr_FU_16_i0_fu_spec_428528_428868),
    .in1(in_port_n),
    .in2(out_const_27));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_428872 (.out1(out_ui_extract_bit_expr_FU_17_i0_fu_spec_428528_428872),
    .in1(in_port_n),
    .in2(out_const_30));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428876 (.out1(out_ui_extract_bit_expr_FU_18_i0_fu_spec_428528_428876),
    .in1(in_port_n),
    .in2(out_const_5));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428880 (.out1(out_ui_extract_bit_expr_FU_19_i0_fu_spec_428528_428880),
    .in1(in_port_n),
    .in2(out_const_7));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428884 (.out1(out_ui_extract_bit_expr_FU_20_i0_fu_spec_428528_428884),
    .in1(in_port_n),
    .in2(out_const_9));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428888 (.out1(out_ui_extract_bit_expr_FU_21_i0_fu_spec_428528_428888),
    .in1(in_port_n),
    .in2(out_const_10));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428892 (.out1(out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428892),
    .in1(in_port_n),
    .in2(out_const_13));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428896 (.out1(out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428896),
    .in1(in_port_n),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428900 (.out1(out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428900),
    .in1(in_port_n),
    .in2(out_const_16));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428904 (.out1(out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428904),
    .in1(in_port_n),
    .in2(out_const_17));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428908 (.out1(out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428908),
    .in1(in_port_n),
    .in2(out_const_21));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428912 (.out1(out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428912),
    .in1(in_port_n),
    .in2(out_const_22));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428916 (.out1(out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_428916),
    .in1(in_port_n),
    .in2(out_const_24));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428920 (.out1(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_428920),
    .in1(in_port_n),
    .in2(out_const_25));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428924 (.out1(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_428924),
    .in1(in_port_n),
    .in2(out_const_28));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428928 (.out1(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_428928),
    .in1(in_port_n),
    .in2(out_const_29));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428932 (.out1(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_428932),
    .in1(in_port_n),
    .in2(out_const_31));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_428936 (.out1(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_428936),
    .in1(in_port_n),
    .in2(out_const_32));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428940 (.out1(out_lut_expr_FU_34_i0_fu_spec_428528_428940),
    .in1(out_const_1),
    .in2(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428812),
    .in3(out_ui_extract_bit_expr_FU_3_i0_fu_spec_428528_428816),
    .in4(out_ui_extract_bit_expr_FU_4_i0_fu_spec_428528_428820),
    .in5(out_ui_extract_bit_expr_FU_5_i0_fu_spec_428528_428824),
    .in6(out_ui_extract_bit_expr_FU_6_i0_fu_spec_428528_428828),
    .in7(out_ui_extract_bit_expr_FU_7_i0_fu_spec_428528_428832),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_428943 (.out1(out_lut_expr_FU_35_i0_fu_spec_428528_428943),
    .in1(out_const_6),
    .in2(out_ui_extract_bit_expr_FU_8_i0_fu_spec_428528_428836),
    .in3(out_ui_extract_bit_expr_FU_9_i0_fu_spec_428528_428840),
    .in4(out_ui_extract_bit_expr_FU_10_i0_fu_spec_428528_428844),
    .in5(out_ui_extract_bit_expr_FU_11_i0_fu_spec_428528_428848),
    .in6(out_ui_extract_bit_expr_FU_12_i0_fu_spec_428528_428852),
    .in7(out_lut_expr_FU_34_i0_fu_spec_428528_428940),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_428946 (.out1(out_lut_expr_FU_36_i0_fu_spec_428528_428946),
    .in1(out_const_6),
    .in2(out_ui_extract_bit_expr_FU_13_i0_fu_spec_428528_428856),
    .in3(out_ui_extract_bit_expr_FU_14_i0_fu_spec_428528_428860),
    .in4(out_ui_extract_bit_expr_FU_15_i0_fu_spec_428528_428864),
    .in5(out_ui_extract_bit_expr_FU_16_i0_fu_spec_428528_428868),
    .in6(out_ui_extract_bit_expr_FU_17_i0_fu_spec_428528_428872),
    .in7(out_lut_expr_FU_35_i0_fu_spec_428528_428943),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_428949 (.out1(out_lut_expr_FU_37_i0_fu_spec_428528_428949),
    .in1(out_const_6),
    .in2(out_ui_extract_bit_expr_FU_18_i0_fu_spec_428528_428876),
    .in3(out_ui_extract_bit_expr_FU_19_i0_fu_spec_428528_428880),
    .in4(out_ui_extract_bit_expr_FU_20_i0_fu_spec_428528_428884),
    .in5(out_ui_extract_bit_expr_FU_21_i0_fu_spec_428528_428888),
    .in6(out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428892),
    .in7(out_lut_expr_FU_36_i0_fu_spec_428528_428946),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_428952 (.out1(out_lut_expr_FU_38_i0_fu_spec_428528_428952),
    .in1(out_const_6),
    .in2(out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428896),
    .in3(out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428900),
    .in4(out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428904),
    .in5(out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428908),
    .in6(out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428912),
    .in7(out_lut_expr_FU_37_i0_fu_spec_428528_428949),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_428955 (.out1(out_lut_expr_FU_39_i0_fu_spec_428528_428955),
    .in1(out_const_6),
    .in2(out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_428916),
    .in3(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_428920),
    .in4(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_428924),
    .in5(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_428928),
    .in6(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_428932),
    .in7(out_lut_expr_FU_38_i0_fu_spec_428528_428952),
    .in8(1'b0),
    .in9(1'b0));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_concat_expr_FU_46_i0_fu_spec_428528_428559),
    .wenable(wrenable_reg_0));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_50_i0_fu_spec_428528_428560),
    .wenable(wrenable_reg_1));
  register_SE #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_53_i1_fu_spec_428528_428633),
    .wenable(wrenable_reg_2));
  register_STD #(.BITSIZE_in1(31),
    .BITSIZE_out1(31)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_53_i2_fu_spec_428528_428636),
    .wenable(wrenable_reg_3));
  // io-signal post fix
  assign return_port = out_MUX_2_gimple_return_FU_43_i0_0_0_0;
  assign OUT_CONDITION_spec_428528_428545 = out_read_cond_FU_42_i0_fu_spec_428528_428545;

endmodule

// FSM based controller description for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_spec(done_port,
  selector_MUX_2_gimple_return_FU_43_i0_0_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_2,
  wrenable_reg_3,
  OUT_CONDITION_spec_428528_428545,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_spec_428528_428545;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output selector_MUX_2_gimple_return_FU_43_i0_0_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_2;
  output wrenable_reg_3;
  parameter [3:0] S_0 = 4'b0001,
    S_3 = 4'b1000,
    S_1 = 4'b0010,
    S_2 = 4'b0100;
  reg [3:0] _present_state=S_0, _next_state;
  reg done_port;
  reg selector_MUX_2_gimple_return_FU_43_i0_0_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_2;
  reg wrenable_reg_3;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_0;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    selector_MUX_2_gimple_return_FU_43_i0_0_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_3 = 1'b0;
    case (_present_state)
      S_0 :
        if(start_port == 1'b1)
        begin
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_2 = 1'b1;
          if (OUT_CONDITION_spec_428528_428545 == 1'b1)
            begin
              _next_state = S_1;
            end
          else
            begin
              _next_state = S_3;
              done_port = 1'b1;
              wrenable_reg_0 = 1'b0;
              wrenable_reg_1 = 1'b0;
              wrenable_reg_2 = 1'b0;
            end
        end
        else
        begin
          _next_state = S_0;
        end
      S_3 :
        begin
          selector_MUX_2_gimple_return_FU_43_i0_0_0_0 = 1'b1;
          _next_state = S_0;
        end
      S_1 :
        begin
          wrenable_reg_3 = 1'b1;
          _next_state = S_2;
          done_port = 1'b1;
        end
      S_2 :
        begin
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

// Top component for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module _spec(clock,
  reset,
  start_port,
  done_port,
  n,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] n;
  // OUT
  output done_port;
  output [31:0] return_port;
  // Component and signal declarations
  wire OUT_CONDITION_spec_428528_428545;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire selector_MUX_2_gimple_return_FU_43_i0_0_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_2;
  wire wrenable_reg_3;
  
  controller_spec Controller_i (.done_port(done_delayed_REG_signal_in),
    .selector_MUX_2_gimple_return_FU_43_i0_0_0_0(selector_MUX_2_gimple_return_FU_43_i0_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .OUT_CONDITION_spec_428528_428545(OUT_CONDITION_spec_428528_428545),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_spec Datapath_i (.return_port(return_port),
    .OUT_CONDITION_spec_428528_428545(OUT_CONDITION_spec_428528_428545),
    .clock(clock),
    .reset(reset),
    .in_port_n(n),
    .selector_MUX_2_gimple_return_FU_43_i0_0_0_0(selector_MUX_2_gimple_return_FU_43_i0_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3));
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

// Minimal interface for function: spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module spec(clock,
  reset,
  start_port,
  n,
  done_port,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] n;
  // OUT
  output done_port;
  output [31:0] return_port;
  // Component and signal declarations
  wire [31:0] out_return_port_ui_view_convert_expr_FU;
  
  _spec _spec_i0 (.done_port(done_port),
    .return_port(out_return_port_ui_view_convert_expr_FU),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .n(n));
  ui_view_convert_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


