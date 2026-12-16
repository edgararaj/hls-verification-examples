// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-16T11:08:48
// Bambu executed with: /tmp/.mount_bambu-haermN/usr/bin/bambu --top-fname=spec --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/nested_ifs/spec.c 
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
  in_port_c1,
  in_port_c2,
  in_port_a,
  in_port_b,
  in_port_c,
  in_port_d,
  return_port,
  selector_MUX_1_gimple_return_FU_4_i0_0_0_0,
  wrenable_reg_0,
  OUT_MULTIIF_spec_428528_428629);
  // IN
  input clock;
  input reset;
  input [31:0] in_port_c1;
  input [31:0] in_port_c2;
  input [31:0] in_port_a;
  input [31:0] in_port_b;
  input [31:0] in_port_c;
  input [31:0] in_port_d;
  input selector_MUX_1_gimple_return_FU_4_i0_0_0_0;
  input wrenable_reg_0;
  // OUT
  output [31:0] return_port;
  output [1:0] OUT_MULTIIF_spec_428528_428629;
  // Component and signal declarations
  wire [31:0] out_MUX_1_gimple_return_FU_4_i0_0_0_0;
  wire out_const_0;
  wire [2:0] out_const_1;
  wire out_lut_expr_FU_2_i0_fu_spec_428528_428635;
  wire [1:0] out_multi_read_cond_FU_3_i0_fu_spec_428528_428629;
  wire [31:0] out_reg_0_reg_0;
  wire out_ui_eq_expr_FU_32_0_32_5_i0_fu_spec_428528_428609;
  wire out_ui_eq_expr_FU_32_0_32_5_i1_fu_spec_428528_428612;
  wire [31:0] out_ui_mult_expr_FU_32_32_32_0_6_i0_ui_mult_expr_FU_32_32_32_0_6_i0;
  wire [31:0] out_ui_plus_expr_FU_32_32_32_7_i0_fu_spec_428528_428581;
  
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_gimple_return_FU_4_i0_0_0_0 (.out1(out_MUX_1_gimple_return_FU_4_i0_0_0_0),
    .sel(selector_MUX_1_gimple_return_FU_4_i0_0_0_0),
    .in1(out_reg_0_reg_0),
    .in2(out_ui_mult_expr_FU_32_32_32_0_6_i0_ui_mult_expr_FU_32_32_32_0_6_i0));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_1 (.out1(out_const_1));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) fu_spec_428528_428581 (.out1(out_ui_plus_expr_FU_32_32_32_7_i0_fu_spec_428528_428581),
    .in1(in_port_b),
    .in2(in_port_a));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_spec_428528_428609 (.out1(out_ui_eq_expr_FU_32_0_32_5_i0_fu_spec_428528_428609),
    .in1(in_port_c1),
    .in2(out_const_0));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(1)) fu_spec_428528_428612 (.out1(out_ui_eq_expr_FU_32_0_32_5_i1_fu_spec_428528_428612),
    .in1(in_port_c2),
    .in2(out_const_0));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_spec_428528_428629 (.out1(out_multi_read_cond_FU_3_i0_fu_spec_428528_428629),
    .in1({out_lut_expr_FU_2_i0_fu_spec_428528_428635,
      out_ui_eq_expr_FU_32_0_32_5_i0_fu_spec_428528_428609}));
  lut_expr_FU #(.BITSIZE_in1(3),
    .BITSIZE_out1(1)) fu_spec_428528_428635 (.out1(out_lut_expr_FU_2_i0_fu_spec_428528_428635),
    .in1(out_const_1),
    .in2(out_ui_eq_expr_FU_32_0_32_5_i0_fu_spec_428528_428609),
    .in3(out_ui_eq_expr_FU_32_0_32_5_i1_fu_spec_428528_428612),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_32_32_7_i0_fu_spec_428528_428581),
    .wenable(wrenable_reg_0));
  ui_mult_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .PIPE_PARAMETER(0)) ui_mult_expr_FU_32_32_32_0_6_i0 (.out1(out_ui_mult_expr_FU_32_32_32_0_6_i0_ui_mult_expr_FU_32_32_32_0_6_i0),
    .clock(clock),
    .in1(in_port_d),
    .in2(in_port_c));
  // io-signal post fix
  assign return_port = out_MUX_1_gimple_return_FU_4_i0_0_0_0;
  assign OUT_MULTIIF_spec_428528_428629 = out_multi_read_cond_FU_3_i0_fu_spec_428528_428629;

