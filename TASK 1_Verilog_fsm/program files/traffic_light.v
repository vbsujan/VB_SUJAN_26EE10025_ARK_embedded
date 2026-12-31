
module traffic_light (
    input wire clk,
    input wire reset,
    output reg [2:0] main,
    output reg [2:0] side
);
    localparam S0 = 2'b00;
    localparam S1 = 2'b01;
    localparam S2 = 2'b10;
    localparam S3 = 2'b11;

    localparam GREEN_TIME = 5;
    localparam YELLOW_TIME = 2;

    reg [1:0] state;
    reg [3:0] timer;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S0;
            timer <= 0;
        end
        else begin
            case (state)
                S0: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S1;
                        timer <= 0;
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end
                S1: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S2;
                        timer <= 0;
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end
                S2: begin
                    if (timer == GREEN_TIME - 1) begin
                        state <= S3;
                        timer <= 0;
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end
                S3: begin
                    if (timer == YELLOW_TIME - 1) begin
                        state <= S0;
                        timer <= 0;
                    end
                    else begin
                        timer <= timer + 1;
                    end
                end
                default: begin
                    state <= S0;
                    timer <= 0;
                end
            endcase
        end
    end

    always @(*) begin
        case (state)
            S0: begin
                main = 3'b001;
                side = 3'b100;
            end
            S1: begin
                main = 3'b010;
                side = 3'b100;
            end
            S2: begin
                main = 3'b100;
                side = 3'b001;
            end
            S3: begin
                main = 3'b100;
                side = 3'b010;
            end
            default: begin
                main = 3'b100;
                side = 3'b100;
            end
        endcase
    end
endmodule
