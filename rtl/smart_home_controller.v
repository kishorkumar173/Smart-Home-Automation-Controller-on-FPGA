module smart_home_controller(

    input clk,
    input rst,

    // Sensors
    input pir_sensor,
    input ldr_dark,
    input temp_high,
    input door_open,

    // Security
    input security_mode,

    // Manual Override
    input manual_override,
    input manual_light,
    input manual_fan,
    input manual_ac,

    // Outputs
    output reg light_out,
    output reg fan_out,
    output reg ac_out,
    output reg alarm_out,
    output reg energy_save

);

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        light_out   <= 0;
        fan_out     <= 0;
        ac_out      <= 0;
        alarm_out   <= 0;
        energy_save <= 0;
    end

    else
    begin

        alarm_out <= 0;

        // Highest Priority
        if(manual_override)
        begin
            light_out <= manual_light;
            fan_out   <= manual_fan;
            ac_out    <= manual_ac;
            energy_save <= 0;
        end

        else
        begin

            // Motion + Darkness
            if(pir_sensor && ldr_dark)
                light_out <= 1;
            else
                light_out <= 0;

            // Temperature Control
            if(temp_high)
            begin
                fan_out <= 1;
                ac_out  <= 1;
            end
            else
            begin
                fan_out <= 0;
                ac_out  <= 0;
            end

            // Security Alarm
            if(security_mode && door_open)
                alarm_out <= 1;

            // Energy Saving
            if(!pir_sensor)
                energy_save <= 1;
            else
                energy_save <= 0;
        end

    end

end

endmodule