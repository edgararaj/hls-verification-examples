
module _gold (
    input  wire        clock,
    input  wire        reset,
    input  wire        start_port,
    output wire        done_port,
    input  wire [31:0] n,
    output wire [31:0] return_port
);

  localparam [3:0] S_0 = 4'd0,  // IDLE
                   S_1 = 4'd1,  // LOOP
                   S_2 = 4'd2;  // DONE

  reg [3:0] state = S_0;

  reg signed [31:0] i = 0;
  reg signed [31:0] sum = 0;
  reg signed [31:0] result = 0;

  always @(posedge clock) begin
    if (reset == 1'b0) begin
      state  <= S_0;
      i      <= 0;
      sum    <= 0;
      result <= 0;
    end
    else begin
      case (state)

        // IDLE: wait for start
        S_0: begin
          if (start_port) begin
            i      <= 0;
            sum    <= 0;
            result <= 0;

            if (n > 0)
              state <= S_1;
            else
              state <= S_2;
          end
        end

        // LOOP: execute exactly one iteration per cycle
        S_1: begin
          sum    <= sum + i;
          result <= (sum + i) * 2;
          i      <= i + 1;
		  // BUG: intentional bug
		  //if (i == 8)
		  //  result <= 100;

          if (i + 1 >= n)
            state <= S_2;
        end

        // DONE: signal completion
        S_2: begin
          state <= S_0;
        end

        default: begin
          state <= S_0;
        end

      endcase
    end
  end

  assign done_port   = (state == S_2);
  assign return_port = result;

endmodule

