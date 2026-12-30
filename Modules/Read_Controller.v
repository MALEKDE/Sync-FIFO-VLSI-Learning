module Read_Controller (
    input clk,
    input rst,
    input rdv,
    input empty_flag,
    output wire rd_flag,
    output wire rd_en,
    output wire [2:0] rd_addr,
    output reg error

);

reg [2:0] rd_ptr; // Read pointer to keep track of the next read address
    assign rd_flag = rdv && !empty_flag; // Set read flag when data is valid and buffer is not empty
    assign rd_en = rdv && !empty_flag; // Set read enable when data is valid and buffer is not empty
    assign rd_addr = rd_ptr; // Assign read address to the current read pointer

    always @(posedge clk or negedge rst) begin
        error <= 0; // Initialize error flag to 0
        if (!rst) begin
            rd_ptr <= 0;
        end else begin
            if (rdv && !empty_flag) begin
                if(rd_ptr == 3'b111) begin
                    rd_ptr <= 0; // Wrap around if read pointer reaches the maximum address
                end else begin
                    rd_ptr <= rd_ptr + 1; // Increment read pointer
                end
            end else if (rdv && empty_flag) begin
                error <= 1; // Set error flag if trying to read when buffer is empty
            end else begin
                error <= 0; // Clear error flag
            end
        end
    end
    
endmodule