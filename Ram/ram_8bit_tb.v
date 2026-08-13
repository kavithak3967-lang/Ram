`timescale 1ns/1ps

module ram_8bit_tb;

    reg        clk;
    reg        we;
    reg  [3:0] addr;
    reg  [7:0] data_in;
    wire [7:0] data_out;

    // Instantiate RAM
    ram_8bit DUT (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Generate waveform
        $dumpfile("ram_8bit.vcd");
        $dumpvars(0, ram_8bit_tb);

        // Initial values
        clk     = 0;
        we      = 0;
        addr    = 0;
        data_in = 0;

        // -------------------------
        // Write AA to address 3
        // -------------------------
        #10;
        we      = 1;
        addr    = 4'd3;
        data_in = 8'hAA;

        #10;
        $display("WRITE: Address = %d, Data = %h",
                 addr, data_in);

        // -------------------------
        // Write 55 to address 5
        // -------------------------
        addr    = 4'd5;
        data_in = 8'h55;

        #10;
        $display("WRITE: Address = %d, Data = %h",
                 addr, data_in);

        // -------------------------
        // Write F0 to address 10
        // -------------------------
        addr    = 4'd10;
        data_in = 8'hF0;

        #10;
        $display("WRITE: Address = %d, Data = %h",
                 addr, data_in);

        // -------------------------
        // Read address 3
        // -------------------------
        we   = 0;
        addr = 4'd3;

        #5;
        $display("READ : Address = %d, Data = %h",
                 addr, data_out);

        // -------------------------
        // Read address 5
        // -------------------------
        addr = 4'd5;

        #5;
        $display("READ : Address = %d, Data = %h",
                 addr, data_out);

        // -------------------------
        // Read address 10
        // -------------------------
        addr = 4'd10;

        #5;
        $display("READ : Address = %d, Data = %h",
                 addr, data_out);

        // -------------------------
        // Read unused address
        // -------------------------
        addr = 4'd7;

        #5;
        $display("READ : Address = %d, Data = %h",
                 addr, data_out);

        #10;

        $finish;

    end

endmodule