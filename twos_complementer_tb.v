`timescale 1ns / 1ps

module twos_complementer_tb;

    reg clk;
    reg rst_n;
    reg x;
    reg r;
    wire y;

    
    parameter T_CLK = 100; // 100 ns period -> 10 MHz frequency
    initial begin
        clk = 1'b0;
        forever #(T_CLK/2) clk = ~clk; // Toggle clock every 50 ns
    end

    twos_complementer DUT (
        .clk(clk),
        .rst_n(rst_n),
        .x(x),
        .r(r),
        .y(y)
    );

    initial begin
        $dumpfile("twos_complementer.vcd"); 
        $dumpvars(0, twos_complementer_tb); 
    end

    initial begin
        rst_n = 1'b0; // Start with active-low reset
        x = 1'b0;
        r = 1'b0;

        #10 rst_n = 1'b1; // Release reset after 10 ns

        
        @(posedge clk); 
        
        // Number 1: 11001011 (-53, 8 bits)
        // Bit 0: x=1, r=0. Output: 1. State: 0 -> 1 (Search -> Invert)
        x = 1'b1; r = 1'b0; @(posedge clk); 
        
        // Bit 1: x=1, r=0. Output: 0. State: 1 -> 1 (Invert -> Invert)
        x = 1'b1; r = 1'b0; @(posedge clk); 
        
        // Bit 2: x=0, r=0. Output: 1. State: 1 -> 1
        x = 1'b0; r = 1'b0; @(posedge clk); 
        
        // Bit 3: x=0, r=0. Output: 1. State: 1 -> 1
        x = 1'b0; r = 1'b0; @(posedge clk); 
        
        // Bit 4: x=1, r=0. Output: 0. State: 1 -> 1
        x = 1'b1; r = 1'b0; @(posedge clk); 
        
        // Bit 5: x=0, r=0. Output: 1. State: 1 -> 1
        x = 1'b0; r = 1'b0; @(posedge clk); 
        
        // Bit 6: x=1, r=0. Output: 0. State: 1 -> 1
        x = 1'b1; r = 1'b0; @(posedge clk); 
        
        
        x = 1'b1; r = 1'b1; @(posedge clk); 
        
        
        // Bit 0: x=0, r=0. Output: 0. State: 0 -> 0 (Search -> Search)
        x = 1'b0; r = 1'b0; @(posedge clk); 

        // Bit 1: x=1, r=0. Output: 1. State: 0 -> 1 (Search -> Invert)
        x = 1'b1; r = 1'b0; @(posedge clk); 

        // Bit 2: x=0, r=0. Output: 1. State: 1 -> 1
        x = 1'b0; r = 1'b0; @(posedge clk); 
        
        // Bit 3 (MSB): x=1, r=1 (Reset for next number). Output: 0. State: 1 -> 0
        x = 1'b1; r = 1'b1; @(posedge clk); 

        #100 $finish;
    end

endmodule