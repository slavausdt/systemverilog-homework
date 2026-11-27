//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module add
(
  input  [3:0] a, b,
  output [3:0] sum
);

  assign sum = a + b;

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module signed_add_with_saturation
(
  input  logic [3:0] a, b,
  output logic [3:0] sum
);
logic signed [4:0] sign_sum;
assign sign_sum = signed'(a) + signed'(b);
always_comb
begin
  if (sign_sum > 7)
    sum=4'b0111;
  else if (sign_sum < -8 )
    sum = 4'b1000;
  else
    sum = sign_sum[3:0];
end



/* logic overflow;
logic [3:0] f_sum;
assign f_sum = a+b;
assign sum = overflow ? (a[3]? 4'b1000 : 4'b0111) : a + b;

always_comb
begin
  if (~a[3] & ~b[3])
     overflow = f_sum[3] ? 1'b1 : 1'b0 ;
  else if (a[3] & b[3])
     overflow = f_sum[3] ? 1'b0 : 1'b1 ;
  else
     overflow = 0 ;
end */



  // Task:
  //
  // Implement a module that adds two signed numbers with saturation.
  //
  // "Adding with saturation" means:
  //
  // When the result does not fit into 4 bits,
  // and the arguments are positive,
  // the sum should be set to the maximum positive number.
  //
  // When the result does not fit into 4 bits,
  // and the arguments are negative,
  // the sum should be set to the minimum negative number.


endmodule
