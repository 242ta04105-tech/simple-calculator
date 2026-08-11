```verilog
//======================================================
// Testbench for Simple Verilog Calculator
// File: calculator_tb.v
//======================================================

`timescale 1ns/1ps

module calculator_tb;

    // Testbench signals
    reg  [3:0] A;
    reg  [3:0] B;
    reg  [1:0] OP;

    wire [7:0] RESULT;
    wire       ERROR;

    // Instantiate the calculator
    calculator uut (
        .A(A),
        .B(B),
        .OP(OP),
        .RESULT(RESULT),
        .ERROR(ERROR)
    );

    // Test cases
    initial begin

        // Display header
        $display("==============================================");
        $display("       SIMPLE VERILOG CALCULATOR TEST");
        $display("==============================================");
        $display("Time\tA\tB\tOP\tRESULT\tERROR");
        $display("----------------------------------------------");

        // Test 1: Addition
        A = 4'd5;
        B = 4'd3;
        OP = 2'b00;
        #10;
        $display("%0t\t%d\t%d\tADD\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 2: Addition
        A = 4'd9;
        B = 4'd6;
        OP = 2'b00;
        #10;
        $display("%0t\t%d\t%d\tADD\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 3: Subtraction
        A = 4'd9;
        B = 4'd4;
        OP = 2'b01;
        #10;
        $display("%0t\t%d\t%d\tSUB\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 4: Subtraction
        A = 4'd7;
        B = 4'd2;
        OP = 2'b01;
        #10;
        $display("%0t\t%d\t%d\tSUB\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 5: Multiplication
        A = 4'd4;
        B = 4'd3;
        OP = 2'b10;
        #10;
        $display("%0t\t%d\t%d\tMUL\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 6: Multiplication
        A = 4'd7;
        B = 4'd5;
        OP = 2'b10;
        #10;
        $display("%0t\t%d\t%d\tMUL\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 7: Division
        A = 4'd8;
        B = 4'd2;
        OP = 2'b11;
        #10;
        $display("%0t\t%d\t%d\tDIV\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 8: Division
        A = 4'd15;
        B = 4'd3;
        OP = 2'b11;
        #10;
        $display("%0t\t%d\t%d\tDIV\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Test 9: Division by zero
        A = 4'd10;
        B = 4'd0;
        OP = 2'b11;
        #10;
        $display("%0t\t%d\t%d\tDIV0\t%d\t%b",
                 $time, A, B, RESULT, ERROR);

        // Finish simulation
        $display("----------------------------------------------");
        $display("          TEST COMPLETED");
        $display("==============================================");

        $finish;
    end

endmodule
```
