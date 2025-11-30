module crc(
    input  wire       clk,
    input  wire       start,
  input  wire [4:0] generatorPolynomial,
  input  wire [7:0] data,
  output reg  [3:0] checkSum,
    output reg        done
);

  reg [11:0] array;
    integer count;

    always @(posedge clk) begin
        if (start) begin
            array  <= {data, 4'b0000}; 
            done <= 0;
            count    <= 0;
        end 
        else if (!done) begin
          if (array[11])
            array[11:7] = array[11:7] ^ generatorPolynomial;

            array <= array << 1;
            count <= count + 1;
        end
      if (count ==8) begin     // ✔ Your architecture result
            checkSum <= array[11:8];   // ✔ CRC remainder = 0010
            done <= 1;
        end
    end

endmodule


