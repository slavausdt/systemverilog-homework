//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module posedge_detector (input clk, rst, a, output detected);

  logic a_r;

  // Note:
  // The a_r flip-flop input value d propogates to the output q
  // only on the next clock cycle.

  always_ff @ (posedge clk)
    if (rst)
      a_r <= '0;
    else
      a_r <= a;

  assign detected = ~ a_r & a;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module one_cycle_pulse_detector (input clk, rst, a, output detected);

  // Task:
  // Create an one cycle pulse (010) detector.
  //
  // Note:
  // See the testbench for the output format ($display task).

/* logic a_r; 
logic a_r_r; 

  always_ff @ (posedge clk)
    if (rst) begin
      a_r <= '0;
      a_r_r <= '0;
    end
    else begin
      a_r <= a;
      a_r_r <= a_r ;
    end
assign detected = ~ a_r_r & a_r & ~a ; */

typedef enum {S0 , S1 , S2 } state_e;
state_e state , next_state ;

always_ff @ (posedge clk)
  if (rst)
      state <= S0 ;
  else 
      state <= next_state ;

always_comb
    begin
        next_state = state;

        case (state)
        S0: next_state = a ? S0 : S1;
        S1: next_state = a ? S2 : S1;
        S2: next_state = a ? S1 : S0;
        
        endcase
    end

    assign detected  = ( ~a & state == S2);



endmodule
