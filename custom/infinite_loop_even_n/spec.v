// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-17T11:19:32
// Bambu executed with: /tmp/.mount_bambu-ZKlnl2/usr/bin/bambu --top-fname=spec --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/custom/infinite_loop_odd_n/spec.c 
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
module BMEMORY_CTRLN(clock,
  in1,
  in2,
  in3,
  in4,
  sel_LOAD,
  sel_STORE,
  out1,
  Min_oe_ram,
  Mout_oe_ram,
  Min_we_ram,
  Mout_we_ram,
  Min_addr_ram,
  Mout_addr_ram,
  M_Rdata_ram,
  Min_Wdata_ram,
  Mout_Wdata_ram,
  Min_data_ram_size,
  Mout_data_ram_size,
  M_DataRdy);
  parameter BITSIZE_in1=1, PORTSIZE_in1=2,
    BITSIZE_in2=1, PORTSIZE_in2=2,
    BITSIZE_in3=1, PORTSIZE_in3=2,
    BITSIZE_in4=1, PORTSIZE_in4=2,
    BITSIZE_sel_LOAD=1, PORTSIZE_sel_LOAD=2,
    BITSIZE_sel_STORE=1, PORTSIZE_sel_STORE=2,
    BITSIZE_out1=1, PORTSIZE_out1=2,
    BITSIZE_Min_oe_ram=1, PORTSIZE_Min_oe_ram=2,
    BITSIZE_Min_we_ram=1, PORTSIZE_Min_we_ram=2,
    BITSIZE_Mout_oe_ram=1, PORTSIZE_Mout_oe_ram=2,
    BITSIZE_Mout_we_ram=1, PORTSIZE_Mout_we_ram=2,
    BITSIZE_M_DataRdy=1, PORTSIZE_M_DataRdy=2,
    BITSIZE_Min_addr_ram=1, PORTSIZE_Min_addr_ram=2,
    BITSIZE_Mout_addr_ram=1, PORTSIZE_Mout_addr_ram=2,
    BITSIZE_M_Rdata_ram=8, PORTSIZE_M_Rdata_ram=2,
    BITSIZE_Min_Wdata_ram=8, PORTSIZE_Min_Wdata_ram=2,
    BITSIZE_Mout_Wdata_ram=8, PORTSIZE_Mout_Wdata_ram=2,
    BITSIZE_Min_data_ram_size=1, PORTSIZE_Min_data_ram_size=2,
    BITSIZE_Mout_data_ram_size=1, PORTSIZE_Mout_data_ram_size=2;
  // IN
  input clock;
  input [(PORTSIZE_in1*BITSIZE_in1)+(-1):0] in1;
  input [(PORTSIZE_in2*BITSIZE_in2)+(-1):0] in2;
  input [(PORTSIZE_in3*BITSIZE_in3)+(-1):0] in3;
  input [PORTSIZE_in4-1:0] in4;
  input [PORTSIZE_sel_LOAD-1:0] sel_LOAD;
  input [PORTSIZE_sel_STORE-1:0] sel_STORE;
  input [PORTSIZE_Min_oe_ram-1:0] Min_oe_ram;
  input [PORTSIZE_Min_we_ram-1:0] Min_we_ram;
  input [(PORTSIZE_Min_addr_ram*BITSIZE_Min_addr_ram)+(-1):0] Min_addr_ram;
  input [(PORTSIZE_M_Rdata_ram*BITSIZE_M_Rdata_ram)+(-1):0] M_Rdata_ram;
  input [(PORTSIZE_Min_Wdata_ram*BITSIZE_Min_Wdata_ram)+(-1):0] Min_Wdata_ram;
  input [(PORTSIZE_Min_data_ram_size*BITSIZE_Min_data_ram_size)+(-1):0] Min_data_ram_size;
  input [PORTSIZE_M_DataRdy-1:0] M_DataRdy;
  // OUT
  output [(PORTSIZE_out1*BITSIZE_out1)+(-1):0] out1;
  output [PORTSIZE_Mout_oe_ram-1:0] Mout_oe_ram;
  output [PORTSIZE_Mout_we_ram-1:0] Mout_we_ram;
  output [(PORTSIZE_Mout_addr_ram*BITSIZE_Mout_addr_ram)+(-1):0] Mout_addr_ram;
  output [(PORTSIZE_Mout_Wdata_ram*BITSIZE_Mout_Wdata_ram)+(-1):0] Mout_Wdata_ram;
  output [(PORTSIZE_Mout_data_ram_size*BITSIZE_Mout_data_ram_size)+(-1):0] Mout_data_ram_size;
  
  parameter max_n_writes = PORTSIZE_sel_STORE > PORTSIZE_Mout_we_ram ? PORTSIZE_sel_STORE : PORTSIZE_Mout_we_ram;
  parameter max_n_reads = PORTSIZE_sel_LOAD > PORTSIZE_Mout_oe_ram ? PORTSIZE_sel_STORE : PORTSIZE_Mout_oe_ram;
  parameter max_n_rw = max_n_writes > max_n_reads ? max_n_writes : max_n_reads;
  wire  [(PORTSIZE_in2*BITSIZE_in2)-1:0] tmp_addr;
  wire [PORTSIZE_sel_LOAD-1:0] int_sel_LOAD;
  wire [PORTSIZE_sel_STORE-1:0] int_sel_STORE;
  assign int_sel_LOAD = sel_LOAD & in4;
  assign int_sel_STORE = sel_STORE & in4;
  assign tmp_addr = in2;
  generate
  genvar i;
    for (i=0; i<max_n_rw; i=i+1)
    begin : L0
      assign Mout_addr_ram[(i+1)*BITSIZE_Mout_addr_ram-1:i*BITSIZE_Mout_addr_ram] = ((i < PORTSIZE_sel_LOAD && int_sel_LOAD[i]) || (i < PORTSIZE_sel_STORE && int_sel_STORE[i])) ? (tmp_addr[(i+1)*BITSIZE_in2-1:i*BITSIZE_in2]) : Min_addr_ram[(i+1)*BITSIZE_Min_addr_ram-1:i*BITSIZE_Min_addr_ram];
    end
    endgenerate
  assign Mout_oe_ram = int_sel_LOAD | Min_oe_ram;
  assign Mout_we_ram = int_sel_STORE | Min_we_ram;
  generate
    for (i=0; i<max_n_reads; i=i+1)
    begin : L1
      assign out1[(i+1)*BITSIZE_out1-1:i*BITSIZE_out1] = M_Rdata_ram[i*BITSIZE_M_Rdata_ram+BITSIZE_out1-1:i*BITSIZE_M_Rdata_ram];
  end
  endgenerate
  generate
    for (i=0; i<max_n_rw; i=i+1)
    begin : L2
      assign Mout_Wdata_ram[(i+1)*BITSIZE_Mout_Wdata_ram-1:i*BITSIZE_Mout_Wdata_ram] = int_sel_STORE[i] ? in1[(i+1)*BITSIZE_in1-1:i*BITSIZE_in1] : Min_Wdata_ram[(i+1)*BITSIZE_Min_Wdata_ram-1:i*BITSIZE_Min_Wdata_ram];
  end
  endgenerate
  generate
    for (i=0; i<max_n_rw; i=i+1)
    begin : L3
      assign Mout_data_ram_size[(i+1)*BITSIZE_Mout_data_ram_size-1:i*BITSIZE_Mout_data_ram_size] = ((i < PORTSIZE_sel_LOAD && int_sel_LOAD[i]) || (i < PORTSIZE_sel_STORE && int_sel_STORE[i])) ? (in3[(i+1)*BITSIZE_in3-1:i*BITSIZE_in3]) : Min_data_ram_size[(i+1)*BITSIZE_Min_data_ram_size-1:i*BITSIZE_Min_data_ram_size];
    end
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
  in_port_b,
  in_port_n,
  return_port,
  M_Rdata_ram,
  M_DataRdy,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size,
  fuselector_BMEMORY_CTRLN_65_i0_LOAD,
  fuselector_BMEMORY_CTRLN_65_i0_STORE,
  fuselector_BMEMORY_CTRLN_65_i1_LOAD,
  fuselector_BMEMORY_CTRLN_65_i1_STORE,
  fuselector_BMEMORY_CTRLN_65_i2_LOAD,
  fuselector_BMEMORY_CTRLN_65_i2_STORE,
  fuselector_BMEMORY_CTRLN_65_i3_LOAD,
  fuselector_BMEMORY_CTRLN_65_i3_STORE,
  selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1,
  selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0,
  selector_MUX_83_reg_0_0_0_0,
  selector_MUX_88_reg_13_0_0_0,
  selector_MUX_88_reg_13_0_0_1,
  selector_MUX_89_reg_14_0_0_0,
  selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0,
  selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0,
  selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1,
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
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_spec_428528_428558,
  OUT_CONDITION_spec_428528_428666,
  OUT_CONDITION_spec_428528_428674,
  OUT_MULTIIF_spec_428528_428793);
  // IN
  input clock;
  input reset;
  input [31:0] in_port_b;
  input [31:0] in_port_n;
  input [127:0] M_Rdata_ram;
  input [3:0] M_DataRdy;
  input [3:0] Min_oe_ram;
  input [3:0] Min_we_ram;
  input [127:0] Min_addr_ram;
  input [127:0] Min_Wdata_ram;
  input [23:0] Min_data_ram_size;
  input fuselector_BMEMORY_CTRLN_65_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_65_i0_STORE;
  input fuselector_BMEMORY_CTRLN_65_i1_LOAD;
  input fuselector_BMEMORY_CTRLN_65_i1_STORE;
  input fuselector_BMEMORY_CTRLN_65_i2_LOAD;
  input fuselector_BMEMORY_CTRLN_65_i2_STORE;
  input fuselector_BMEMORY_CTRLN_65_i3_LOAD;
  input fuselector_BMEMORY_CTRLN_65_i3_STORE;
  input selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1;
  input selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0;
  input selector_MUX_83_reg_0_0_0_0;
  input selector_MUX_88_reg_13_0_0_0;
  input selector_MUX_88_reg_13_0_0_1;
  input selector_MUX_89_reg_14_0_0_0;
  input selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0;
  input selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0;
  input selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1;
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
  input wrenable_reg_2;
  input wrenable_reg_3;
  input wrenable_reg_4;
  input wrenable_reg_5;
  input wrenable_reg_6;
  input wrenable_reg_7;
  input wrenable_reg_8;
  input wrenable_reg_9;
  // OUT
  output [31:0] return_port;
  output [3:0] Mout_oe_ram;
  output [3:0] Mout_we_ram;
  output [127:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [23:0] Mout_data_ram_size;
  output OUT_CONDITION_spec_428528_428558;
  output OUT_CONDITION_spec_428528_428666;
  output OUT_CONDITION_spec_428528_428674;
  output [1:0] OUT_MULTIIF_spec_428528_428793;
  // Component and signal declarations
  wire [31:0] out_BMEMORY_CTRLN_65_i0_BMEMORY_CTRLN_65_i0;
  wire [31:0] out_BMEMORY_CTRLN_65_i1_BMEMORY_CTRLN_65_i0;
  wire [31:0] out_BMEMORY_CTRLN_65_i2_BMEMORY_CTRLN_65_i0;
  wire [31:0] out_BMEMORY_CTRLN_65_i3_BMEMORY_CTRLN_65_i0;
  wire [31:0] out_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1;
  wire [31:0] out_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0;
  wire [31:0] out_MUX_83_reg_0_0_0_0;
  wire [31:0] out_MUX_88_reg_13_0_0_0;
  wire [31:0] out_MUX_88_reg_13_0_0_1;
  wire [31:0] out_MUX_89_reg_14_0_0_0;
  wire [31:0] out_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0;
  wire [31:0] out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0;
  wire [31:0] out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1;
  wire out_UUdata_converter_FU_20_i0_fu_spec_428528_428673;
  wire out_UUdata_converter_FU_54_i0_fu_spec_428528_428665;
  wire out_UUdata_converter_FU_6_i0_fu_spec_428528_428557;
  wire out_const_0;
  wire [6:0] out_const_1;
  wire [4:0] out_const_10;
  wire [4:0] out_const_11;
  wire [2:0] out_const_12;
  wire [3:0] out_const_13;
  wire [4:0] out_const_14;
  wire [4:0] out_const_15;
  wire [3:0] out_const_16;
  wire [4:0] out_const_17;
  wire [4:0] out_const_18;
  wire [1:0] out_const_19;
  wire out_const_2;
  wire [2:0] out_const_20;
  wire [3:0] out_const_21;
  wire [4:0] out_const_22;
  wire [4:0] out_const_23;
  wire [3:0] out_const_24;
  wire [4:0] out_const_25;
  wire [4:0] out_const_26;
  wire [2:0] out_const_27;
  wire [3:0] out_const_28;
  wire [4:0] out_const_29;
  wire [1:0] out_const_3;
  wire [4:0] out_const_30;
  wire [3:0] out_const_31;
  wire [4:0] out_const_32;
  wire [4:0] out_const_33;
  wire [29:0] out_const_34;
  wire [2:0] out_const_4;
  wire [3:0] out_const_5;
  wire [4:0] out_const_6;
  wire [32:0] out_const_7;
  wire [4:0] out_const_8;
  wire [3:0] out_const_9;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [5:0] out_conv_out_const_1_7_6;
  wire [31:0] out_conv_out_const_2_1_32;
  wire out_lut_expr_FU_53_i0_fu_spec_428528_428719;
  wire out_lut_expr_FU_55_i0_fu_spec_428528_429113;
  wire out_lut_expr_FU_56_i0_fu_spec_428528_429116;
  wire out_lut_expr_FU_57_i0_fu_spec_428528_429119;
  wire out_lut_expr_FU_58_i0_fu_spec_428528_429122;
  wire out_lut_expr_FU_59_i0_fu_spec_428528_429125;
  wire out_lut_expr_FU_60_i0_fu_spec_428528_429128;
  wire out_lut_expr_FU_61_i0_fu_spec_428528_428796;
  wire out_lut_expr_FU_62_i0_fu_spec_428528_429132;
  wire out_lut_expr_FU_63_i0_fu_spec_428528_428799;
  wire [1:0] out_multi_read_cond_FU_64_i0_fu_spec_428528_428793;
  wire out_read_cond_FU_14_i0_fu_spec_428528_428666;
  wire out_read_cond_FU_21_i0_fu_spec_428528_428674;
  wire out_read_cond_FU_7_i0_fu_spec_428528_428558;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_10_reg_10;
  wire [31:0] out_reg_11_reg_11;
  wire [31:0] out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [31:0] out_reg_14_reg_14;
  wire [31:0] out_reg_15_reg_15;
  wire [31:0] out_reg_16_reg_16;
  wire out_reg_17_reg_17;
  wire [31:0] out_reg_18_reg_18;
  wire [1:0] out_reg_1_reg_1;
  wire out_reg_2_reg_2;
  wire [29:0] out_reg_3_reg_3;
  wire [31:0] out_reg_4_reg_4;
  wire [31:0] out_reg_5_reg_5;
  wire [31:0] out_reg_6_reg_6;
  wire [31:0] out_reg_7_reg_7;
  wire out_reg_8_reg_8;
  wire [31:0] out_reg_9_reg_9;
  wire [29:0] out_ui_bit_and_expr_FU_32_0_32_66_i0_fu_spec_428528_428678;
  wire [1:0] out_ui_bit_and_expr_FU_8_0_8_67_i0_fu_spec_428528_428661;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_68_i0_fu_spec_428528_428606;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_69_i0_fu_spec_428528_428618;
  wire [29:0] out_ui_bit_ior_expr_FU_32_0_32_70_i0_fu_spec_428528_428631;
  wire out_ui_eq_expr_FU_32_32_32_71_i0_fu_spec_428528_428714;
  wire out_ui_eq_expr_FU_32_32_32_71_i1_fu_spec_428528_428733;
  wire out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428977;
  wire out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428981;
  wire out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428985;
  wire out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428989;
  wire out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428993;
  wire out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428997;
  wire out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_429001;
  wire out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429005;
  wire out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428973;
  wire out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429009;
  wire out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429013;
  wire out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429017;
  wire out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429021;
  wire out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429025;
  wire out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429029;
  wire out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429033;
  wire out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429037;
  wire out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429041;
  wire out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429045;
  wire out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429049;
  wire out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429053;
  wire out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429057;
  wire out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429061;
  wire out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429065;
  wire out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429069;
  wire out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429073;
  wire out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429077;
  wire out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429081;
  wire out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429085;
  wire out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429089;
  wire out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429093;
  wire out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429097;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i0_fu_spec_428528_428708;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i1_fu_spec_428528_428725;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i2_fu_spec_428528_428727;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i3_fu_spec_428528_428729;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i4_fu_spec_428528_428731;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i5_fu_spec_428528_428773;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_72_i6_fu_spec_428528_428786;
  wire out_ui_lt_expr_FU_32_0_32_73_i0_fu_spec_428528_428722;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i0_fu_spec_428528_428553;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i1_fu_spec_428528_428555;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i2_fu_spec_428528_428556;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i3_fu_spec_428528_428595;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i4_fu_spec_428528_428608;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i5_fu_spec_428528_428621;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_74_i6_fu_spec_428528_428634;
  wire [29:0] out_ui_plus_expr_FU_32_0_32_75_i0_fu_spec_428528_428770;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_76_i0_fu_spec_428528_428551;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_76_i1_fu_spec_428528_428584;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_76_i2_fu_spec_428528_428602;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_76_i3_fu_spec_428528_428614;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_76_i4_fu_spec_428528_428627;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_77_i0_fu_spec_428528_428765;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_77_i1_fu_spec_428528_428776;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_77_i2_fu_spec_428528_428779;
  wire [29:0] out_ui_rshift_expr_FU_32_0_32_77_i3_fu_spec_428528_428782;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  
  BMEMORY_CTRLN #(.BITSIZE_in1(32),
    .PORTSIZE_in1(4),
    .BITSIZE_in2(32),
    .PORTSIZE_in2(4),
    .BITSIZE_in3(6),
    .PORTSIZE_in3(4),
    .BITSIZE_in4(1),
    .PORTSIZE_in4(4),
    .BITSIZE_sel_LOAD(1),
    .PORTSIZE_sel_LOAD(4),
    .BITSIZE_sel_STORE(1),
    .PORTSIZE_sel_STORE(4),
    .BITSIZE_out1(32),
    .PORTSIZE_out1(4),
    .BITSIZE_Min_oe_ram(1),
    .PORTSIZE_Min_oe_ram(4),
    .BITSIZE_Min_we_ram(1),
    .PORTSIZE_Min_we_ram(4),
    .BITSIZE_Mout_oe_ram(1),
    .PORTSIZE_Mout_oe_ram(4),
    .BITSIZE_Mout_we_ram(1),
    .PORTSIZE_Mout_we_ram(4),
    .BITSIZE_M_DataRdy(1),
    .PORTSIZE_M_DataRdy(4),
    .BITSIZE_Min_addr_ram(32),
    .PORTSIZE_Min_addr_ram(4),
    .BITSIZE_Mout_addr_ram(32),
    .PORTSIZE_Mout_addr_ram(4),
    .BITSIZE_M_Rdata_ram(32),
    .PORTSIZE_M_Rdata_ram(4),
    .BITSIZE_Min_Wdata_ram(32),
    .PORTSIZE_Min_Wdata_ram(4),
    .BITSIZE_Mout_Wdata_ram(32),
    .PORTSIZE_Mout_Wdata_ram(4),
    .BITSIZE_Min_data_ram_size(6),
    .PORTSIZE_Min_data_ram_size(4),
    .BITSIZE_Mout_data_ram_size(6),
    .PORTSIZE_Mout_data_ram_size(4)) BMEMORY_CTRLN_65_i0 (.out1({out_BMEMORY_CTRLN_65_i3_BMEMORY_CTRLN_65_i0,
      out_BMEMORY_CTRLN_65_i2_BMEMORY_CTRLN_65_i0,
      out_BMEMORY_CTRLN_65_i1_BMEMORY_CTRLN_65_i0,
      out_BMEMORY_CTRLN_65_i0_BMEMORY_CTRLN_65_i0}),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .in1({out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3,
      out_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0,
      out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2,
      out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5}),
    .in2({out_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0,
      out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1,
      out_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0,
      out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1}),
    .in3({out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6}),
    .in4({out_const_2,
      out_const_2,
      out_const_2,
      out_const_2}),
    .sel_LOAD({fuselector_BMEMORY_CTRLN_65_i3_LOAD,
      fuselector_BMEMORY_CTRLN_65_i2_LOAD,
      fuselector_BMEMORY_CTRLN_65_i1_LOAD,
      fuselector_BMEMORY_CTRLN_65_i0_LOAD}),
    .sel_STORE({fuselector_BMEMORY_CTRLN_65_i3_STORE,
      fuselector_BMEMORY_CTRLN_65_i2_STORE,
      fuselector_BMEMORY_CTRLN_65_i1_STORE,
      fuselector_BMEMORY_CTRLN_65_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_13_BMEMORY_CTRLN_65_i3_1_0_0 (.out1(out_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0),
    .sel(selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0),
    .in1(out_reg_5_reg_5),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_76_i4_fu_spec_428528_428627));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_65_i0_1_0_0 (.out1(out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0),
    .in1(out_reg_7_reg_7),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_76_i0_fu_spec_428528_428551));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_65_i0_1_0_1 (.out1(out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i1_fu_spec_428528_428584),
    .in2(out_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_BMEMORY_CTRLN_65_i1_1_0_0 (.out1(out_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0),
    .sel(selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0),
    .in1(out_reg_4_reg_4),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_76_i2_fu_spec_428528_428602));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_83_reg_0_0_0_0 (.out1(out_MUX_83_reg_0_0_0_0),
    .sel(selector_MUX_83_reg_0_0_0_0),
    .in1(out_ui_lshift_expr_FU_32_0_32_72_i5_fu_spec_428528_428773),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_88_reg_13_0_0_0 (.out1(out_MUX_88_reg_13_0_0_0),
    .sel(selector_MUX_88_reg_13_0_0_0),
    .in1(out_reg_15_reg_15),
    .in2(out_reg_0_reg_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_88_reg_13_0_0_1 (.out1(out_MUX_88_reg_13_0_0_1),
    .sel(selector_MUX_88_reg_13_0_0_1),
    .in1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in2(out_MUX_88_reg_13_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_89_reg_14_0_0_0 (.out1(out_MUX_89_reg_14_0_0_0),
    .sel(selector_MUX_89_reg_14_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i2_fu_spec_428528_428556),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_8_BMEMORY_CTRLN_65_i2_0_0_0 (.out1(out_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0),
    .sel(selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_9_BMEMORY_CTRLN_65_i2_1_0_0 (.out1(out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0),
    .sel(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0),
    .in1(out_reg_6_reg_6),
    .in2(out_reg_16_reg_16));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_9_BMEMORY_CTRLN_65_i2_1_0_1 (.out1(out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1),
    .sel(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i3_fu_spec_428528_428614),
    .in2(out_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_reg_18_reg_18));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_12_reg_12));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_reg_11_reg_11));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_10_reg_10));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_9_reg_9));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b0)) const_0 (.out1(out_const_0));
  constant_value #(.BITSIZE_out1(7),
    .value(7'b0100000)) const_1 (.out1(out_const_1));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10010)) const_10 (.out1(out_const_10));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10011)) const_11 (.out1(out_const_11));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b101)) const_12 (.out1(out_const_12));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1010)) const_13 (.out1(out_const_13));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10100)) const_14 (.out1(out_const_14));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10101)) const_15 (.out1(out_const_15));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1011)) const_16 (.out1(out_const_16));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10110)) const_17 (.out1(out_const_17));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10111)) const_18 (.out1(out_const_18));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b11)) const_19 (.out1(out_const_19));
  constant_value #(.BITSIZE_out1(1),
    .value(1'b1)) const_2 (.out1(out_const_2));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b110)) const_20 (.out1(out_const_20));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1100)) const_21 (.out1(out_const_21));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11000)) const_22 (.out1(out_const_22));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11001)) const_23 (.out1(out_const_23));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1101)) const_24 (.out1(out_const_24));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11010)) const_25 (.out1(out_const_25));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11011)) const_26 (.out1(out_const_26));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b111)) const_27 (.out1(out_const_27));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1110)) const_28 (.out1(out_const_28));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11100)) const_29 (.out1(out_const_29));
  constant_value #(.BITSIZE_out1(2),
    .value(2'b10)) const_3 (.out1(out_const_3));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11101)) const_30 (.out1(out_const_30));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1111)) const_31 (.out1(out_const_31));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11110)) const_32 (.out1(out_const_32));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b11111)) const_33 (.out1(out_const_33));
  constant_value #(.BITSIZE_out1(30),
    .value(30'b111111111111111111111111111111)) const_34 (.out1(out_const_34));
  constant_value #(.BITSIZE_out1(3),
    .value(3'b100)) const_4 (.out1(out_const_4));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1000)) const_5 (.out1(out_const_5));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10000)) const_6 (.out1(out_const_6));
  constant_value #(.BITSIZE_out1(33),
    .value(33'b100000000000000000000000000000000)) const_7 (.out1(out_const_7));
  constant_value #(.BITSIZE_out1(5),
    .value(5'b10001)) const_8 (.out1(out_const_8));
  constant_value #(.BITSIZE_out1(4),
    .value(4'b1001)) const_9 (.out1(out_const_9));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_0_1_32 (.out1(out_conv_out_const_0_1_32),
    .in1(out_const_0));
  UUdata_converter_FU #(.BITSIZE_in1(7),
    .BITSIZE_out1(6)) conv_out_const_1_7_6 (.out1(out_conv_out_const_1_7_6),
    .in1(out_const_1));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(32)) conv_out_const_2_1_32 (.out1(out_conv_out_const_2_1_32),
    .in1(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428551 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_76_i0_fu_spec_428528_428551),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_72_i0_fu_spec_428528_428708));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428553 (.out1(out_ui_plus_expr_FU_32_0_32_74_i0_fu_spec_428528_428553),
    .in1(out_BMEMORY_CTRLN_65_i0_BMEMORY_CTRLN_65_i0),
    .in2(out_const_2));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428555 (.out1(out_ui_plus_expr_FU_32_0_32_74_i1_fu_spec_428528_428555),
    .in1(out_reg_13_reg_13),
    .in2(out_const_2));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428556 (.out1(out_ui_plus_expr_FU_32_0_32_74_i2_fu_spec_428528_428556),
    .in1(out_reg_14_reg_14),
    .in2(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428557 (.out1(out_UUdata_converter_FU_6_i0_fu_spec_428528_428557),
    .in1(out_ui_eq_expr_FU_32_32_32_71_i0_fu_spec_428528_428714));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428558 (.out1(out_read_cond_FU_7_i0_fu_spec_428528_428558),
    .in1(out_reg_17_reg_17));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428584 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_76_i1_fu_spec_428528_428584),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_72_i1_fu_spec_428528_428725));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428595 (.out1(out_ui_plus_expr_FU_32_0_32_74_i3_fu_spec_428528_428595),
    .in1(out_BMEMORY_CTRLN_65_i0_BMEMORY_CTRLN_65_i0),
    .in2(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428602 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_76_i2_fu_spec_428528_428602),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_72_i2_fu_spec_428528_428727));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30)) fu_spec_428528_428606 (.out1(out_ui_bit_ior_expr_FU_32_0_32_68_i0_fu_spec_428528_428606),
    .in1(out_reg_0_reg_0),
    .in2(out_const_2));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428608 (.out1(out_ui_plus_expr_FU_32_0_32_74_i4_fu_spec_428528_428608),
    .in1(out_BMEMORY_CTRLN_65_i1_BMEMORY_CTRLN_65_i0),
    .in2(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428614 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_76_i3_fu_spec_428528_428614),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_72_i3_fu_spec_428528_428729));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30)) fu_spec_428528_428618 (.out1(out_ui_bit_ior_expr_FU_32_0_32_69_i0_fu_spec_428528_428618),
    .in1(out_reg_0_reg_0),
    .in2(out_const_3));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428621 (.out1(out_ui_plus_expr_FU_32_0_32_74_i5_fu_spec_428528_428621),
    .in1(out_BMEMORY_CTRLN_65_i2_BMEMORY_CTRLN_65_i0),
    .in2(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428627 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_76_i4_fu_spec_428528_428627),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_72_i4_fu_spec_428528_428731));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30)) fu_spec_428528_428631 (.out1(out_ui_bit_ior_expr_FU_32_0_32_70_i0_fu_spec_428528_428631),
    .in1(out_reg_0_reg_0),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428634 (.out1(out_ui_plus_expr_FU_32_0_32_74_i6_fu_spec_428528_428634),
    .in1(out_BMEMORY_CTRLN_65_i3_BMEMORY_CTRLN_65_i0),
    .in2(out_const_2));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(2)) fu_spec_428528_428661 (.out1(out_ui_bit_and_expr_FU_8_0_8_67_i0_fu_spec_428528_428661),
    .in1(in_port_n),
    .in2(out_const_19));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428665 (.out1(out_UUdata_converter_FU_54_i0_fu_spec_428528_428665),
    .in1(out_lut_expr_FU_53_i0_fu_spec_428528_428719));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428666 (.out1(out_read_cond_FU_14_i0_fu_spec_428528_428666),
    .in1(out_reg_2_reg_2));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428673 (.out1(out_UUdata_converter_FU_20_i0_fu_spec_428528_428673),
    .in1(out_ui_eq_expr_FU_32_32_32_71_i1_fu_spec_428528_428733));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428674 (.out1(out_read_cond_FU_21_i0_fu_spec_428528_428674),
    .in1(out_reg_8_reg_8));
  ui_bit_and_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(30)) fu_spec_428528_428678 (.out1(out_ui_bit_and_expr_FU_32_0_32_66_i0_fu_spec_428528_428678),
    .in1(out_ui_rshift_expr_FU_32_0_32_77_i3_fu_spec_428528_428782),
    .in2(out_const_34));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428708 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i0_fu_spec_428528_428708),
    .in1(out_reg_13_reg_13),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(1)) fu_spec_428528_428714 (.out1(out_ui_eq_expr_FU_32_32_32_71_i0_fu_spec_428528_428714),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i2_fu_spec_428528_428556),
    .in2(out_reg_1_reg_1));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428719 (.out1(out_lut_expr_FU_53_i0_fu_spec_428528_428719),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428973),
    .in3(out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428977),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_spec_428528_428722 (.out1(out_ui_lt_expr_FU_32_0_32_73_i0_fu_spec_428528_428722),
    .in1(in_port_n),
    .in2(out_const_4));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428725 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i1_fu_spec_428528_428725),
    .in1(out_reg_0_reg_0),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428727 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i2_fu_spec_428528_428727),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_68_i0_fu_spec_428528_428606),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428729 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i3_fu_spec_428528_428729),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_69_i0_fu_spec_428528_428618),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428731 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i4_fu_spec_428528_428731),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_70_i0_fu_spec_428528_428631),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(30),
    .BITSIZE_out1(1)) fu_spec_428528_428733 (.out1(out_ui_eq_expr_FU_32_32_32_71_i1_fu_spec_428528_428733),
    .in1(out_ui_rshift_expr_FU_32_0_32_77_i1_fu_spec_428528_428776),
    .in2(out_reg_3_reg_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_spec_428528_428765 (.out1(out_ui_rshift_expr_FU_32_0_32_77_i0_fu_spec_428528_428765),
    .in1(out_reg_0_reg_0),
    .in2(out_const_3));
  ui_plus_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(1),
    .BITSIZE_out1(30)) fu_spec_428528_428770 (.out1(out_ui_plus_expr_FU_32_0_32_75_i0_fu_spec_428528_428770),
    .in1(out_ui_rshift_expr_FU_32_0_32_77_i0_fu_spec_428528_428765),
    .in2(out_const_2));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428773 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i5_fu_spec_428528_428773),
    .in1(out_ui_plus_expr_FU_32_0_32_75_i0_fu_spec_428528_428770),
    .in2(out_const_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_spec_428528_428776 (.out1(out_ui_rshift_expr_FU_32_0_32_77_i1_fu_spec_428528_428776),
    .in1(out_ui_lshift_expr_FU_32_0_32_72_i5_fu_spec_428528_428773),
    .in2(out_const_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_spec_428528_428779 (.out1(out_ui_rshift_expr_FU_32_0_32_77_i2_fu_spec_428528_428779),
    .in1(out_ui_lshift_expr_FU_32_0_32_72_i6_fu_spec_428528_428786),
    .in2(out_const_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(30),
    .PRECISION(32)) fu_spec_428528_428782 (.out1(out_ui_rshift_expr_FU_32_0_32_77_i3_fu_spec_428528_428782),
    .in1(in_port_n),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(30),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428786 (.out1(out_ui_lshift_expr_FU_32_0_32_72_i6_fu_spec_428528_428786),
    .in1(out_ui_bit_and_expr_FU_32_0_32_66_i0_fu_spec_428528_428678),
    .in2(out_const_3));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_spec_428528_428793 (.out1(out_multi_read_cond_FU_64_i0_fu_spec_428528_428793),
    .in1({out_lut_expr_FU_63_i0_fu_spec_428528_428799,
      out_lut_expr_FU_61_i0_fu_spec_428528_428796}));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_spec_428528_428796 (.out1(out_lut_expr_FU_61_i0_fu_spec_428528_428796),
    .in1(out_const_28),
    .in2(out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429097),
    .in3(out_lut_expr_FU_60_i0_fu_spec_428528_429128),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_spec_428528_428799 (.out1(out_lut_expr_FU_63_i0_fu_spec_428528_428799),
    .in1(out_const_5),
    .in2(out_ui_lt_expr_FU_32_0_32_73_i0_fu_spec_428528_428722),
    .in3(out_lut_expr_FU_62_i0_fu_spec_428528_429132),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_428973 (.out1(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428973),
    .in1(in_port_n),
    .in2(out_const_0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_428977 (.out1(out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428977),
    .in1(in_port_n),
    .in2(out_const_2));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_428981 (.out1(out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428981),
    .in1(in_port_n),
    .in2(out_const_3));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_428985 (.out1(out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428985),
    .in1(in_port_n),
    .in2(out_const_19));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428989 (.out1(out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428989),
    .in1(in_port_n),
    .in2(out_const_4));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428993 (.out1(out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428993),
    .in1(in_port_n),
    .in2(out_const_12));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_428997 (.out1(out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428997),
    .in1(in_port_n),
    .in2(out_const_20));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_429001 (.out1(out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_429001),
    .in1(in_port_n),
    .in2(out_const_27));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429005 (.out1(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429005),
    .in1(in_port_n),
    .in2(out_const_5));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429009 (.out1(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429009),
    .in1(in_port_n),
    .in2(out_const_9));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429013 (.out1(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429013),
    .in1(in_port_n),
    .in2(out_const_13));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429017 (.out1(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429017),
    .in1(in_port_n),
    .in2(out_const_16));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429021 (.out1(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429021),
    .in1(in_port_n),
    .in2(out_const_21));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429025 (.out1(out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429025),
    .in1(in_port_n),
    .in2(out_const_24));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429029 (.out1(out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429029),
    .in1(in_port_n),
    .in2(out_const_28));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429033 (.out1(out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429033),
    .in1(in_port_n),
    .in2(out_const_31));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429037 (.out1(out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429037),
    .in1(in_port_n),
    .in2(out_const_6));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429041 (.out1(out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429041),
    .in1(in_port_n),
    .in2(out_const_8));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429045 (.out1(out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429045),
    .in1(in_port_n),
    .in2(out_const_10));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429049 (.out1(out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429049),
    .in1(in_port_n),
    .in2(out_const_11));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429053 (.out1(out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429053),
    .in1(in_port_n),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429057 (.out1(out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429057),
    .in1(in_port_n),
    .in2(out_const_15));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429061 (.out1(out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429061),
    .in1(in_port_n),
    .in2(out_const_17));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429065 (.out1(out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429065),
    .in1(in_port_n),
    .in2(out_const_18));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429069 (.out1(out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429069),
    .in1(in_port_n),
    .in2(out_const_22));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429073 (.out1(out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429073),
    .in1(in_port_n),
    .in2(out_const_23));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429077 (.out1(out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429077),
    .in1(in_port_n),
    .in2(out_const_25));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429081 (.out1(out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429081),
    .in1(in_port_n),
    .in2(out_const_26));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429085 (.out1(out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429085),
    .in1(in_port_n),
    .in2(out_const_29));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429089 (.out1(out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429089),
    .in1(in_port_n),
    .in2(out_const_30));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429093 (.out1(out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429093),
    .in1(in_port_n),
    .in2(out_const_32));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429097 (.out1(out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429097),
    .in1(in_port_n),
    .in2(out_const_33));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_429113 (.out1(out_lut_expr_FU_55_i0_fu_spec_428528_429113),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_428973),
    .in3(out_ui_extract_bit_expr_FU_22_i0_fu_spec_428528_428977),
    .in4(out_ui_extract_bit_expr_FU_23_i0_fu_spec_428528_428981),
    .in5(out_ui_extract_bit_expr_FU_24_i0_fu_spec_428528_428985),
    .in6(out_ui_extract_bit_expr_FU_25_i0_fu_spec_428528_428989),
    .in7(out_ui_extract_bit_expr_FU_26_i0_fu_spec_428528_428993),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429116 (.out1(out_lut_expr_FU_56_i0_fu_spec_428528_429116),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_27_i0_fu_spec_428528_428997),
    .in3(out_ui_extract_bit_expr_FU_28_i0_fu_spec_428528_429001),
    .in4(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429005),
    .in5(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429009),
    .in6(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429013),
    .in7(out_lut_expr_FU_55_i0_fu_spec_428528_429113),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429119 (.out1(out_lut_expr_FU_57_i0_fu_spec_428528_429119),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429017),
    .in3(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429021),
    .in4(out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429025),
    .in5(out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429029),
    .in6(out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429033),
    .in7(out_lut_expr_FU_56_i0_fu_spec_428528_429116),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429122 (.out1(out_lut_expr_FU_58_i0_fu_spec_428528_429122),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429037),
    .in3(out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429041),
    .in4(out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429045),
    .in5(out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429049),
    .in6(out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429053),
    .in7(out_lut_expr_FU_57_i0_fu_spec_428528_429119),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429125 (.out1(out_lut_expr_FU_59_i0_fu_spec_428528_429125),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429057),
    .in3(out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429061),
    .in4(out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429065),
    .in5(out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429069),
    .in6(out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429073),
    .in7(out_lut_expr_FU_58_i0_fu_spec_428528_429122),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429128 (.out1(out_lut_expr_FU_60_i0_fu_spec_428528_429128),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429077),
    .in3(out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429081),
    .in4(out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429085),
    .in5(out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429089),
    .in6(out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429093),
    .in7(out_lut_expr_FU_59_i0_fu_spec_428528_429125),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_429132 (.out1(out_lut_expr_FU_62_i0_fu_spec_428528_429132),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429097),
    .in3(out_lut_expr_FU_60_i0_fu_spec_428528_429128),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_0 (.out1(out_reg_0_reg_0),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_83_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(2),
    .BITSIZE_out1(2)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_67_i0_fu_spec_428528_428661),
    .wenable(wrenable_reg_1));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i5_fu_spec_428528_428621),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i4_fu_spec_428528_428608),
    .wenable(wrenable_reg_11));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i3_fu_spec_428528_428595),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_88_reg_13_0_0_1),
    .wenable(wrenable_reg_13));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_89_reg_14_0_0_0),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_15 (.out1(out_reg_15_reg_15),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i1_fu_spec_428528_428555),
    .wenable(wrenable_reg_15));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_16 (.out1(out_reg_16_reg_16),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i0_fu_spec_428528_428551),
    .wenable(wrenable_reg_16));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_17 (.out1(out_reg_17_reg_17),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_6_i0_fu_spec_428528_428557),
    .wenable(wrenable_reg_17));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_18 (.out1(out_reg_18_reg_18),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i0_fu_spec_428528_428553),
    .wenable(wrenable_reg_18));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_54_i0_fu_spec_428528_428665),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(30),
    .BITSIZE_out1(30)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_77_i2_fu_spec_428528_428779),
    .wenable(wrenable_reg_3));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i1_fu_spec_428528_428584),
    .wenable(wrenable_reg_4));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i2_fu_spec_428528_428602),
    .wenable(wrenable_reg_5));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i3_fu_spec_428528_428614),
    .wenable(wrenable_reg_6));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_76_i4_fu_spec_428528_428627),
    .wenable(wrenable_reg_7));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_20_i0_fu_spec_428528_428673),
    .wenable(wrenable_reg_8));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_plus_expr_FU_32_0_32_74_i6_fu_spec_428528_428634),
    .wenable(wrenable_reg_9));
  // io-signal post fix
  assign return_port = out_conv_out_const_2_1_32;
  assign OUT_CONDITION_spec_428528_428558 = out_read_cond_FU_7_i0_fu_spec_428528_428558;
  assign OUT_CONDITION_spec_428528_428666 = out_read_cond_FU_14_i0_fu_spec_428528_428666;
  assign OUT_CONDITION_spec_428528_428674 = out_read_cond_FU_21_i0_fu_spec_428528_428674;
  assign OUT_MULTIIF_spec_428528_428793 = out_multi_read_cond_FU_64_i0_fu_spec_428528_428793;

