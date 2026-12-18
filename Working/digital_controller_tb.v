
`timescale 1ns/1ps

module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $dumpfile("timing_waveform.vcd");
        $dumpvars(0, digital_controller_tb);

        $monitor("Time=%0t | Reset=%b Enable=%b A=%b B=%b | Output=%b",
                 $time, reset, enable, input_a, input_b, output_y);

        // Test 1: Normal operation
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        #10;
        $display("T01 Normal Input: Expected=1 Observed=%b", output_y);

        // Test 2: Enable disabled
        enable = 0;
        #10;
        $display("T02 Enable Disabled: Expected=0 Observed=%b", output_y);

        // Test 3: Active-high reset
        reset = 1; enable = 1;
        #10;
        $display("T03 Reset Active: Expected=0 Observed=%b", output_y);

        // Test 4: Input A low
        reset = 0; input_a = 0;
        #10;
        $display("T04 Input A Low: Expected=0 Observed=%b", output_y);

        // Test 5: Input B low
        input_a = 1; input_b = 0;
        #10;
        $display("T05 Input B Low: Expected=0 Observed=%b", output_y);

        // Test 6: Unknown input - synthetic test
        input_b = 1; input_a = 1'bx;
        #10;
        $display("T06 Unknown Input: Expected=X Observed=%b", output_y);

        // Test 7: High impedance input - synthetic test
        input_a = 1'bz;
        #10;
        $display("T07 High Impedance Input: Expected=X Observed=%b", output_y);

        // Return to normal operation
        input_a = 1;
        #10;
        $display("T08 Return to Normal: Expected=1 Observed=%b", output_y);

        $finish;
    end

endmodule
