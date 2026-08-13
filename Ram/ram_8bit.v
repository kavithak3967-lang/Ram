module ram_8bit (
    input        clk,
    input        we,
    input  [3:0] addr,
    input  [7:0] data_in,
    output [7:0] data_out
);

    // 16 memory locations, each 8 bits wide
    reg [7:0] memory [0:15];

    // Write operation
    always @(posedge clk) begin
        if (we)
            memory[addr] <= data_in;
    end

    // Read operation
    assign data_out = memory[addr];

endmodule