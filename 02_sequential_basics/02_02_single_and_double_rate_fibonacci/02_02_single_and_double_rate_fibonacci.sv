//----------------------------------------------------------------------------
// Example
//----------------------------------------------------------------------------

module fibonacci
(
  input               clk,
  input               rst,
  output logic [15:0] num
);

  logic [15:0] num2;

  always_ff @ (posedge clk)
    if (rst)
      { num, num2 } <= { 16'd1, 16'd1 };
    else
      { num, num2 } <= { num2, num + num2 };

endmodule

//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module fibonacci_2
(
  input               clk,
  input               rst,
  output logic [15:0] num,
  output logic [15:0] num2
);

  // Task:
  // Implement a module that generates two fibonacci numbers per cycle

logic [15:0] num3, next_num, next_num2, next_num3;

always_comb begin
    next_num  = num + num2;
    next_num2 = num + (num2 << 1); 
    next_num3 = (num << 1) + num2 + (num2 << 1);
end

always_ff @ (posedge clk) begin
    if (rst) begin
        num  <= 16'd1;
        num2 <= 16'd1;
        num3 <= 16'd2;
    end 
    else begin
        num  <= next_num;
        num2 <= next_num2;
        num3 <= next_num3;
    end
end

endmodule
