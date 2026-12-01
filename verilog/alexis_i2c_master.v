`timescale 1ns/1ps
// Created by Alexis Cruz-Ayala
// Honduran Engineer 11/27/2026
// I2C Master for reading IMU (insert IMU here)

module i2c_master(
    input        clk_400kHz,
    input        reset     , // hook this up to some button on the board
    inout        SDA       , // our data line
    // going to make the assumption that 1. we are receiving one byte of data and 2. we are just generalizing for whatever the imu will spit out at us
    // "I2C data bytes are defined to be 8-bits long."
    output [7:0] imu_data  ,
    output       SDA_dir   , // direction of SDA / either  to or from master
    // "Communication with all registers of the device is performed using I2C at 400kHz"
    output       SCL       , // standard clock signal / 400kHz?
    );

    // since our clock is 400kHz and our SCL also needs to be at 400kHz then we don't need
    // to step our clock down

    assign SCL = clk_400kHz;
    
    // this is the address of the sensor we are trying to read
    parameter [7:0] sensor_address = 8'b0000_0000; 
    

endmodule