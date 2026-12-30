module Register_File (
    input clk,
    input rst,//active low reset
    input wr_en, //active high write enable
    input [7:0] wr_data, //data to be written to the register file
    input [2:0] wr_addr, //address of the register to be written
    input rd_en, //active high read enable
    input [2:0] rd_addr, //address of the register to be read
    output reg [7:0] rd_data //data read from the register file
);

reg [7:0] mem [0:7]; // 8 registers of 8 bits  each

/*
Write operation: On the rising edge of the clock, if write enable is high, write the data to the specified address in the register file. If reset is low, clear all registers.

Read operation: On the rising edge of the clock, if read enable is high, read the data from the specified address in the register file and output it. If reset is low, clear the output data.

 ( **NOTE**  the output data is cleared on reset using the first always block, so no need to clear it again in the second always block)
*/
integer i; // Loop variable for clearing the registers on reset
always @(posedge clk or negedge rst) begin 
    if (!rst) begin 
        rd_data <= 8'b0;
        for (i = 0; i < 8; i = i + 1) begin
            mem[i] <= 8'b0;
        end
    end else begin 
        if (wr_en) begin
            mem[wr_addr] <= wr_data;
        end
    end
end

always @(posedge clk) begin
    if (rd_en) begin
        rd_data <= mem[rd_addr];
    end
end

endmodule