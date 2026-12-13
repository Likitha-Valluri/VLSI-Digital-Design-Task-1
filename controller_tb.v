// code for testing the digital design 
module controller_tb;

reg reset, enable, input_a, input_b;
wire output_y;

integer i;
reg expected;

controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    $display("R E A B | Expected | Observed");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        expected = (i == 7);

        #10;

        $display("%b %b %b %b |    %b     |    %b",
        reset, enable, input_a, input_b,
        expected, output_y);

        if (output_y !== expected)
            $display("FAIL at test %0d", i);
        else
            $display("PASS at test %0d", i);

    end

    $finish;

end

endmodule
