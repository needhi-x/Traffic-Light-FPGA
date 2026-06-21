`timescale 1ns/1ps

module traffic_tb;

reg clk = 0;
reg reset = 1;
reg emergency = 0;
reg pedestrian = 0;

wire ns_green, ns_yellow, ns_red;
wire ew_green, ew_yellow, ew_red;

// DUT
traffic_light_controller uut (
    .clk(clk),
    .reset(reset),
    .emergency(emergency),
    .pedestrian(pedestrian),
    .ns_green(ns_green),
    .ns_yellow(ns_yellow),
    .ns_red(ns_red),
    .ew_green(ew_green),
    .ew_yellow(ew_yellow),
    .ew_red(ew_red)
);

// Clock generation (TOGGLING)
always #5 clk = ~clk;

// Simulation sequence
initial begin

    // Reset phase
    #10 reset = 0;

    // Normal operation
    #100;

    // 🚶 Pedestrian request
    pedestrian = 1;
    #10 pedestrian = 0;

    #100;

    // 🚑 Emergency
    emergency = 1;
    #20 emergency = 0;

    #100;

    // End simulation
    $finish;
end

endmodule