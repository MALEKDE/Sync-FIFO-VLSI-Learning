module Index_Counter (
    input clk,
    input rst,
    input wr_flag,
    input rd_flag,
    output wire full_flag,
    output wire empty_flag
);

reg [3:0] index; // 4-bit index to count from 0 to 8 number of full registers
// here we dont check if we can increment or decrement the index because we are assuming that the write and read operations are controlled by the Write_Controller and Read_Controller modules,
// which will ensure that we do not exceed the bounds of the register file.

    assign full_flag = (index == 8);
    assign empty_flag = (index == 0);

always @(posedge clk or negedge rst) begin 
    if(!rst) begin
        index <= 0;
    end else begin
       if (wr_flag && rd_flag) begin
            index <= index; // If both write and read flags are high, do not change the index
        end else if (wr_flag) begin
            // If only write flag is high, increment the index
                index <= index + 1;            
        end else if (rd_flag) begin
            // If only read flag is high, decrement the index
                index <= index - 1;
               
        end else begin
            // If neither write nor read flags are high, do not change the index
            index <= index;
        end
    end
end

endmodule