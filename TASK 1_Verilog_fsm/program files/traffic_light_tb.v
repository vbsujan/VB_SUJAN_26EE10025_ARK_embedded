
`timescale 1ns/1ps

module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] main;
    wire [2:0] side;

    traffic_light uut (
        .clk(clk),
        .reset(reset),
        .main(main),
        .side(side)
    );

    always #5 clk = ~clk;

    initial begin
    $dumpfile("traffic_light.vcd");
    $dumpvars(0, traffic_light_tb);

    clk = 0;
    reset = 1;

    #12 reset = 0;

    #300;

    reset = 1;
    #10 reset = 0;

    #300;

    $finish;
end

    initial begin
        $monitor("Time=%0t | Reset=%b | State=%b | Timer=%d | Main=%b | Side=%b",
                 $time, reset, uut.state, uut.timer, main, side);
    end
endmodule
