
module twos_complementer (
    input clk,
    input rst_n, 
    input x,
    input r,

    output y 
);

    reg state_reg; 

   
    wire next_state; 
    wire final_next_state;


    
    assign y = state_reg ^ x; 
    
    assign next_state = state_reg | x;
    assign final_next_state = r ? 1'b0 : next_state; 

    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_reg <= 1'b0;
        end else begin
            state_reg <= final_next_state;
        end
    end

endmodule