module Write_Controller (
    input clk,
    input rst,
    input dv,
    input full_flag,
    output wire wr_flag,
    output wire wr_en,
    output wire [2:0] wr_addr,
    output reg error
    );

    reg [2:0] wr_ptr; // Write pointer to keep track of the next write address
    assign wr_flag = dv && !full_flag; // Set write flag when data is valid and buffer is not full
    assign wr_addr = wr_ptr; // Assign write address to the current write pointer
    assign wr_en = dv && !full_flag;; // Set write enable when data is valid and buffer is not full

    always @(posedge clk or negedge rst) begin
        error <= 0; // Initialize error flag to 0
        if (!rst) begin
            wr_ptr <= 0;
        end else begin
            if (dv && !full_flag) begin
                if(wr_ptr == 3'b111) begin
                    wr_ptr <= 0; // Wrap around if write pointer reaches the maximum address
                end else begin
                    wr_ptr <= wr_ptr + 1; // Increment write pointer
                end
            end else if (dv && full_flag) begin
                error <= 1; // Set error flag if trying to write when buffer is full
            end else begin
                error <= 0; // Clear error flag
            end
        end
    end

    
endmodule