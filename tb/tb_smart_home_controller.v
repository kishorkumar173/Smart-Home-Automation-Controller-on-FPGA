`timescale 1ns/1ps

module tb_smart_home_controller;

reg clk;
reg rst;

reg pir_sensor;
reg ldr_dark;
reg temp_high;
reg door_open;

reg security_mode;

reg manual_override;
reg manual_light;
reg manual_fan;
reg manual_ac;

wire light_out;
wire fan_out;
wire ac_out;
wire alarm_out;
wire energy_save;

smart_home_controller DUT(

    .clk(clk),
    .rst(rst),

    .pir_sensor(pir_sensor),
    .ldr_dark(ldr_dark),
    .temp_high(temp_high),
    .door_open(door_open),

    .security_mode(security_mode),

    .manual_override(manual_override),
    .manual_light(manual_light),
    .manual_fan(manual_fan),
    .manual_ac(manual_ac),

    .light_out(light_out),
    .fan_out(fan_out),
    .ac_out(ac_out),
    .alarm_out(alarm_out),
    .energy_save(energy_save)

);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    pir_sensor = 0;
    ldr_dark = 0;
    temp_high = 0;
    door_open = 0;

    security_mode = 0;

    manual_override = 0;
    manual_light = 0;
    manual_fan = 0;
    manual_ac = 0;

    #20;
    rst = 0;

    // Motion + Dark
    #20;
    pir_sensor = 1;
    ldr_dark = 1;

    // High Temperature
    #20;
    temp_high = 1;

    // Security Alarm
    #20;
    security_mode = 1;
    door_open = 1;

    // Manual Override
    #20;
    manual_override = 1;
    manual_light = 1;
    manual_fan = 1;
    manual_ac = 0;

    // Energy Saving
    #20;
    manual_override = 0;
    pir_sensor = 0;

    #40;

    $finish;

end

initial
begin
    $dumpfile("smart_home.vcd");
    $dumpvars(0,tb_smart_home_controller);
end

endmodule