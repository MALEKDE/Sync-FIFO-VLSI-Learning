module FIFO_Buffer (
    input clk,
    input rst,
    input dv,
    input rdv,
    input [7:0] wr_data,
    output wire [7:0] rd_data,
    output wire full_flag,
    output wire empty_flag
    
);

    // Internal signals
    wire wr_flag;
    wire rd_flag;
    wire [2:0] wr_addr;
    wire [2:0] rd_addr;

    // Instantiate the Register File
    Register_File reg_file (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_flag),
        .rd_en(rd_flag),
        .wr_addr(wr_addr),
        .rd_addr(rd_addr),
        .wr_data(wr_data),
        .rd_data(rd_data)
    );

    // Instantiate the Write Controller
    Write_Controller write_ctrl (
        .clk(clk),
        .rst(rst),
        .dv(dv),
        .full_flag(full_flag),
        .wr_flag(wr_flag),
        .wr_en(),
        .wr_addr(wr_addr)
    );

    // Instantiate the Read Controller
    Read_Controller read_ctrl (
        .clk(clk),
        .rst(rst),
        .rdv(rdv),
        .empty_flag(empty_flag),
        .rd_flag(rd_flag),
        .rd_en(),
        .rd_addr(rd_addr)
    );

    // Instantiate the Index Counter
    Index_Counter index_counter (
        .clk(clk),
        .rst(rst),
        .wr_flag(wr_flag),
        .rd_flag(rd_flag),
        .full_flag(full_flag),
        .empty_flag(empty_flag)
    );

    

endmodule