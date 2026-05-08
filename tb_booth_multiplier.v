`timescale 1ns / 1ps

module tb_booth_multiplier;

    // Parameters
    parameter WIDTH = 8;

    // Testbench Signals
    reg clk;
    reg rst;
    reg start;
    reg signed [WIDTH-1:0] multiplicand;
    reg signed [WIDTH-1:0] multiplier;

    wire signed [(2*WIDTH)-1:0] product;
    wire done;

    // Instantiate the Unit Under Test (UUT)
    booth_multiplier #(WIDTH) uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .multiplicand(multiplicand),
        .multiplier(multiplier),
        .product(product),
        .done(done)
    );

    // Clock Generation (10ns period)
    always #5 clk = ~clk;

    // Reusable Task to apply inputs and print the output
    task test_multiply;
        input signed [WIDTH-1:0] a;
        input signed [WIDTH-1:0] b;
        begin
            @(negedge clk);
            multiplicand = a;
            multiplier = b;
            start = 1;
            
            @(negedge clk);
            start = 0; // De-assert start signal
            
            // Wait for the FSM to assert the done signal
            wait(done);
            
            // Display results
            $display("Time = %0t | %d * %d = %d", $time, multiplicand, multiplier, product);
            @(negedge clk);
        end
    endtask

    initial begin
        $dumpfile("booth.vcd");         // Name of the output file
        $dumpvars(0, tb_booth_multiplier); // Dump all variables in this module
        
        // Initialize Testbench Signals
        clk = 0;
        rst = 1;
        start = 0;
        multiplicand = 0;
        multiplier = 0;

        // Release Reset
        #15 rst = 0;

        $display("--- Starting Booth Multiplier Simulations ---");

        // Test Case 1: Positive * Positive
        test_multiply(8'd7, 8'd3);     // Expected: 21

        // Test Case 2: Positive * Negative
        test_multiply(8'd5, -8'd4);    // Expected: -20

        // Test Case 3: Negative * Positive
        test_multiply(-8'd6, 8'd2);    // Expected: -12

        // Test Case 4: Negative * Negative
        test_multiply(-8'd8, -8'd7);   // Expected: 56

        // Test Case 5: Maximum Positive Values
        test_multiply(8'd127, 8'd127); // Expected: 16129

        // Test Case 6: Multiply by Zero
        test_multiply(8'd15, 8'd0);    // Expected: 0
        
        // Test Case 7: Alternating bits
        test_multiply(8'b01010101, 8'b10101010); 

        #50;
        $display("--- Simulations Complete ---");
        $finish;
    end

endmodule