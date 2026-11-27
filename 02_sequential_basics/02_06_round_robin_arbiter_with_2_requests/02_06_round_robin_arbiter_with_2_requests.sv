//----------------------------------------------------------------------------
// Task
//----------------------------------------------------------------------------

module round_robin_arbiter_with_2_requests
(
    input        clk,
    input        rst,
    input        [1:0] requests,
    output logic [1:0] grants
);
    
    logic [1:0] priority_reg;

    always_ff @(posedge clk ) 
    if (rst)
        priority_reg <= 2'b01;

    else if (grants != 2'b00)
        priority_reg <= ~grants;
    

 always_comb begin

    grants[0] = 1'b0; 
    grants[1] = 1'b0;

    if (requests[0]== 1'b1)
    begin
        if (priority_reg[0]==1'b1 || requests[1]== 1'b0)
            grants[0]=1'b1; 
    end

    if (requests[1]== 1'b1)
    begin
        if (priority_reg[1]==1'b1 || requests[0]== 1'b0)
            grants[1]=1'b1; 
    end

 end
endmodule
// Task:
    // Implement a "arbiter" module that accepts up to two requests
    // and grants one of them to operate in a round-robin manner.
    //
    // The module should maintain an internal register
    // to keep track of which requester is next in line for a grant.
    //
    // Note:
    // Check the waveform diagram in the README for better understanding.
    //
    // Example:
    // requests -> 01 00 10 11 11 00 11 00 11 11
    // grants   -> 01 00 10 01 10 00 01 00 10 01
