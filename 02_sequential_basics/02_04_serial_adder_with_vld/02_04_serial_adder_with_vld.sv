//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module serial_adder_with_vld
(
  input  clk,
  input  rst,
  input  vld,
  input  a,
  input  b,
  input  last,
  output sum
);

  

  wire carry_d;
  logic carry;
  assign sum = a ^ b ^ carry ;
  assign carry_d = ( a & b ) | ( a & carry ) | ( b & carry ) ;

  always_ff @ (posedge clk )
    if (rst) 
      carry   <= '0;
    else begin
      if (vld)
        carry   <= (last) ? '0 : carry_d;
    end
    

endmodule
