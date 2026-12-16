// 
// Politecnico di Milano
// Code created using PandA - Version: PandA 2024.10 - Revision c2ba6936ca2ed63137095fea0b630a1c66e20e63-main - Date 2026-12-16T12:09:32
// Bambu executed with: /tmp/.mount_bambu-IOWV0S/usr/bin/bambu --top-fname=spec --channels-number=4 --print-dot /home/earaujo/repos/hls-verification-examples/in_array_ptr_write/spec.c 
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
  fuselector_BMEMORY_CTRLN_72_i0_LOAD,
  fuselector_BMEMORY_CTRLN_72_i0_STORE,
  fuselector_BMEMORY_CTRLN_72_i1_LOAD,
  fuselector_BMEMORY_CTRLN_72_i1_STORE,
  fuselector_BMEMORY_CTRLN_72_i2_LOAD,
  fuselector_BMEMORY_CTRLN_72_i2_STORE,
  fuselector_BMEMORY_CTRLN_72_i3_LOAD,
  fuselector_BMEMORY_CTRLN_72_i3_STORE,
  selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1,
  selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0,
  selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1,
  selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0,
  selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0,
  selector_MUX_84_reg_0_0_0_0,
  selector_MUX_89_reg_13_0_0_0,
  selector_MUX_89_reg_13_0_0_1,
  selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0,
  selector_MUX_90_reg_14_0_0_0,
  selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_spec_428528_428556,
  OUT_CONDITION_spec_428528_428680,
  OUT_CONDITION_spec_428528_428688,
  OUT_MULTIIF_spec_428528_428820);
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
  input fuselector_BMEMORY_CTRLN_72_i0_LOAD;
  input fuselector_BMEMORY_CTRLN_72_i0_STORE;
  input fuselector_BMEMORY_CTRLN_72_i1_LOAD;
  input fuselector_BMEMORY_CTRLN_72_i1_STORE;
  input fuselector_BMEMORY_CTRLN_72_i2_LOAD;
  input fuselector_BMEMORY_CTRLN_72_i2_STORE;
  input fuselector_BMEMORY_CTRLN_72_i3_LOAD;
  input fuselector_BMEMORY_CTRLN_72_i3_STORE;
  input selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0;
  input selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1;
  input selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0;
  input selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0;
  input selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1;
  input selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0;
  input selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0;
  input selector_MUX_84_reg_0_0_0_0;
  input selector_MUX_89_reg_13_0_0_0;
  input selector_MUX_89_reg_13_0_0_1;
  input selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0;
  input selector_MUX_90_reg_14_0_0_0;
  input selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0;
  input wrenable_reg_0;
  input wrenable_reg_1;
  input wrenable_reg_10;
  input wrenable_reg_11;
  input wrenable_reg_12;
  input wrenable_reg_13;
  input wrenable_reg_14;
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
  output OUT_CONDITION_spec_428528_428556;
  output OUT_CONDITION_spec_428528_428680;
  output OUT_CONDITION_spec_428528_428688;
  output [1:0] OUT_MULTIIF_spec_428528_428820;
  // Component and signal declarations
  wire null_out_signal_BMEMORY_CTRLN_72_i0_out1_0;
  wire null_out_signal_BMEMORY_CTRLN_72_i0_out1_1;
  wire null_out_signal_BMEMORY_CTRLN_72_i0_out1_2;
  wire null_out_signal_BMEMORY_CTRLN_72_i0_out1_3;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0;
  wire [31:0] out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1;
  wire [31:0] out_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0;
  wire [31:0] out_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0;
  wire [31:0] out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1;
  wire [31:0] out_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0;
  wire [31:0] out_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0;
  wire [31:0] out_MUX_84_reg_0_0_0_0;
  wire [31:0] out_MUX_89_reg_13_0_0_0;
  wire [31:0] out_MUX_89_reg_13_0_0_1;
  wire [31:0] out_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0;
  wire [31:0] out_MUX_90_reg_14_0_0_0;
  wire [31:0] out_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0;
  wire out_UUdata_converter_FU_27_i0_fu_spec_428528_428687;
  wire out_UUdata_converter_FU_5_i0_fu_spec_428528_428555;
  wire out_UUdata_converter_FU_61_i0_fu_spec_428528_428679;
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
  wire [28:0] out_const_34;
  wire [2:0] out_const_4;
  wire [3:0] out_const_5;
  wire [4:0] out_const_6;
  wire [32:0] out_const_7;
  wire [4:0] out_const_8;
  wire [3:0] out_const_9;
  wire [31:0] out_conv_out_const_0_1_32;
  wire [5:0] out_conv_out_const_1_7_6;
  wire [31:0] out_conv_out_const_2_1_32;
  wire out_lut_expr_FU_60_i0_fu_spec_428528_428733;
  wire out_lut_expr_FU_62_i0_fu_spec_428528_429147;
  wire out_lut_expr_FU_63_i0_fu_spec_428528_429150;
  wire out_lut_expr_FU_64_i0_fu_spec_428528_429153;
  wire out_lut_expr_FU_65_i0_fu_spec_428528_429156;
  wire out_lut_expr_FU_66_i0_fu_spec_428528_429159;
  wire out_lut_expr_FU_67_i0_fu_spec_428528_429162;
  wire out_lut_expr_FU_68_i0_fu_spec_428528_428823;
  wire out_lut_expr_FU_69_i0_fu_spec_428528_429166;
  wire out_lut_expr_FU_70_i0_fu_spec_428528_428826;
  wire [1:0] out_multi_read_cond_FU_71_i0_fu_spec_428528_428820;
  wire out_read_cond_FU_17_i0_fu_spec_428528_428680;
  wire out_read_cond_FU_28_i0_fu_spec_428528_428688;
  wire out_read_cond_FU_6_i0_fu_spec_428528_428556;
  wire [31:0] out_reg_0_reg_0;
  wire [31:0] out_reg_10_reg_10;
  wire [31:0] out_reg_11_reg_11;
  wire out_reg_12_reg_12;
  wire [31:0] out_reg_13_reg_13;
  wire [31:0] out_reg_14_reg_14;
  wire [2:0] out_reg_1_reg_1;
  wire out_reg_2_reg_2;
  wire [28:0] out_reg_3_reg_3;
  wire [31:0] out_reg_4_reg_4;
  wire [31:0] out_reg_5_reg_5;
  wire [31:0] out_reg_6_reg_6;
  wire [31:0] out_reg_7_reg_7;
  wire [31:0] out_reg_8_reg_8;
  wire [31:0] out_reg_9_reg_9;
  wire [28:0] out_ui_bit_and_expr_FU_32_0_32_73_i0_fu_spec_428528_428692;
  wire [2:0] out_ui_bit_and_expr_FU_8_0_8_74_i0_fu_spec_428528_428675;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_75_i0_fu_spec_428528_428606;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_76_i0_fu_spec_428528_428613;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_77_i0_fu_spec_428528_428620;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_78_i0_fu_spec_428528_428627;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_79_i0_fu_spec_428528_428633;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_80_i0_fu_spec_428528_428640;
  wire [31:0] out_ui_bit_ior_expr_FU_32_0_32_81_i0_fu_spec_428528_428647;
  wire out_ui_eq_expr_FU_32_32_32_82_i0_fu_spec_428528_428728;
  wire out_ui_eq_expr_FU_32_32_32_82_i1_fu_spec_428528_428755;
  wire out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429007;
  wire out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_429003;
  wire out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429011;
  wire out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429015;
  wire out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429019;
  wire out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429023;
  wire out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429027;
  wire out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429031;
  wire out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429035;
  wire out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429039;
  wire out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429043;
  wire out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429047;
  wire out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429051;
  wire out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429055;
  wire out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429059;
  wire out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429063;
  wire out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429067;
  wire out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429071;
  wire out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429075;
  wire out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429079;
  wire out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429083;
  wire out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429087;
  wire out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429091;
  wire out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429095;
  wire out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429099;
  wire out_ui_extract_bit_expr_FU_53_i0_fu_spec_428528_429103;
  wire out_ui_extract_bit_expr_FU_54_i0_fu_spec_428528_429107;
  wire out_ui_extract_bit_expr_FU_55_i0_fu_spec_428528_429111;
  wire out_ui_extract_bit_expr_FU_56_i0_fu_spec_428528_429115;
  wire out_ui_extract_bit_expr_FU_57_i0_fu_spec_428528_429119;
  wire out_ui_extract_bit_expr_FU_58_i0_fu_spec_428528_429123;
  wire out_ui_extract_bit_expr_FU_59_i0_fu_spec_428528_429127;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i0_fu_spec_428528_428722;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i1_fu_spec_428528_428739;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i2_fu_spec_428528_428741;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i3_fu_spec_428528_428743;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i4_fu_spec_428528_428745;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i5_fu_spec_428528_428747;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i6_fu_spec_428528_428749;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i7_fu_spec_428528_428751;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_83_i8_fu_spec_428528_428753;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_84_i0_fu_spec_428528_428800;
  wire [31:0] out_ui_lshift_expr_FU_32_0_32_84_i1_fu_spec_428528_428813;
  wire out_ui_lt_expr_FU_32_0_32_85_i0_fu_spec_428528_428736;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_86_i0_fu_spec_428528_428551;
  wire [31:0] out_ui_plus_expr_FU_32_0_32_86_i1_fu_spec_428528_428554;
  wire [28:0] out_ui_plus_expr_FU_32_0_32_87_i0_fu_spec_428528_428797;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i0_fu_spec_428528_428552;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i1_fu_spec_428528_428598;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i2_fu_spec_428528_428610;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i3_fu_spec_428528_428617;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i4_fu_spec_428528_428624;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i5_fu_spec_428528_428630;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i6_fu_spec_428528_428637;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i7_fu_spec_428528_428644;
  wire [31:0] out_ui_pointer_plus_expr_FU_32_32_32_88_i8_fu_spec_428528_428651;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_89_i0_fu_spec_428528_428792;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_89_i1_fu_spec_428528_428803;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_89_i2_fu_spec_428528_428806;
  wire [28:0] out_ui_rshift_expr_FU_32_0_32_89_i3_fu_spec_428528_428809;
  wire [31:0] out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0;
  wire [31:0] out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1;
  wire [31:0] out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2;
  wire [31:0] out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3;
  wire [31:0] out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4;
  wire [31:0] out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5;
  wire [31:0] out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6;
  wire [31:0] out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7;
  wire [31:0] out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8;
  wire [31:0] out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_9;
  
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
    .BITSIZE_out1(1),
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
    .PORTSIZE_Mout_data_ram_size(4)) BMEMORY_CTRLN_72_i0 (.out1({null_out_signal_BMEMORY_CTRLN_72_i0_out1_3,
      null_out_signal_BMEMORY_CTRLN_72_i0_out1_2,
      null_out_signal_BMEMORY_CTRLN_72_i0_out1_1,
      null_out_signal_BMEMORY_CTRLN_72_i0_out1_0}),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .clock(clock),
    .in1({out_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0,
      out_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0,
      out_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0,
      out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1}),
    .in2({out_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0,
      out_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0,
      out_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0,
      out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1}),
    .in3({out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6,
      out_conv_out_const_1_7_6}),
    .in4({out_const_2,
      out_const_2,
      out_const_2,
      out_const_2}),
    .sel_LOAD({fuselector_BMEMORY_CTRLN_72_i3_LOAD,
      fuselector_BMEMORY_CTRLN_72_i2_LOAD,
      fuselector_BMEMORY_CTRLN_72_i1_LOAD,
      fuselector_BMEMORY_CTRLN_72_i0_LOAD}),
    .sel_STORE({fuselector_BMEMORY_CTRLN_72_i3_STORE,
      fuselector_BMEMORY_CTRLN_72_i2_STORE,
      fuselector_BMEMORY_CTRLN_72_i1_STORE,
      fuselector_BMEMORY_CTRLN_72_i0_STORE}),
    .Min_oe_ram(Min_oe_ram),
    .Min_we_ram(Min_we_ram),
    .Min_addr_ram(Min_addr_ram),
    .M_Rdata_ram(M_Rdata_ram),
    .Min_Wdata_ram(Min_Wdata_ram),
    .Min_data_ram_size(Min_data_ram_size),
    .M_DataRdy(M_DataRdy));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_72_i0_0_0_0 (.out1(out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0),
    .sel(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0),
    .in1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in2(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_0_BMEMORY_CTRLN_72_i0_0_0_1 (.out1(out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1),
    .sel(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1),
    .in1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_9),
    .in2(out_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_12_BMEMORY_CTRLN_72_i3_0_0_0 (.out1(out_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0),
    .sel(selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0),
    .in1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in2(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_13_BMEMORY_CTRLN_72_i3_1_0_0 (.out1(out_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0),
    .sel(selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0),
    .in1(out_reg_11_reg_11),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_88_i6_fu_spec_428528_428637));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_72_i0_1_0_0 (.out1(out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0),
    .sel(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0),
    .in1(out_reg_8_reg_8),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_88_i0_fu_spec_428528_428552));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_1_BMEMORY_CTRLN_72_i0_1_0_1 (.out1(out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1),
    .sel(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_88_i8_fu_spec_428528_428651),
    .in2(out_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_4_BMEMORY_CTRLN_72_i1_0_0_0 (.out1(out_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0),
    .sel(selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0),
    .in1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in2(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_5_BMEMORY_CTRLN_72_i1_1_0_0 (.out1(out_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0),
    .sel(selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0),
    .in1(out_reg_9_reg_9),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_88_i5_fu_spec_428528_428630));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_84_reg_0_0_0_0 (.out1(out_MUX_84_reg_0_0_0_0),
    .sel(selector_MUX_84_reg_0_0_0_0),
    .in1(out_ui_lshift_expr_FU_32_0_32_84_i0_fu_spec_428528_428800),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_89_reg_13_0_0_0 (.out1(out_MUX_89_reg_13_0_0_0),
    .sel(selector_MUX_89_reg_13_0_0_0),
    .in1(out_reg_0_reg_0),
    .in2(out_ui_plus_expr_FU_32_0_32_86_i0_fu_spec_428528_428551));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_89_reg_13_0_0_1 (.out1(out_MUX_89_reg_13_0_0_1),
    .sel(selector_MUX_89_reg_13_0_0_1),
    .in1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in2(out_MUX_89_reg_13_0_0_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_8_BMEMORY_CTRLN_72_i2_0_0_0 (.out1(out_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0),
    .sel(selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0),
    .in1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in2(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_90_reg_14_0_0_0 (.out1(out_MUX_90_reg_14_0_0_0),
    .sel(selector_MUX_90_reg_14_0_0_0),
    .in1(out_ui_plus_expr_FU_32_0_32_86_i1_fu_spec_428528_428554),
    .in2(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0));
  MUX_GATE #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32)) MUX_9_BMEMORY_CTRLN_72_i2_1_0_0 (.out1(out_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0),
    .sel(selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0),
    .in1(out_reg_10_reg_10),
    .in2(out_ui_pointer_plus_expr_FU_32_32_32_88_i7_fu_spec_428528_428644));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_0 (.out1(out_uu_conv_conn_obj_0_UUdata_converter_FU_uu_conv_0),
    .in1(out_conv_out_const_0_1_32));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_1 (.out1(out_uu_conv_conn_obj_1_UUdata_converter_FU_uu_conv_1),
    .in1(out_ui_plus_expr_FU_32_0_32_86_i0_fu_spec_428528_428551));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_2 (.out1(out_uu_conv_conn_obj_2_UUdata_converter_FU_uu_conv_2),
    .in1(out_reg_7_reg_7));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_3 (.out1(out_uu_conv_conn_obj_3_UUdata_converter_FU_uu_conv_3),
    .in1(out_reg_6_reg_6));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_4 (.out1(out_uu_conv_conn_obj_4_UUdata_converter_FU_uu_conv_4),
    .in1(out_reg_5_reg_5));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_5 (.out1(out_uu_conv_conn_obj_5_UUdata_converter_FU_uu_conv_5),
    .in1(out_reg_4_reg_4));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_6 (.out1(out_uu_conv_conn_obj_6_UUdata_converter_FU_uu_conv_6),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_79_i0_fu_spec_428528_428633));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_7 (.out1(out_uu_conv_conn_obj_7_UUdata_converter_FU_uu_conv_7),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_80_i0_fu_spec_428528_428640));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_8 (.out1(out_uu_conv_conn_obj_8_UUdata_converter_FU_uu_conv_8),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_81_i0_fu_spec_428528_428647));
  UUdata_converter_FU #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) UUdata_converter_FU_uu_conv_9 (.out1(out_uu_conv_conn_obj_9_UUdata_converter_FU_uu_conv_9),
    .in1(out_ui_lshift_expr_FU_32_0_32_84_i0_fu_spec_428528_428800));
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
  constant_value #(.BITSIZE_out1(29),
    .value(29'b11111111111111111111111111111)) const_34 (.out1(out_const_34));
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
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428551 (.out1(out_ui_plus_expr_FU_32_0_32_86_i0_fu_spec_428528_428551),
    .in1(out_reg_13_reg_13),
    .in2(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428552 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i0_fu_spec_428528_428552),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i0_fu_spec_428528_428722));
  ui_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428554 (.out1(out_ui_plus_expr_FU_32_0_32_86_i1_fu_spec_428528_428554),
    .in1(out_reg_14_reg_14),
    .in2(out_const_2));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428555 (.out1(out_UUdata_converter_FU_5_i0_fu_spec_428528_428555),
    .in1(out_ui_eq_expr_FU_32_32_32_82_i0_fu_spec_428528_428728));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428556 (.out1(out_read_cond_FU_6_i0_fu_spec_428528_428556),
    .in1(out_UUdata_converter_FU_5_i0_fu_spec_428528_428555));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428598 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i1_fu_spec_428528_428598),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i1_fu_spec_428528_428739));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1),
    .BITSIZE_out1(32)) fu_spec_428528_428606 (.out1(out_ui_bit_ior_expr_FU_32_0_32_75_i0_fu_spec_428528_428606),
    .in1(out_reg_0_reg_0),
    .in2(out_const_2));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428610 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i2_fu_spec_428528_428610),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i2_fu_spec_428528_428741));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32)) fu_spec_428528_428613 (.out1(out_ui_bit_ior_expr_FU_32_0_32_76_i0_fu_spec_428528_428613),
    .in1(out_reg_0_reg_0),
    .in2(out_const_3));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428617 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i3_fu_spec_428528_428617),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i3_fu_spec_428528_428743));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32)) fu_spec_428528_428620 (.out1(out_ui_bit_ior_expr_FU_32_0_32_77_i0_fu_spec_428528_428620),
    .in1(out_reg_0_reg_0),
    .in2(out_const_19));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428624 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i4_fu_spec_428528_428624),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i4_fu_spec_428528_428745));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_spec_428528_428627 (.out1(out_ui_bit_ior_expr_FU_32_0_32_78_i0_fu_spec_428528_428627),
    .in1(out_reg_0_reg_0),
    .in2(out_const_4));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428630 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i5_fu_spec_428528_428630),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i5_fu_spec_428528_428747));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_spec_428528_428633 (.out1(out_ui_bit_ior_expr_FU_32_0_32_79_i0_fu_spec_428528_428633),
    .in1(out_reg_0_reg_0),
    .in2(out_const_12));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428637 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i6_fu_spec_428528_428637),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i6_fu_spec_428528_428749));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_spec_428528_428640 (.out1(out_ui_bit_ior_expr_FU_32_0_32_80_i0_fu_spec_428528_428640),
    .in1(out_reg_0_reg_0),
    .in2(out_const_20));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428644 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i7_fu_spec_428528_428644),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i7_fu_spec_428528_428751));
  ui_bit_ior_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(32)) fu_spec_428528_428647 (.out1(out_ui_bit_ior_expr_FU_32_0_32_81_i0_fu_spec_428528_428647),
    .in1(out_reg_0_reg_0),
    .in2(out_const_27));
  ui_pointer_plus_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(32),
    .BITSIZE_out1(32),
    .LSB_PARAMETER(0)) fu_spec_428528_428651 (.out1(out_ui_pointer_plus_expr_FU_32_32_32_88_i8_fu_spec_428528_428651),
    .in1(in_port_b),
    .in2(out_ui_lshift_expr_FU_32_0_32_83_i8_fu_spec_428528_428753));
  ui_bit_and_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(3)) fu_spec_428528_428675 (.out1(out_ui_bit_and_expr_FU_8_0_8_74_i0_fu_spec_428528_428675),
    .in1(in_port_n),
    .in2(out_const_27));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428679 (.out1(out_UUdata_converter_FU_61_i0_fu_spec_428528_428679),
    .in1(out_lut_expr_FU_60_i0_fu_spec_428528_428733));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428680 (.out1(out_read_cond_FU_17_i0_fu_spec_428528_428680),
    .in1(out_reg_2_reg_2));
  UUdata_converter_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428687 (.out1(out_UUdata_converter_FU_27_i0_fu_spec_428528_428687),
    .in1(out_ui_eq_expr_FU_32_32_32_82_i1_fu_spec_428528_428755));
  read_cond_FU #(.BITSIZE_in1(1)) fu_spec_428528_428688 (.out1(out_read_cond_FU_28_i0_fu_spec_428528_428688),
    .in1(out_reg_12_reg_12));
  ui_bit_and_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(29)) fu_spec_428528_428692 (.out1(out_ui_bit_and_expr_FU_32_0_32_73_i0_fu_spec_428528_428692),
    .in1(out_ui_rshift_expr_FU_32_0_32_89_i3_fu_spec_428528_428809),
    .in2(out_const_34));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428722 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i0_fu_spec_428528_428722),
    .in1(out_reg_13_reg_13),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3),
    .BITSIZE_out1(1)) fu_spec_428528_428728 (.out1(out_ui_eq_expr_FU_32_32_32_82_i0_fu_spec_428528_428728),
    .in1(out_ui_plus_expr_FU_32_0_32_86_i1_fu_spec_428528_428554),
    .in2(out_reg_1_reg_1));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_428733 (.out1(out_lut_expr_FU_60_i0_fu_spec_428528_428733),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_429003),
    .in3(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429007),
    .in4(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429011),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_lt_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4),
    .BITSIZE_out1(1)) fu_spec_428528_428736 (.out1(out_ui_lt_expr_FU_32_0_32_85_i0_fu_spec_428528_428736),
    .in1(in_port_n),
    .in2(out_const_5));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428739 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i1_fu_spec_428528_428739),
    .in1(out_reg_0_reg_0),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428741 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i2_fu_spec_428528_428741),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_75_i0_fu_spec_428528_428606),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428743 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i3_fu_spec_428528_428743),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_76_i0_fu_spec_428528_428613),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428745 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i4_fu_spec_428528_428745),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_77_i0_fu_spec_428528_428620),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428747 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i5_fu_spec_428528_428747),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_78_i0_fu_spec_428528_428627),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428749 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i6_fu_spec_428528_428749),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_79_i0_fu_spec_428528_428633),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428751 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i7_fu_spec_428528_428751),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_80_i0_fu_spec_428528_428640),
    .in2(out_const_3));
  ui_lshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428753 (.out1(out_ui_lshift_expr_FU_32_0_32_83_i8_fu_spec_428528_428753),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_81_i0_fu_spec_428528_428647),
    .in2(out_const_3));
  ui_eq_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(29),
    .BITSIZE_out1(1)) fu_spec_428528_428755 (.out1(out_ui_eq_expr_FU_32_32_32_82_i1_fu_spec_428528_428755),
    .in1(out_ui_rshift_expr_FU_32_0_32_89_i1_fu_spec_428528_428803),
    .in2(out_reg_3_reg_3));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_spec_428528_428792 (.out1(out_ui_rshift_expr_FU_32_0_32_89_i0_fu_spec_428528_428792),
    .in1(out_reg_0_reg_0),
    .in2(out_const_19));
  ui_plus_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(1),
    .BITSIZE_out1(29)) fu_spec_428528_428797 (.out1(out_ui_plus_expr_FU_32_0_32_87_i0_fu_spec_428528_428797),
    .in1(out_ui_rshift_expr_FU_32_0_32_89_i0_fu_spec_428528_428792),
    .in2(out_const_2));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428800 (.out1(out_ui_lshift_expr_FU_32_0_32_84_i0_fu_spec_428528_428800),
    .in1(out_ui_plus_expr_FU_32_0_32_87_i0_fu_spec_428528_428797),
    .in2(out_const_19));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_spec_428528_428803 (.out1(out_ui_rshift_expr_FU_32_0_32_89_i1_fu_spec_428528_428803),
    .in1(out_ui_lshift_expr_FU_32_0_32_84_i0_fu_spec_428528_428800),
    .in2(out_const_19));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_spec_428528_428806 (.out1(out_ui_rshift_expr_FU_32_0_32_89_i2_fu_spec_428528_428806),
    .in1(out_ui_lshift_expr_FU_32_0_32_84_i1_fu_spec_428528_428813),
    .in2(out_const_19));
  ui_rshift_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2),
    .BITSIZE_out1(29),
    .PRECISION(32)) fu_spec_428528_428809 (.out1(out_ui_rshift_expr_FU_32_0_32_89_i3_fu_spec_428528_428809),
    .in1(in_port_n),
    .in2(out_const_19));
  ui_lshift_expr_FU #(.BITSIZE_in1(29),
    .BITSIZE_in2(2),
    .BITSIZE_out1(32),
    .PRECISION(32)) fu_spec_428528_428813 (.out1(out_ui_lshift_expr_FU_32_0_32_84_i1_fu_spec_428528_428813),
    .in1(out_ui_bit_and_expr_FU_32_0_32_73_i0_fu_spec_428528_428692),
    .in2(out_const_19));
  multi_read_cond_FU #(.BITSIZE_in1(1),
    .PORTSIZE_in1(2),
    .BITSIZE_out1(2)) fu_spec_428528_428820 (.out1(out_multi_read_cond_FU_71_i0_fu_spec_428528_428820),
    .in1({out_lut_expr_FU_70_i0_fu_spec_428528_428826,
      out_lut_expr_FU_68_i0_fu_spec_428528_428823}));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_spec_428528_428823 (.out1(out_lut_expr_FU_68_i0_fu_spec_428528_428823),
    .in1(out_const_28),
    .in2(out_ui_extract_bit_expr_FU_59_i0_fu_spec_428528_429127),
    .in3(out_lut_expr_FU_67_i0_fu_spec_428528_429162),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(4),
    .BITSIZE_out1(1)) fu_spec_428528_428826 (.out1(out_lut_expr_FU_70_i0_fu_spec_428528_428826),
    .in1(out_const_5),
    .in2(out_ui_lt_expr_FU_32_0_32_85_i0_fu_spec_428528_428736),
    .in3(out_lut_expr_FU_69_i0_fu_spec_428528_429166),
    .in4(1'b0),
    .in5(1'b0),
    .in6(1'b0),
    .in7(1'b0),
    .in8(1'b0),
    .in9(1'b0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_429003 (.out1(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_429003),
    .in1(in_port_n),
    .in2(out_const_0));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(1)) fu_spec_428528_429007 (.out1(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429007),
    .in1(in_port_n),
    .in2(out_const_2));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_429011 (.out1(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429011),
    .in1(in_port_n),
    .in2(out_const_3));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(2)) fu_spec_428528_429015 (.out1(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429015),
    .in1(in_port_n),
    .in2(out_const_19));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_429019 (.out1(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429019),
    .in1(in_port_n),
    .in2(out_const_4));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_429023 (.out1(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429023),
    .in1(in_port_n),
    .in2(out_const_12));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_429027 (.out1(out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429027),
    .in1(in_port_n),
    .in2(out_const_20));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(3)) fu_spec_428528_429031 (.out1(out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429031),
    .in1(in_port_n),
    .in2(out_const_27));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429035 (.out1(out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429035),
    .in1(in_port_n),
    .in2(out_const_5));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429039 (.out1(out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429039),
    .in1(in_port_n),
    .in2(out_const_9));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429043 (.out1(out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429043),
    .in1(in_port_n),
    .in2(out_const_13));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429047 (.out1(out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429047),
    .in1(in_port_n),
    .in2(out_const_16));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429051 (.out1(out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429051),
    .in1(in_port_n),
    .in2(out_const_21));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429055 (.out1(out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429055),
    .in1(in_port_n),
    .in2(out_const_24));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429059 (.out1(out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429059),
    .in1(in_port_n),
    .in2(out_const_28));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(4)) fu_spec_428528_429063 (.out1(out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429063),
    .in1(in_port_n),
    .in2(out_const_31));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429067 (.out1(out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429067),
    .in1(in_port_n),
    .in2(out_const_6));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429071 (.out1(out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429071),
    .in1(in_port_n),
    .in2(out_const_8));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429075 (.out1(out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429075),
    .in1(in_port_n),
    .in2(out_const_10));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429079 (.out1(out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429079),
    .in1(in_port_n),
    .in2(out_const_11));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429083 (.out1(out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429083),
    .in1(in_port_n),
    .in2(out_const_14));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429087 (.out1(out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429087),
    .in1(in_port_n),
    .in2(out_const_15));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429091 (.out1(out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429091),
    .in1(in_port_n),
    .in2(out_const_17));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429095 (.out1(out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429095),
    .in1(in_port_n),
    .in2(out_const_18));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429099 (.out1(out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429099),
    .in1(in_port_n),
    .in2(out_const_22));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429103 (.out1(out_ui_extract_bit_expr_FU_53_i0_fu_spec_428528_429103),
    .in1(in_port_n),
    .in2(out_const_23));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429107 (.out1(out_ui_extract_bit_expr_FU_54_i0_fu_spec_428528_429107),
    .in1(in_port_n),
    .in2(out_const_25));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429111 (.out1(out_ui_extract_bit_expr_FU_55_i0_fu_spec_428528_429111),
    .in1(in_port_n),
    .in2(out_const_26));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429115 (.out1(out_ui_extract_bit_expr_FU_56_i0_fu_spec_428528_429115),
    .in1(in_port_n),
    .in2(out_const_29));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429119 (.out1(out_ui_extract_bit_expr_FU_57_i0_fu_spec_428528_429119),
    .in1(in_port_n),
    .in2(out_const_30));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429123 (.out1(out_ui_extract_bit_expr_FU_58_i0_fu_spec_428528_429123),
    .in1(in_port_n),
    .in2(out_const_32));
  ui_extract_bit_expr_FU #(.BITSIZE_in1(32),
    .BITSIZE_in2(5)) fu_spec_428528_429127 (.out1(out_ui_extract_bit_expr_FU_59_i0_fu_spec_428528_429127),
    .in1(in_port_n),
    .in2(out_const_33));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_429147 (.out1(out_lut_expr_FU_62_i0_fu_spec_428528_429147),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_2_i0_fu_spec_428528_429003),
    .in3(out_ui_extract_bit_expr_FU_29_i0_fu_spec_428528_429007),
    .in4(out_ui_extract_bit_expr_FU_30_i0_fu_spec_428528_429011),
    .in5(out_ui_extract_bit_expr_FU_31_i0_fu_spec_428528_429015),
    .in6(out_ui_extract_bit_expr_FU_32_i0_fu_spec_428528_429019),
    .in7(out_ui_extract_bit_expr_FU_33_i0_fu_spec_428528_429023),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429150 (.out1(out_lut_expr_FU_63_i0_fu_spec_428528_429150),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_34_i0_fu_spec_428528_429027),
    .in3(out_ui_extract_bit_expr_FU_35_i0_fu_spec_428528_429031),
    .in4(out_ui_extract_bit_expr_FU_36_i0_fu_spec_428528_429035),
    .in5(out_ui_extract_bit_expr_FU_37_i0_fu_spec_428528_429039),
    .in6(out_ui_extract_bit_expr_FU_38_i0_fu_spec_428528_429043),
    .in7(out_lut_expr_FU_62_i0_fu_spec_428528_429147),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429153 (.out1(out_lut_expr_FU_64_i0_fu_spec_428528_429153),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_39_i0_fu_spec_428528_429047),
    .in3(out_ui_extract_bit_expr_FU_40_i0_fu_spec_428528_429051),
    .in4(out_ui_extract_bit_expr_FU_41_i0_fu_spec_428528_429055),
    .in5(out_ui_extract_bit_expr_FU_42_i0_fu_spec_428528_429059),
    .in6(out_ui_extract_bit_expr_FU_43_i0_fu_spec_428528_429063),
    .in7(out_lut_expr_FU_63_i0_fu_spec_428528_429150),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429156 (.out1(out_lut_expr_FU_65_i0_fu_spec_428528_429156),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_44_i0_fu_spec_428528_429067),
    .in3(out_ui_extract_bit_expr_FU_45_i0_fu_spec_428528_429071),
    .in4(out_ui_extract_bit_expr_FU_46_i0_fu_spec_428528_429075),
    .in5(out_ui_extract_bit_expr_FU_47_i0_fu_spec_428528_429079),
    .in6(out_ui_extract_bit_expr_FU_48_i0_fu_spec_428528_429083),
    .in7(out_lut_expr_FU_64_i0_fu_spec_428528_429153),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429159 (.out1(out_lut_expr_FU_66_i0_fu_spec_428528_429159),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_49_i0_fu_spec_428528_429087),
    .in3(out_ui_extract_bit_expr_FU_50_i0_fu_spec_428528_429091),
    .in4(out_ui_extract_bit_expr_FU_51_i0_fu_spec_428528_429095),
    .in5(out_ui_extract_bit_expr_FU_52_i0_fu_spec_428528_429099),
    .in6(out_ui_extract_bit_expr_FU_53_i0_fu_spec_428528_429103),
    .in7(out_lut_expr_FU_65_i0_fu_spec_428528_429156),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(33),
    .BITSIZE_out1(1)) fu_spec_428528_429162 (.out1(out_lut_expr_FU_67_i0_fu_spec_428528_429162),
    .in1(out_const_7),
    .in2(out_ui_extract_bit_expr_FU_54_i0_fu_spec_428528_429107),
    .in3(out_ui_extract_bit_expr_FU_55_i0_fu_spec_428528_429111),
    .in4(out_ui_extract_bit_expr_FU_56_i0_fu_spec_428528_429115),
    .in5(out_ui_extract_bit_expr_FU_57_i0_fu_spec_428528_429119),
    .in6(out_ui_extract_bit_expr_FU_58_i0_fu_spec_428528_429123),
    .in7(out_lut_expr_FU_66_i0_fu_spec_428528_429159),
    .in8(1'b0),
    .in9(1'b0));
  lut_expr_FU #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) fu_spec_428528_429166 (.out1(out_lut_expr_FU_69_i0_fu_spec_428528_429166),
    .in1(out_const_2),
    .in2(out_ui_extract_bit_expr_FU_59_i0_fu_spec_428528_429127),
    .in3(out_lut_expr_FU_67_i0_fu_spec_428528_429162),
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
    .in1(out_MUX_84_reg_0_0_0_0),
    .wenable(wrenable_reg_0));
  register_SE #(.BITSIZE_in1(3),
    .BITSIZE_out1(3)) reg_1 (.out1(out_reg_1_reg_1),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_and_expr_FU_8_0_8_74_i0_fu_spec_428528_428675),
    .wenable(wrenable_reg_1));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_10 (.out1(out_reg_10_reg_10),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_88_i3_fu_spec_428528_428617),
    .wenable(wrenable_reg_10));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_11 (.out1(out_reg_11_reg_11),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_88_i4_fu_spec_428528_428624),
    .wenable(wrenable_reg_11));
  register_STD #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_12 (.out1(out_reg_12_reg_12),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_27_i0_fu_spec_428528_428687),
    .wenable(wrenable_reg_12));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_13 (.out1(out_reg_13_reg_13),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_89_reg_13_0_0_1),
    .wenable(wrenable_reg_13));
  register_SE #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_14 (.out1(out_reg_14_reg_14),
    .clock(clock),
    .reset(reset),
    .in1(out_MUX_90_reg_14_0_0_0),
    .wenable(wrenable_reg_14));
  register_SE #(.BITSIZE_in1(1),
    .BITSIZE_out1(1)) reg_2 (.out1(out_reg_2_reg_2),
    .clock(clock),
    .reset(reset),
    .in1(out_UUdata_converter_FU_61_i0_fu_spec_428528_428679),
    .wenable(wrenable_reg_2));
  register_SE #(.BITSIZE_in1(29),
    .BITSIZE_out1(29)) reg_3 (.out1(out_reg_3_reg_3),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_rshift_expr_FU_32_0_32_89_i2_fu_spec_428528_428806),
    .wenable(wrenable_reg_3));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_4 (.out1(out_reg_4_reg_4),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_78_i0_fu_spec_428528_428627),
    .wenable(wrenable_reg_4));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_5 (.out1(out_reg_5_reg_5),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_77_i0_fu_spec_428528_428620),
    .wenable(wrenable_reg_5));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_6 (.out1(out_reg_6_reg_6),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_76_i0_fu_spec_428528_428613),
    .wenable(wrenable_reg_6));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_7 (.out1(out_reg_7_reg_7),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_bit_ior_expr_FU_32_0_32_75_i0_fu_spec_428528_428606),
    .wenable(wrenable_reg_7));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_8 (.out1(out_reg_8_reg_8),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_88_i1_fu_spec_428528_428598),
    .wenable(wrenable_reg_8));
  register_STD #(.BITSIZE_in1(32),
    .BITSIZE_out1(32)) reg_9 (.out1(out_reg_9_reg_9),
    .clock(clock),
    .reset(reset),
    .in1(out_ui_pointer_plus_expr_FU_32_32_32_88_i2_fu_spec_428528_428610),
    .wenable(wrenable_reg_9));
  // io-signal post fix
  assign return_port = out_conv_out_const_2_1_32;
  assign OUT_CONDITION_spec_428528_428556 = out_read_cond_FU_6_i0_fu_spec_428528_428556;
  assign OUT_CONDITION_spec_428528_428680 = out_read_cond_FU_17_i0_fu_spec_428528_428680;
  assign OUT_CONDITION_spec_428528_428688 = out_read_cond_FU_28_i0_fu_spec_428528_428688;
  assign OUT_MULTIIF_spec_428528_428820 = out_multi_read_cond_FU_71_i0_fu_spec_428528_428820;