endmodule

// FSM based controller description for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_spec(done_port,
  fuselector_BMEMORY_CTRLN_65_i0_LOAD,
  fuselector_BMEMORY_CTRLN_65_i0_STORE,
  fuselector_BMEMORY_CTRLN_65_i1_LOAD,
  fuselector_BMEMORY_CTRLN_65_i1_STORE,
  fuselector_BMEMORY_CTRLN_65_i2_LOAD,
  fuselector_BMEMORY_CTRLN_65_i2_STORE,
  fuselector_BMEMORY_CTRLN_65_i3_LOAD,
  fuselector_BMEMORY_CTRLN_65_i3_STORE,
  selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1,
  selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0,
  selector_MUX_83_reg_0_0_0_0,
  selector_MUX_88_reg_13_0_0_0,
  selector_MUX_88_reg_13_0_0_1,
  selector_MUX_89_reg_14_0_0_0,
  selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0,
  selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0,
  selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1,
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
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_spec_428528_428558,
  OUT_CONDITION_spec_428528_428666,
  OUT_CONDITION_spec_428528_428674,
  OUT_MULTIIF_spec_428528_428793,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_spec_428528_428558;
  input OUT_CONDITION_spec_428528_428666;
  input OUT_CONDITION_spec_428528_428674;
  input [1:0] OUT_MULTIIF_spec_428528_428793;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_BMEMORY_CTRLN_65_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_65_i0_STORE;
  output fuselector_BMEMORY_CTRLN_65_i1_LOAD;
  output fuselector_BMEMORY_CTRLN_65_i1_STORE;
  output fuselector_BMEMORY_CTRLN_65_i2_LOAD;
  output fuselector_BMEMORY_CTRLN_65_i2_STORE;
  output fuselector_BMEMORY_CTRLN_65_i3_LOAD;
  output fuselector_BMEMORY_CTRLN_65_i3_STORE;
  output selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1;
  output selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0;
  output selector_MUX_83_reg_0_0_0_0;
  output selector_MUX_88_reg_13_0_0_0;
  output selector_MUX_88_reg_13_0_0_1;
  output selector_MUX_89_reg_14_0_0_0;
  output selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0;
  output selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0;
  output selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1;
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
  output wrenable_reg_2;
  output wrenable_reg_3;
  output wrenable_reg_4;
  output wrenable_reg_5;
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [10:0] S_7 = 11'b00010000000,
    S_10 = 11'b10000000000,
    S_4 = 11'b00000010000,
    S_5 = 11'b00000100000,
    S_6 = 11'b00001000000,
    S_3 = 11'b00000001000,
    S_9 = 11'b01000000000,
    S_0 = 11'b00000000001,
    S_1 = 11'b00000000010,
    S_2 = 11'b00000000100,
    S_8 = 11'b00100000000;
  reg [10:0] _present_state=S_7, _next_state;
  reg done_port;
  reg fuselector_BMEMORY_CTRLN_65_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_65_i0_STORE;
  reg fuselector_BMEMORY_CTRLN_65_i1_LOAD;
  reg fuselector_BMEMORY_CTRLN_65_i1_STORE;
  reg fuselector_BMEMORY_CTRLN_65_i2_LOAD;
  reg fuselector_BMEMORY_CTRLN_65_i2_STORE;
  reg fuselector_BMEMORY_CTRLN_65_i3_LOAD;
  reg fuselector_BMEMORY_CTRLN_65_i3_STORE;
  reg selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1;
  reg selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0;
  reg selector_MUX_83_reg_0_0_0_0;
  reg selector_MUX_88_reg_13_0_0_0;
  reg selector_MUX_88_reg_13_0_0_1;
  reg selector_MUX_89_reg_14_0_0_0;
  reg selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0;
  reg selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0;
  reg selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1;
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
  reg wrenable_reg_2;
  reg wrenable_reg_3;
  reg wrenable_reg_4;
  reg wrenable_reg_5;
  reg wrenable_reg_6;
  reg wrenable_reg_7;
  reg wrenable_reg_8;
  reg wrenable_reg_9;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_7;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i0_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i1_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i1_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i2_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i2_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i3_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_65_i3_STORE = 1'b0;
    selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1 = 1'b0;
    selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0 = 1'b0;
    selector_MUX_83_reg_0_0_0_0 = 1'b0;
    selector_MUX_88_reg_13_0_0_0 = 1'b0;
    selector_MUX_88_reg_13_0_0_1 = 1'b0;
    selector_MUX_89_reg_14_0_0_0 = 1'b0;
    selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0 = 1'b0;
    selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0 = 1'b0;
    selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1 = 1'b0;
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
    wrenable_reg_2 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_9 = 1'b0;
    case (_present_state)
      S_7 :
        if(start_port == 1'b1)
        begin
          selector_MUX_88_reg_13_0_0_1 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          casez (OUT_MULTIIF_spec_428528_428793)
            2'b10 :
              begin
                _next_state = S_3;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_3 = 1'b0;
              end
            2'b?1 :
              begin
                _next_state = S_10;
                done_port = 1'b1;
                selector_MUX_88_reg_13_0_0_1 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_1 = 1'b0;
                wrenable_reg_13 = 1'b0;
                wrenable_reg_2 = 1'b0;
                wrenable_reg_3 = 1'b0;
              end
            default:
              begin
                _next_state = S_4;
                selector_MUX_88_reg_13_0_0_1 = 1'b0;
                wrenable_reg_13 = 1'b0;
              end
          endcase
        end
        else
        begin
          _next_state = S_7;
        end
      S_10 :
        begin
          _next_state = S_7;
        end
      S_4 :
        begin
          fuselector_BMEMORY_CTRLN_65_i0_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i1_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i2_LOAD = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i3_LOAD = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1 = 1'b1;
          selector_MUX_83_reg_0_0_0_0 = 1'b1;
          selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          _next_state = S_5;
        end
      S_5 :
        begin
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_6;
        end
      S_6 :
        begin
          fuselector_BMEMORY_CTRLN_65_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i1_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i2_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_65_i3_STORE = 1'b1;
          selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0 = 1'b1;
          selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0 = 1'b1;
          selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          if (OUT_CONDITION_spec_428528_428674 == 1'b1)
            begin
              _next_state = S_3;
            end
          else
            begin
              _next_state = S_4;
              wrenable_reg_13 = 1'b0;
            end
        end
      S_3 :
        begin
          wrenable_reg_14 = 1'b1;
          if (OUT_CONDITION_spec_428528_428666 == 1'b0)
            begin
              _next_state = S_0;
            end
          else
            begin
              _next_state = S_9;
              done_port = 1'b1;
              wrenable_reg_14 = 1'b0;
            end
        end
      S_9 :
        begin
          _next_state = S_7;
        end
      S_0 :
        begin
          fuselector_BMEMORY_CTRLN_65_i0_LOAD = 1'b1;
          selector_MUX_89_reg_14_0_0_0 = 1'b1;
          wrenable_reg_14 = 1'b1;
          wrenable_reg_15 = 1'b1;
          wrenable_reg_16 = 1'b1;
          wrenable_reg_17 = 1'b1;
          _next_state = S_1;
        end
      S_1 :
        begin
          wrenable_reg_18 = 1'b1;
          _next_state = S_2;
        end
      S_2 :
        begin
          fuselector_BMEMORY_CTRLN_65_i2_STORE = 1'b1;
          selector_MUX_88_reg_13_0_0_0 = 1'b1;
          selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          if (OUT_CONDITION_spec_428528_428558 == 1'b0)
            begin
              _next_state = S_0;
            end
          else
            begin
              _next_state = S_8;
              done_port = 1'b1;
              selector_MUX_88_reg_13_0_0_0 = 1'b0;
              wrenable_reg_13 = 1'b0;
            end
        end
      S_8 :
        begin
          _next_state = S_7;
        end
      default :
        begin
          _next_state = S_7;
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
  b,
  n,
  return_port,
  M_Rdata_ram,
  M_DataRdy,
  Min_oe_ram,
  Min_we_ram,
  Min_addr_ram,
  Min_Wdata_ram,
  Min_data_ram_size,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] b;
  input [31:0] n;
  input [127:0] M_Rdata_ram;
  input [3:0] M_DataRdy;
  input [3:0] Min_oe_ram;
  input [3:0] Min_we_ram;
  input [127:0] Min_addr_ram;
  input [127:0] Min_Wdata_ram;
  input [23:0] Min_data_ram_size;
  // OUT
  output done_port;
  output [31:0] return_port;
  output [3:0] Mout_oe_ram;
  output [3:0] Mout_we_ram;
  output [127:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [23:0] Mout_data_ram_size;
  // Component and signal declarations
  wire OUT_CONDITION_spec_428528_428558;
  wire OUT_CONDITION_spec_428528_428666;
  wire OUT_CONDITION_spec_428528_428674;
  wire [1:0] OUT_MULTIIF_spec_428528_428793;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_BMEMORY_CTRLN_65_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_65_i0_STORE;
  wire fuselector_BMEMORY_CTRLN_65_i1_LOAD;
  wire fuselector_BMEMORY_CTRLN_65_i1_STORE;
  wire fuselector_BMEMORY_CTRLN_65_i2_LOAD;
  wire fuselector_BMEMORY_CTRLN_65_i2_STORE;
  wire fuselector_BMEMORY_CTRLN_65_i3_LOAD;
  wire fuselector_BMEMORY_CTRLN_65_i3_STORE;
  wire selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1;
  wire selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0;
  wire selector_MUX_83_reg_0_0_0_0;
  wire selector_MUX_88_reg_13_0_0_0;
  wire selector_MUX_88_reg_13_0_0_1;
  wire selector_MUX_89_reg_14_0_0_0;
  wire selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0;
  wire selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0;
  wire selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1;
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
  wire wrenable_reg_2;
  wire wrenable_reg_3;
  wire wrenable_reg_4;
  wire wrenable_reg_5;
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller_spec Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_BMEMORY_CTRLN_65_i0_LOAD(fuselector_BMEMORY_CTRLN_65_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i0_STORE(fuselector_BMEMORY_CTRLN_65_i0_STORE),
    .fuselector_BMEMORY_CTRLN_65_i1_LOAD(fuselector_BMEMORY_CTRLN_65_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i1_STORE(fuselector_BMEMORY_CTRLN_65_i1_STORE),
    .fuselector_BMEMORY_CTRLN_65_i2_LOAD(fuselector_BMEMORY_CTRLN_65_i2_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i2_STORE(fuselector_BMEMORY_CTRLN_65_i2_STORE),
    .fuselector_BMEMORY_CTRLN_65_i3_LOAD(fuselector_BMEMORY_CTRLN_65_i3_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i3_STORE(fuselector_BMEMORY_CTRLN_65_i3_STORE),
    .selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0(selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1),
    .selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0(selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0),
    .selector_MUX_83_reg_0_0_0_0(selector_MUX_83_reg_0_0_0_0),
    .selector_MUX_88_reg_13_0_0_0(selector_MUX_88_reg_13_0_0_0),
    .selector_MUX_88_reg_13_0_0_1(selector_MUX_88_reg_13_0_0_1),
    .selector_MUX_89_reg_14_0_0_0(selector_MUX_89_reg_14_0_0_0),
    .selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0(selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1),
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
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION_spec_428528_428558(OUT_CONDITION_spec_428528_428558),
    .OUT_CONDITION_spec_428528_428666(OUT_CONDITION_spec_428528_428666),
    .OUT_CONDITION_spec_428528_428674(OUT_CONDITION_spec_428528_428674),
    .OUT_MULTIIF_spec_428528_428793(OUT_MULTIIF_spec_428528_428793),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_spec Datapath_i (.return_port(return_port),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION_spec_428528_428558(OUT_CONDITION_spec_428528_428558),
    .OUT_CONDITION_spec_428528_428666(OUT_CONDITION_spec_428528_428666),
    .OUT_CONDITION_spec_428528_428674(OUT_CONDITION_spec_428528_428674),
    .OUT_MULTIIF_spec_428528_428793(OUT_MULTIIF_spec_428528_428793),
    .clock(clock),
    .reset(reset),
    .in_port_b(b),
    .in_port_n(n),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .fuselector_BMEMORY_CTRLN_65_i0_LOAD(fuselector_BMEMORY_CTRLN_65_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i0_STORE(fuselector_BMEMORY_CTRLN_65_i0_STORE),
    .fuselector_BMEMORY_CTRLN_65_i1_LOAD(fuselector_BMEMORY_CTRLN_65_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i1_STORE(fuselector_BMEMORY_CTRLN_65_i1_STORE),
    .fuselector_BMEMORY_CTRLN_65_i2_LOAD(fuselector_BMEMORY_CTRLN_65_i2_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i2_STORE(fuselector_BMEMORY_CTRLN_65_i2_STORE),
    .fuselector_BMEMORY_CTRLN_65_i3_LOAD(fuselector_BMEMORY_CTRLN_65_i3_LOAD),
    .fuselector_BMEMORY_CTRLN_65_i3_STORE(fuselector_BMEMORY_CTRLN_65_i3_STORE),
    .selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0(selector_MUX_13_BMEMORY_CTRLN_65_i3_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_65_i0_1_0_1),
    .selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0(selector_MUX_5_BMEMORY_CTRLN_65_i1_1_0_0),
    .selector_MUX_83_reg_0_0_0_0(selector_MUX_83_reg_0_0_0_0),
    .selector_MUX_88_reg_13_0_0_0(selector_MUX_88_reg_13_0_0_0),
    .selector_MUX_88_reg_13_0_0_1(selector_MUX_88_reg_13_0_0_1),
    .selector_MUX_89_reg_14_0_0_0(selector_MUX_89_reg_14_0_0_0),
    .selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0(selector_MUX_8_BMEMORY_CTRLN_65_i2_0_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1(selector_MUX_9_BMEMORY_CTRLN_65_i2_1_0_1),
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

// Minimal interface for function: spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module spec(clock,
  reset,
  start_port,
  b,
  n,
  M_Rdata_ram,
  M_DataRdy,
  done_port,
  return_port,
  Mout_oe_ram,
  Mout_we_ram,
  Mout_addr_ram,
  Mout_Wdata_ram,
  Mout_data_ram_size);
  // IN
  input clock;
  input reset;
  input start_port;
  input [31:0] b;
  input [31:0] n;
  input [127:0] M_Rdata_ram;
  input [3:0] M_DataRdy;
  // OUT
  output done_port;
  output [31:0] return_port;
  output [3:0] Mout_oe_ram;
  output [3:0] Mout_we_ram;
  output [127:0] Mout_addr_ram;
  output [127:0] Mout_Wdata_ram;
  output [23:0] Mout_data_ram_size;
  // Component and signal declarations
  wire [31:0] out_return_port_ui_view_convert_expr_FU;
  
  _spec _spec_i0 (.done_port(done_port),
    .return_port(out_return_port_ui_view_convert_expr_FU),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .reset(reset),
    .start_port(start_port),
    .b(b),
    .n(n),
    .M_Rdata_ram(M_Rdata_ram),
    .M_DataRdy(M_DataRdy),
    .Min_oe_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .Min_we_ram({1'b0,
      1'b0,
      1'b0,
      1'b0}),
    .Min_addr_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Min_Wdata_ram({32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000,
      32'b00000000000000000000000000000000}),
    .Min_data_ram_size({6'b000000,
      6'b000000,
      6'b000000,
      6'b000000}));
  ui_view_convert_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) return_port_ui_view_convert_expr_FU (.out1(return_port),
    .in1(out_return_port_ui_view_convert_expr_FU));

endmodule


