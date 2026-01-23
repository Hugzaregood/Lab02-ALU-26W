//=========================================================================
// Name & Email must be EXACTLY as in Gradescope roster!
// Name: Nicholas Castellanos
// Email: ncast094@ucr.edu
// 
// Assignment name: Lab 2 - ALU
// Lab section: 021
// TA: Allan Knight
// 
// I hereby certify that I have not received assistance on this assignment,
// or used code, from ANY outside source other than the instruction team
// (apart from what was provided in the starter file).
//
//=========================================================================

`timescale 1ns / 1ps

module myalu_tb;
    parameter NUMBITS = 32;

    // Inputs
    reg clk;
    reg reset;
    reg [NUMBITS-1:0] A;
    reg [NUMBITS-1:0] B;
    reg [1:0] alu_op;
    reg [5:0] instr_5_0;
    
    
    // Outputs
    wire [NUMBITS-1:0] result;
    reg [NUMBITS-1:0] expected_result;
    wire [3:0] alu_contr;
    wire zero;


    // -------------------------------------------------------
    // Setup output file for possible debugging uses
    // -------------------------------------------------------
    initial
    begin
        $dumpfile("lab02.vcd");
        $dumpvars(0);
    end

    // -------------------------------------------------------
    // Instantiate the Unit Under Test (UUT)
    // -------------------------------------------------------

    alu_control control(
        .alu_op(alu_op),
        .funct(instr_5_0),
        .alu_control(alu_contr)
    );

    alu uut (
        .alu_control(alu_contr),
        .A(A), 
        .B(B), 
        .result(result), 
        .zero(zero)
    );

    initial begin 
    
        clk = 0; reset = 1; #50; 
        clk = 1; reset = 1; #50; 
        clk = 0; reset = 0; #50; 
        clk = 1; reset = 0; #50; 
         
        forever begin 
            clk = ~clk; #50; 
        end 
    end 
    
    integer totalTests = 0;
    integer failedTests = 0;
    
    task test_case(
        input [1:0] alu_op_val, 
        input [5:0] instr_5_0_val,
        input [NUMBITS-1:0] A_val,
        input [NUMBITS-1:0] B_val,
        input expected_zero_val,
        input [NUMBITS-1:0] expected_result_val);
        begin
            totalTests = totalTests + 1;
            alu_op = alu_op_val;
            instr_5_0 = instr_5_0_val;
            A = A_val;
            B = B_val;
            expected_result = expected_result_val;

            #100; // Wait 
            if (expected_result !== result || zero !== expected_zero_val) begin
                $write("failed\n");
                failedTests = failedTests + 1;
            end else begin
                $write("passed\n");
            end
            #10; // Wait 
        end

    endtask

    initial begin // Test suite
        // Reset
        @(negedge reset); // Wait for reset to be released (from another initial block)
        @(posedge clk);   // Wait for first clock out of reset 
        #10; // Wait 10 cycles 

        // Additional test cases
        // ---------------------------------------------
        // Testing unsigned additions 
        // --------------------------------------------- 

        // Code necessary for each test case 
        $write("\tTest Case 1: And ... ");
        test_case(2, 6'h24, 32'h1111, 32'hffff, 1'b0, 32'h1111);

        // Copy the code above and change params to do tests from table 
        // Test Case 2: AND (zero)
        $write("\tTest Case 2: And (zero) ... ");
        test_case(2'b10, 6'h24, 32'h0000, 32'hffff, 1'b1, 32'h0000);

        // Test Case 3: OR
        $write("\tTest Case 3: Or ... ");
        test_case(2'b10, 6'h25, 32'h1111, 32'hffff, 1'b0, 32'hffff);

        // Test Case 4: OR (zero)
        $write("\tTest Case 4: Or (zero) ... ");
        test_case(2'b10, 6'h25, 32'h0000, 32'h0000, 1'b1, 32'h0000);

        // Test Case 5: ADD
        $write("\tTest Case 5: Add ... ");
        test_case(2'b10, 6'h20, 32'h0001, 32'hffff, 1'b0, 32'h00010000);

        // Test Case 6: ADD
        $write("\tTest Case 6: Add ... ");
        test_case(2'b10, 6'h20, 32'h1111, 32'hffff, 1'b0, 32'h00011110);

        // Test Case 7: ADD (zero)
        $write("\tTest Case 7: Add (zero) ... ");
        test_case(2'b10, 6'h20, 32'h0001, 32'hffffffff, 1'b1, 32'h00000000);

        // Test Case 8: ADD (neg result)
        $write("\tTest Case 8: Add (neg) ... ");
        test_case(2'b10, 6'h20, 32'h0001, 32'hfffffffe, 1'b0, 32'hffffffff);

        // Test Case 9: SUB
        $write("\tTest Case 9: Sub ... ");
        test_case(2'b10, 6'h22, 32'h0001, 32'hffffffff, 1'b0, 32'h00000002);

        // Test Case 10: SUB
        $write("\tTest Case 10: Sub ... ");
        test_case(2'b10, 6'h22, 32'hffffffff, 32'h0001, 1'b0, 32'hfffffffe);

        // Test Case 11: SUB (zero)
        $write("\tTest Case 11: Sub (zero) ... ");
        test_case(2'b10, 6'h22, 32'hffffffff, 32'hffffffff, 1'b1, 32'h00000000);

        // Test Case 12: SUB (zero)
        $write("\tTest Case 12: Sub (zero) ... ");
        test_case(2'b10, 6'h22, 32'h0001, 32'h0001, 1'b1, 32'h00000000);

        // Test Case 13: SLT (equal -> 0)
        $write("\tTest Case 13: SLT (eq) ... ");
        test_case(2'b10, 6'h2A, 32'h0002, 32'h0002, 1'b1, 32'h00000000);

        // Test Case 14: SLT (A>B -> 0)
        $write("\tTest Case 14: SLT (A>B) ... ");
        test_case(2'b10, 6'h2A, 32'h0002, 32'h0001, 1'b1, 32'h00000000);

        // Test Case 15: SLT (A<B -> 1)
        $write("\tTest Case 15: SLT (A<B) ... ");
        test_case(2'b10, 6'h2A, 32'h0001, 32'h0002, 1'b0, 32'h00000001);

        // Test Case 16: SLT (signed: -1 < 1 -> 1)
        $write("\tTest Case 16: SLT (-1<1) ... ");
        test_case(2'b10, 6'h2A, 32'hffffffff, 32'h0001, 1'b0, 32'h00000001);

        // Test Case 17: SLT (signed: 1 < -1 -> 0)
        $write("\tTest Case 17: SLT (1<-1) ... ");
        test_case(2'b10, 6'h2A, 32'h0001, 32'hffffffff, 1'b1, 32'h00000000);

        // Test Case 18: NOR
        $write("\tTest Case 18: NOR ... ");
        test_case(2'b10, 6'h27, 32'h1111, 32'hffff, 1'b0, 32'hffff0000);

        // Test Case 19: NOR (all ones)
        $write("\tTest Case 19: NOR (all1) ... ");
        test_case(2'b10, 6'h27, 32'h0000, 32'h0000, 1'b0, 32'hffffffff);

        // Test Case 20: LW/SW style (alu_op=00 => ADD)
        $write("\tTest Case 20: alu_op=00 (ADD) ... ");
        test_case(2'b00, 6'h27, 32'h0001, 32'hffff, 1'b0, 32'h00010000);

        // Test Case 21: BEQ style (alu_op=01 => SUB)
        $write("\tTest Case 21: alu_op=01 (SUB) ... ");
        test_case(2'b01, 6'h2A, 32'hffff, 32'h0001, 1'b0, 32'h0000fffe);

        // Test Case 22: BEQ style (SUB -> zero)
        $write("\tTest Case 22: alu_op=01 (SUB zero) ... ");
        test_case(2'b01, 6'h24, 32'h0001, 32'h0001, 1'b1, 32'h00000000);
       

        // -------------------------------------------------------
        // End testing
        // -------------------------------------------------------
        $write("\n-------------------------------------------------------");
        $write("\nTesting complete\nPassed %0d / %0d tests", totalTests-failedTests,totalTests);
        $write("\n-------------------------------------------------------\n");
        $finish;
    end
endmodule