`timescale 1ns/1ps

module rom (
    input  wire       clk,
    input  wire [3:0] addr,
    output reg  [7:0] data
);

    reg [7:0] memory [0:15];

    // ROM initialization
    initial begin
        memory[0]  = 8'hA5;
        memory[1]  = 8'h3C;
        memory[2]  = 8'h7F;
        memory[3]  = 8'h12;
        memory[4]  = 8'h89;
        memory[5]  = 8'h45;
        memory[6]  = 8'hD2;
        memory[7]  = 8'h66;
        memory[8]  = 8'hF0;
        memory[9]  = 8'h1B;
        memory[10] = 8'hC3;
        memory[11] = 8'h5A;
        memory[12] = 8'h96;
        memory[13] = 8'h28;
        memory[14] = 8'hBD;
        memory[15] = 8'hE1;
    end

    // Synchronous ROM read
    always @(posedge clk) begin
        data <= memory[addr];
    end

endmodule