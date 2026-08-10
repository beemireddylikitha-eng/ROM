`timescale 1ns/1ps

module rom_tb;

    reg        clk;
    reg  [3:0] addr;
    wire [7:0] data;

    // Instantiate ROM
    rom uut (
        .clk  (clk),
        .addr (addr),
        .data (data)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        // Create waveform file
        $dumpfile("rom.vcd");
        $dumpvars(0, rom_tb);

        clk  = 1'b0;
        addr = 4'b0000;

        $display("====================================");
        $display("          ROM TESTBENCH");
        $display("====================================");
        $display("Time\tAddress\tData");
        $display("------------------------------------");

        // Test all ROM addresses
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd1;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd2;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd3;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd4;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd5;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd6;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd7;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd8;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd9;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd10;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd11;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd12;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd13;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd14;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        addr = 4'd15;
        #10;
        $display("%0t\t%0d\t%h", $time, addr, data);

        $display("------------------------------------");
        $display("ROM simulation completed.");
        $display("====================================");

        #10;
        $finish;
    end

endmodule