endmodule

// FSM based controller description for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_spec(done_port,
  selector_MUX_1_gimple_return_FU_4_i0_0_0_0,
  wrenable_reg_0,
  OUT_MULTIIF_spec_428528_428629,
  clock,
  reset,
  start_port);
  // IN
  input [1:0] OUT_MULTIIF_spec_428528_428629;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output selector_MUX_1_gimple_return_FU_4_i0_0_0_0;
  output wrenable_reg_0;
  parameter [3:0] S_0 = 4'b0001,
    S_3 = 4'b1000,
    S_2 = 4'b0100,
    S_1 = 4'b0010;
  reg [3:0] _present_state=S_0, _next_state;
  reg done_port;
  reg selector_MUX_1_gimple_return_FU_4_i0_0_0_0;
  reg wrenable_reg_0;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_0;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    selector_MUX_1_gimple_return_FU_4_i0_0_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    case (_present_state)
      S_0 :
        if(start_port == 1'b1)
        begin
          wrenable_reg_0 = 1'b1;
          casez (OUT_MULTIIF_spec_428528_428629)
            2'b?1 :
              begin
                _next_state = S_1;
                done_port = 1'b1;
                wrenable_reg_0 = 1'b0;
              end
            2'b10 :
              begin
                _next_state = S_2;
                done_port = 1'b1;
                wrenable_reg_0 = 1'b0;
              end
            default:
              begin
                _next_state = S_3;
                done_port = 1'b1;
              end
          endcase
        end
        else
        begin
          _next_state = S_0;
        end
      S_3 :
        begin
          selector_MUX_1_gimple_return_FU_4_i0_0_0_0 = 1'b1;
          _next_state = S_0;
        end
      S_2 :
        begin
          _next_state = S_0;
        end
      S_1 :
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
  c1,
  c2,
  a,
  b,
  c,
  d,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] c1;
  input [31:0] c2;
  input [31:0] a;
  input [31:0] b;
  input [31:0] c;
  input [31:0] d;
  // OUT
  output done_port;
  output [31:0] return_port;
  // Component and signal declarations
  wire [1:0] OUT_MULTIIF_spec_428528_428629;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire selector_MUX_1_gimple_return_FU_4_i0_0_0_0;
  wire wrenable_reg_0;
  
  controller_spec Controller_i (.done_port(done_delayed_REG_signal_in),
    .selector_MUX_1_gimple_return_FU_4_i0_0_0_0(selector_MUX_1_gimple_return_FU_4_i0_0_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .OUT_MULTIIF_spec_428528_428629(OUT_MULTIIF_spec_428528_428629),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_spec Datapath_i (.return_port(return_port),
    .OUT_MULTIIF_spec_428528_428629(OUT_MULTIIF_spec_428528_428629),
    .clock(clock),
    .reset(reset),
    .in_port_c1(c1),
    .in_port_c2(c2),
    .in_port_a(a),
    .in_port_b(b),
    .in_port_c(c),
    .in_port_d(d),
    .selector_MUX_1_gimple_return_FU_4_i0_0_0_0(selector_MUX_1_gimple_return_FU_4_i0_0_0_0),
    .wrenable_reg_0(wrenable_reg_0));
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
  c1,
  c2,
  a,
  b,
  c,
  d,
  done_port,
  return_port);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] c1;
  input [31:0] c2;
  input [31:0] a;
  input [31:0] b;
  input [31:0] c;
  input [31:0] d;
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
    .c1(c1),
    .c2(c2),
    .a(a),
    .b(b),
    .c(c),
    .d(d));
  ui_view_convert_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


