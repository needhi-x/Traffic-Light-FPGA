`timescale 1ns/1ps

module traffic_light_controller(
    input clk,
    input reset,
    input emergency,
    input pedestrian,
    output reg ns_green, ns_yellow, ns_red,
    output reg ew_green, ew_yellow, ew_red
);

// State encoding
parameter S_NS_GREEN  = 0,
          S_NS_YELLOW = 1,
          S_EW_GREEN  = 2,
          S_EW_YELLOW = 3;

// Timing parameters
parameter GREEN_TIME  = 20;
parameter YELLOW_TIME = 10;

reg [1:0] state;
reg [7:0] counter;

// State + Counter Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= S_NS_GREEN;
        counter <= 0;
    end else begin

        // 🚑 Emergency override
        if (emergency) begin
            state <= S_NS_GREEN;
            counter <= 0;
        end else begin
            counter <= counter + 1;

            case (state)
                S_NS_GREEN: begin
                    if (counter >= GREEN_TIME || pedestrian) begin
                        state <= S_NS_YELLOW;
                        counter <= 0;
                    end
                end

                S_NS_YELLOW: begin
                    if (counter >= YELLOW_TIME) begin
                        state <= S_EW_GREEN;
                        counter <= 0;
                    end
                end

                S_EW_GREEN: begin
                    if (counter >= GREEN_TIME) begin
                        state <= S_EW_YELLOW;
                        counter <= 0;
                    end
                end

                S_EW_YELLOW: begin
                    if (counter >= YELLOW_TIME) begin
                        state <= S_NS_GREEN;
                        counter <= 0;
                    end
                end
            endcase
        end
    end
end

// Output Logic
always @(*) begin
    // Default OFF
    ns_green = 0; ns_yellow = 0; ns_red = 0;
    ew_green = 0; ew_yellow = 0; ew_red = 0;

    case (state)
        S_NS_GREEN: begin
            ns_green = 1;
            ew_red = 1;
        end

        S_NS_YELLOW: begin
            ns_yellow = 1;
            ew_red = 1;
        end

        S_EW_GREEN: begin
            ew_green = 1;
            ns_red = 1;
        end

        S_EW_YELLOW: begin
            ew_yellow = 1;
            ns_red = 1;
        end
    endcase
end

endmodule