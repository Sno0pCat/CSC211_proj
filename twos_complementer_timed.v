// Serial Two's Complementer with Explicit Gate Delays (t_NAND = 1ns)

module twos_complementer (
    input clk,
    input rst_n, 
    input x,
    input r,
    output y
);
    
   
    reg state_reg; 
    wire D; // Input to the D-FF (final_next_state)

    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state_reg <= 1'b0;
        end else begin
            
            state_reg <= #4 D; // t_C -> Q delay of 4ns
        end
    end

   
    wire next_state;
    or #(2) G_OR_NEXT (next_state, state_reg, x);

    
    wire not_r;
    wire and_mux;

    // 1. NOT r (1ns)
    not #(1) G_NOT_R (not_r, r);
    
    // 2. AND gate for the MUX logic: (NOT r AND next_state) (2ns)
    and #(2) G_AND_MUX (and_mux, not_r, next_state);
    
    
    assign D = and_mux; // final_next_state is D

  
    xor #(4) G_XOR_Y (y, state_reg, x);

endmodule