endmodule

// FSM based controller description for spec
// This component has been derived from the input source code and so it does not fall under the copyright of PandA framework, but it follows the input source code copyright, and may be aggregated with components of the BAMBU/PANDA IP LIBRARY.
// Author(s): Component automatically generated by bambu
// License: THIS COMPONENT IS PROVIDED "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTIBILITY AND FITNESS FOR A PARTICULAR PURPOSE.
`timescale 1ns / 1ps
module controller_spec(done_port,
  fuselector_BMEMORY_CTRLN_72_i0_LOAD,
  fuselector_BMEMORY_CTRLN_72_i0_STORE,
  fuselector_BMEMORY_CTRLN_72_i1_LOAD,
  fuselector_BMEMORY_CTRLN_72_i1_STORE,
  fuselector_BMEMORY_CTRLN_72_i2_LOAD,
  fuselector_BMEMORY_CTRLN_72_i2_STORE,
  fuselector_BMEMORY_CTRLN_72_i3_LOAD,
  fuselector_BMEMORY_CTRLN_72_i3_STORE,
  selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0,
  selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1,
  selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0,
  selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0,
  selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1,
  selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0,
  selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0,
  selector_MUX_84_reg_0_0_0_0,
  selector_MUX_89_reg_13_0_0_0,
  selector_MUX_89_reg_13_0_0_1,
  selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0,
  selector_MUX_90_reg_14_0_0_0,
  selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0,
  wrenable_reg_0,
  wrenable_reg_1,
  wrenable_reg_10,
  wrenable_reg_11,
  wrenable_reg_12,
  wrenable_reg_13,
  wrenable_reg_14,
  wrenable_reg_2,
  wrenable_reg_3,
  wrenable_reg_4,
  wrenable_reg_5,
  wrenable_reg_6,
  wrenable_reg_7,
  wrenable_reg_8,
  wrenable_reg_9,
  OUT_CONDITION_spec_428528_428556,
  OUT_CONDITION_spec_428528_428680,
  OUT_CONDITION_spec_428528_428688,
  OUT_MULTIIF_spec_428528_428820,
  clock,
  reset,
  start_port);
  // IN
  input OUT_CONDITION_spec_428528_428556;
  input OUT_CONDITION_spec_428528_428680;
  input OUT_CONDITION_spec_428528_428688;
  input [1:0] OUT_MULTIIF_spec_428528_428820;
  input clock;
  input reset;
  input start_port;
  // OUT
  output done_port;
  output fuselector_BMEMORY_CTRLN_72_i0_LOAD;
  output fuselector_BMEMORY_CTRLN_72_i0_STORE;
  output fuselector_BMEMORY_CTRLN_72_i1_LOAD;
  output fuselector_BMEMORY_CTRLN_72_i1_STORE;
  output fuselector_BMEMORY_CTRLN_72_i2_LOAD;
  output fuselector_BMEMORY_CTRLN_72_i2_STORE;
  output fuselector_BMEMORY_CTRLN_72_i3_LOAD;
  output fuselector_BMEMORY_CTRLN_72_i3_STORE;
  output selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0;
  output selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1;
  output selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0;
  output selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0;
  output selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1;
  output selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0;
  output selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0;
  output selector_MUX_84_reg_0_0_0_0;
  output selector_MUX_89_reg_13_0_0_0;
  output selector_MUX_89_reg_13_0_0_1;
  output selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0;
  output selector_MUX_90_reg_14_0_0_0;
  output selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0;
  output wrenable_reg_0;
  output wrenable_reg_1;
  output wrenable_reg_10;
  output wrenable_reg_11;
  output wrenable_reg_12;
  output wrenable_reg_13;
  output wrenable_reg_14;
  output wrenable_reg_2;
  output wrenable_reg_3;
  output wrenable_reg_4;
  output wrenable_reg_5;
  output wrenable_reg_6;
  output wrenable_reg_7;
  output wrenable_reg_8;
  output wrenable_reg_9;
  parameter [7:0] S_4 = 8'b00010000,
    S_7 = 8'b10000000,
    S_2 = 8'b00000100,
    S_3 = 8'b00001000,
    S_1 = 8'b00000010,
    S_6 = 8'b01000000,
    S_0 = 8'b00000001,
    S_5 = 8'b00100000;
  reg [7:0] _present_state=S_4, _next_state;
  reg done_port;
  reg fuselector_BMEMORY_CTRLN_72_i0_LOAD;
  reg fuselector_BMEMORY_CTRLN_72_i0_STORE;
  reg fuselector_BMEMORY_CTRLN_72_i1_LOAD;
  reg fuselector_BMEMORY_CTRLN_72_i1_STORE;
  reg fuselector_BMEMORY_CTRLN_72_i2_LOAD;
  reg fuselector_BMEMORY_CTRLN_72_i2_STORE;
  reg fuselector_BMEMORY_CTRLN_72_i3_LOAD;
  reg fuselector_BMEMORY_CTRLN_72_i3_STORE;
  reg selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0;
  reg selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1;
  reg selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0;
  reg selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0;
  reg selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1;
  reg selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0;
  reg selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0;
  reg selector_MUX_84_reg_0_0_0_0;
  reg selector_MUX_89_reg_13_0_0_0;
  reg selector_MUX_89_reg_13_0_0_1;
  reg selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0;
  reg selector_MUX_90_reg_14_0_0_0;
  reg selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0;
  reg wrenable_reg_0;
  reg wrenable_reg_1;
  reg wrenable_reg_10;
  reg wrenable_reg_11;
  reg wrenable_reg_12;
  reg wrenable_reg_13;
  reg wrenable_reg_14;
  reg wrenable_reg_2;
  reg wrenable_reg_3;
  reg wrenable_reg_4;
  reg wrenable_reg_5;
  reg wrenable_reg_6;
  reg wrenable_reg_7;
  reg wrenable_reg_8;
  reg wrenable_reg_9;
  
  always @(posedge clock)
    if (reset == 1'b0) _present_state <= S_4;
    else _present_state <= _next_state;
  
  always @(*)
  begin
    done_port = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i0_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i0_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i1_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i1_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i2_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i2_STORE = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i3_LOAD = 1'b0;
    fuselector_BMEMORY_CTRLN_72_i3_STORE = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0 = 1'b0;
    selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1 = 1'b0;
    selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0 = 1'b0;
    selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0 = 1'b0;
    selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1 = 1'b0;
    selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0 = 1'b0;
    selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0 = 1'b0;
    selector_MUX_84_reg_0_0_0_0 = 1'b0;
    selector_MUX_89_reg_13_0_0_0 = 1'b0;
    selector_MUX_89_reg_13_0_0_1 = 1'b0;
    selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0 = 1'b0;
    selector_MUX_90_reg_14_0_0_0 = 1'b0;
    selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0 = 1'b0;
    wrenable_reg_0 = 1'b0;
    wrenable_reg_1 = 1'b0;
    wrenable_reg_10 = 1'b0;
    wrenable_reg_11 = 1'b0;
    wrenable_reg_12 = 1'b0;
    wrenable_reg_13 = 1'b0;
    wrenable_reg_14 = 1'b0;
    wrenable_reg_2 = 1'b0;
    wrenable_reg_3 = 1'b0;
    wrenable_reg_4 = 1'b0;
    wrenable_reg_5 = 1'b0;
    wrenable_reg_6 = 1'b0;
    wrenable_reg_7 = 1'b0;
    wrenable_reg_8 = 1'b0;
    wrenable_reg_9 = 1'b0;
    case (_present_state)
      S_4 :
        if(start_port == 1'b1)
        begin
          selector_MUX_89_reg_13_0_0_1 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_1 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_2 = 1'b1;
          wrenable_reg_3 = 1'b1;
          casez (OUT_MULTIIF_spec_428528_428820)
            2'b10 :
              begin
                _next_state = S_1;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_3 = 1'b0;
              end
            2'b?1 :
              begin
                _next_state = S_7;
                done_port = 1'b1;
                selector_MUX_89_reg_13_0_0_1 = 1'b0;
                wrenable_reg_0 = 1'b0;
                wrenable_reg_1 = 1'b0;
                wrenable_reg_13 = 1'b0;
                wrenable_reg_2 = 1'b0;
                wrenable_reg_3 = 1'b0;
              end
            default:
              begin
                _next_state = S_2;
                selector_MUX_89_reg_13_0_0_1 = 1'b0;
                wrenable_reg_13 = 1'b0;
              end
          endcase
        end
        else
        begin
          _next_state = S_4;
        end
      S_7 :
        begin
          _next_state = S_4;
        end
      S_2 :
        begin
          fuselector_BMEMORY_CTRLN_72_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i1_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i2_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i3_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1 = 1'b1;
          selector_MUX_84_reg_0_0_0_0 = 1'b1;
          wrenable_reg_0 = 1'b1;
          wrenable_reg_10 = 1'b1;
          wrenable_reg_11 = 1'b1;
          wrenable_reg_12 = 1'b1;
          wrenable_reg_4 = 1'b1;
          wrenable_reg_5 = 1'b1;
          wrenable_reg_6 = 1'b1;
          wrenable_reg_7 = 1'b1;
          wrenable_reg_8 = 1'b1;
          wrenable_reg_9 = 1'b1;
          _next_state = S_3;
        end
      S_3 :
        begin
          fuselector_BMEMORY_CTRLN_72_i0_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i1_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i2_STORE = 1'b1;
          fuselector_BMEMORY_CTRLN_72_i3_STORE = 1'b1;
          selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0 = 1'b1;
          selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0 = 1'b1;
          selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0 = 1'b1;
          selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0 = 1'b1;
          selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0 = 1'b1;
          selector_MUX_89_reg_13_0_0_0 = 1'b1;
          selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0 = 1'b1;
          selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          if (OUT_CONDITION_spec_428528_428688 == 1'b1)
            begin
              _next_state = S_1;
            end
          else
            begin
              _next_state = S_2;
              selector_MUX_89_reg_13_0_0_0 = 1'b0;
              wrenable_reg_13 = 1'b0;
            end
        end
      S_1 :
        begin
          wrenable_reg_14 = 1'b1;
          if (OUT_CONDITION_spec_428528_428680 == 1'b0)
            begin
              _next_state = S_0;
            end
          else
            begin
              _next_state = S_6;
              done_port = 1'b1;
              wrenable_reg_14 = 1'b0;
            end
        end
      S_6 :
        begin
          _next_state = S_4;
        end
      S_0 :
        begin
          fuselector_BMEMORY_CTRLN_72_i0_STORE = 1'b1;
          selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0 = 1'b1;
          selector_MUX_90_reg_14_0_0_0 = 1'b1;
          wrenable_reg_13 = 1'b1;
          wrenable_reg_14 = 1'b1;
          if (OUT_CONDITION_spec_428528_428556 == 1'b0)
            begin
              _next_state = S_0;
            end
          else
            begin
              _next_state = S_5;
              done_port = 1'b1;
              selector_MUX_90_reg_14_0_0_0 = 1'b0;
              wrenable_reg_13 = 1'b0;
              wrenable_reg_14 = 1'b0;
            end
        end
      S_5 :
        begin
          _next_state = S_4;
        end
      default :
        begin
          _next_state = S_4;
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
  wire OUT_CONDITION_spec_428528_428556;
  wire OUT_CONDITION_spec_428528_428680;
  wire OUT_CONDITION_spec_428528_428688;
  wire [1:0] OUT_MULTIIF_spec_428528_428820;
  wire done_delayed_REG_signal_in;
  wire done_delayed_REG_signal_out;
  wire fuselector_BMEMORY_CTRLN_72_i0_LOAD;
  wire fuselector_BMEMORY_CTRLN_72_i0_STORE;
  wire fuselector_BMEMORY_CTRLN_72_i1_LOAD;
  wire fuselector_BMEMORY_CTRLN_72_i1_STORE;
  wire fuselector_BMEMORY_CTRLN_72_i2_LOAD;
  wire fuselector_BMEMORY_CTRLN_72_i2_STORE;
  wire fuselector_BMEMORY_CTRLN_72_i3_LOAD;
  wire fuselector_BMEMORY_CTRLN_72_i3_STORE;
  wire selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0;
  wire selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1;
  wire selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0;
  wire selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0;
  wire selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1;
  wire selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0;
  wire selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0;
  wire selector_MUX_84_reg_0_0_0_0;
  wire selector_MUX_89_reg_13_0_0_0;
  wire selector_MUX_89_reg_13_0_0_1;
  wire selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0;
  wire selector_MUX_90_reg_14_0_0_0;
  wire selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0;
  wire wrenable_reg_0;
  wire wrenable_reg_1;
  wire wrenable_reg_10;
  wire wrenable_reg_11;
  wire wrenable_reg_12;
  wire wrenable_reg_13;
  wire wrenable_reg_14;
  wire wrenable_reg_2;
  wire wrenable_reg_3;
  wire wrenable_reg_4;
  wire wrenable_reg_5;
  wire wrenable_reg_6;
  wire wrenable_reg_7;
  wire wrenable_reg_8;
  wire wrenable_reg_9;
  
  controller_spec Controller_i (.done_port(done_delayed_REG_signal_in),
    .fuselector_BMEMORY_CTRLN_72_i0_LOAD(fuselector_BMEMORY_CTRLN_72_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i0_STORE(fuselector_BMEMORY_CTRLN_72_i0_STORE),
    .fuselector_BMEMORY_CTRLN_72_i1_LOAD(fuselector_BMEMORY_CTRLN_72_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i1_STORE(fuselector_BMEMORY_CTRLN_72_i1_STORE),
    .fuselector_BMEMORY_CTRLN_72_i2_LOAD(fuselector_BMEMORY_CTRLN_72_i2_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i2_STORE(fuselector_BMEMORY_CTRLN_72_i2_STORE),
    .fuselector_BMEMORY_CTRLN_72_i3_LOAD(fuselector_BMEMORY_CTRLN_72_i3_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i3_STORE(fuselector_BMEMORY_CTRLN_72_i3_STORE),
    .selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1),
    .selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0(selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0),
    .selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0(selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1),
    .selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0(selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0),
    .selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0(selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0),
    .selector_MUX_84_reg_0_0_0_0(selector_MUX_84_reg_0_0_0_0),
    .selector_MUX_89_reg_13_0_0_0(selector_MUX_89_reg_13_0_0_0),
    .selector_MUX_89_reg_13_0_0_1(selector_MUX_89_reg_13_0_0_1),
    .selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0(selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0),
    .selector_MUX_90_reg_14_0_0_0(selector_MUX_90_reg_14_0_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0(selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
    .wrenable_reg_2(wrenable_reg_2),
    .wrenable_reg_3(wrenable_reg_3),
    .wrenable_reg_4(wrenable_reg_4),
    .wrenable_reg_5(wrenable_reg_5),
    .wrenable_reg_6(wrenable_reg_6),
    .wrenable_reg_7(wrenable_reg_7),
    .wrenable_reg_8(wrenable_reg_8),
    .wrenable_reg_9(wrenable_reg_9),
    .OUT_CONDITION_spec_428528_428556(OUT_CONDITION_spec_428528_428556),
    .OUT_CONDITION_spec_428528_428680(OUT_CONDITION_spec_428528_428680),
    .OUT_CONDITION_spec_428528_428688(OUT_CONDITION_spec_428528_428688),
    .OUT_MULTIIF_spec_428528_428820(OUT_MULTIIF_spec_428528_428820),
    .clock(clock),
    .reset(reset),
    .start_port(start_port));
  datapath_spec Datapath_i (.return_port(return_port),
    .Mout_oe_ram(Mout_oe_ram),
    .Mout_we_ram(Mout_we_ram),
    .Mout_addr_ram(Mout_addr_ram),
    .Mout_Wdata_ram(Mout_Wdata_ram),
    .Mout_data_ram_size(Mout_data_ram_size),
    .OUT_CONDITION_spec_428528_428556(OUT_CONDITION_spec_428528_428556),
    .OUT_CONDITION_spec_428528_428680(OUT_CONDITION_spec_428528_428680),
    .OUT_CONDITION_spec_428528_428688(OUT_CONDITION_spec_428528_428688),
    .OUT_MULTIIF_spec_428528_428820(OUT_MULTIIF_spec_428528_428820),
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
    .fuselector_BMEMORY_CTRLN_72_i0_LOAD(fuselector_BMEMORY_CTRLN_72_i0_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i0_STORE(fuselector_BMEMORY_CTRLN_72_i0_STORE),
    .fuselector_BMEMORY_CTRLN_72_i1_LOAD(fuselector_BMEMORY_CTRLN_72_i1_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i1_STORE(fuselector_BMEMORY_CTRLN_72_i1_STORE),
    .fuselector_BMEMORY_CTRLN_72_i2_LOAD(fuselector_BMEMORY_CTRLN_72_i2_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i2_STORE(fuselector_BMEMORY_CTRLN_72_i2_STORE),
    .fuselector_BMEMORY_CTRLN_72_i3_LOAD(fuselector_BMEMORY_CTRLN_72_i3_LOAD),
    .fuselector_BMEMORY_CTRLN_72_i3_STORE(fuselector_BMEMORY_CTRLN_72_i3_STORE),
    .selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_0),
    .selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1(selector_MUX_0_BMEMORY_CTRLN_72_i0_0_0_1),
    .selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0(selector_MUX_12_BMEMORY_CTRLN_72_i3_0_0_0),
    .selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0(selector_MUX_13_BMEMORY_CTRLN_72_i3_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_0),
    .selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1(selector_MUX_1_BMEMORY_CTRLN_72_i0_1_0_1),
    .selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0(selector_MUX_4_BMEMORY_CTRLN_72_i1_0_0_0),
    .selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0(selector_MUX_5_BMEMORY_CTRLN_72_i1_1_0_0),
    .selector_MUX_84_reg_0_0_0_0(selector_MUX_84_reg_0_0_0_0),
    .selector_MUX_89_reg_13_0_0_0(selector_MUX_89_reg_13_0_0_0),
    .selector_MUX_89_reg_13_0_0_1(selector_MUX_89_reg_13_0_0_1),
    .selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0(selector_MUX_8_BMEMORY_CTRLN_72_i2_0_0_0),
    .selector_MUX_90_reg_14_0_0_0(selector_MUX_90_reg_14_0_0_0),
    .selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0(selector_MUX_9_BMEMORY_CTRLN_72_i2_1_0_0),
    .wrenable_reg_0(wrenable_reg_0),
    .wrenable_reg_1(wrenable_reg_1),
    .wrenable_reg_10(wrenable_reg_10),
    .wrenable_reg_11(wrenable_reg_11),
    .wrenable_reg_12(wrenable_reg_12),
    .wrenable_reg_13(wrenable_reg_13),
    .wrenable_reg_14(wrenable_reg_14),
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


