module Register_File_TB;

    // Inputs
    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [2:0] wr_addr;
    reg [2:0] rd_addr;
    reg [7:0] wr_data;

    // Outputs
    wire [7:0] rd_data;

   

    // Instantiate the Register File
    Register_File uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .wr_addr(wr_addr),
        .rd_addr(rd_addr),
        .wr_data(wr_data),
        .rd_data(rd_data)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, Register_File_TB);
        
        // Initialize Inputs
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        wr_addr = 0;
        rd_addr = 0;
        wr_data = 0;
        
        // Reset the Register File
        #10 rst = 0;
        #10 rst = 1;
        // Write data to the Register File
        #10 wr_en = 1; wr_addr = 3'b000; wr_data = 8'hAA; // Write 0xAA to address 1

        #10 wr_en = 1; wr_addr = 3'b001; wr_data = 8'hBB; // Write 0xBB to address 2
        #10 wr_en = 1; wr_addr = 3'b010; wr_data = 8'hCC; // Write 0xCC to address 3
        #10 wr_en = 0;

        // Read data from the Register File
        #10 rd_en = 1; rd_addr = 3'b010; // Read from address 1
        #10 rd_addr = 3'b001; // Read from address 2
        #10 rd_addr = 3'b000; // Read from address 3
        #10 rd_en = 0;

        // Finish simulation
        #20 $finish;
    end



endmodule