`timescale 1ns/1ps

module crc_tb;

    reg clk;
    reg start;
    reg [4:0] generatorPolynomial;
    reg [7:0] data;
    wire [3:0] checkSum;
    wire done;

    // Instantiate CRC module
    crc uut (
        .clk(clk),
        .start(start),
        .generatorPolynomial(generatorPolynomial),
        .data(data),
        .checkSum(checkSum),
        .done(done)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        start = 0;
        
        generatorPolynomial = 5'b10110; // x^4 + x^2 + x^1
        data = 8'b10011010;             // Example data

        // Apply start pulse for 1 clock
        #10 start = 1;
        #10 start = 0;

        // Wait for completion
        wait(done == 1);
        #2;

        $display("Data        = %b", data);
        $display("Polynomial  = %b", generatorPolynomial);
        $display("Checksum    = %b", checkSum);
        $display("Codeword    = %b%b", data, checkSum);

        #10;
        $finish;
    end

endmodule
