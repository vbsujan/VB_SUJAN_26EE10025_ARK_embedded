

`timescale 1ns/1ps

module adder_8bit_testbench;

reg [7:0] A, B;
reg Cin;

wire [7:0] Sum;
wire Cout;

reg [8:0] expected;

integer i;
integer pass_count;
integer fail_count;

adder_8bit uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

task check_result;
    input [7:0] test_A;
    input [7:0] test_B;
    input test_Cin;

    begin
        A = test_A;
        B = test_B;
        Cin = test_Cin;

        #10;

        expected = {1'b0, test_A} +
                   {1'b0, test_B} +
                   test_Cin;

        if ({Cout, Sum} === expected) begin
            pass_count = pass_count + 1;
            $display("PASS | A=%h B=%h Cin=%b | Expected=%h | Actual=%h",
                     A, B, Cin, expected, {Cout, Sum});
        end
        else begin
            fail_count = fail_count + 1;
            $display("FAIL | A=%h B=%h Cin=%b | Expected=%h | Actual=%h",
                     A, B, Cin, expected, {Cout, Sum});
        end
    end
endtask


initial begin

    $dumpfile("adder8_wave.vcd");
    $dumpvars(0, adder_8bit_testbench);

    pass_count = 0;
    fail_count = 0;

    $display("==============================================");
    $display("       8-BIT ADDER VERIFICATION");
    $display("==============================================");

    $display("\n--- Directed Test Cases ---");

    // Test 1: Zero + Zero
    check_result(8'd0, 8'd0, 1'b0);

    // Test 2: Maximum value + 1
    check_result(8'd255, 8'd1, 1'b0);

    // Test 3: Maximum value + Maximum value
    check_result(8'd255, 8'd255, 1'b0);

    // Test 4: Addition with Cin = 1
    check_result(8'd10, 8'd20, 1'b1);

    // Test 5: Carry propagation across all 8 bits
    check_result(8'b11111111, 8'b00000001, 1'b0);

    // Test 6: Carry propagation with external Cin
    check_result(8'b11111111, 8'b00000000, 1'b1);

    // Test 7: Carry from lower nibble to upper nibble
    check_result(8'b00001111, 8'b00000001, 1'b0);

    // Test 8: Carry propagation across upper nibble
    check_result(8'b11110000, 8'b00010000, 1'b0);

    // Test 9: Alternating bit patterns
    check_result(8'b10101010, 8'b01010101, 1'b0);

    // Test 10: Both operands zero, Cin = 1
    check_result(8'd0, 8'd0, 1'b1);

    $display("\n--- Random Test Cases ---");

    for (i = 0; i < 100; i = i + 1) begin
        check_result($random, $random, $random);
    end

    $display("\n==============================================");
    $display("          VERIFICATION SUMMARY");
    $display("==============================================");

    $display("Total Tests : %0d", pass_count + fail_count);
    $display("Passed      : %0d", pass_count);
    $display("Failed      : %0d", fail_count);

    if (fail_count == 0)
        $display("FINAL RESULT: ALL TESTS PASSED!");
    else
        $display("FINAL RESULT: VERIFICATION FAILED!");

    $display("==============================================");

    $finish;

end

endmodule
