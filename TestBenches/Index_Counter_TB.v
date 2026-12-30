module Index_Counter_TB;

    // Inputs
    reg clk;
    reg rst;
    reg wr_flag;
    reg rd_flag;

    // Outputs
    wire full_flag;
    wire empty_flag;

    // Instantiate the Index Counter
    Index_Counter uut (
        .clk(clk),
        .rst(rst),
        .wr_flag(wr_flag),
        .rd_flag(rd_flag),
        .full_flag(full_flag),
        .empty_flag(empty_flag)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, Index_Counter_TB);
        
        // Initialize Inputs
        clk = 0;
        rst = 1;
        wr_flag = 0;
        rd_flag = 0;
        
        // Reset the Index Counter
        #10 rst = 0;
        #10 rst = 1;

        //here we didnt check the case that write when its full or read when its empty because i didnt implement the write and read controllers yet,
        //so we are assuming that the write and read operations are controlled by the Write_Controller and Read_Controller modules,

        // Test write operations
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 1
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 2
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 3
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 4
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 5
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 6
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 7
        #10 wr_flag = 1; rd_flag = 0; // Increment index to 8 (full)
        #10 wr_flag = 1; rd_flag = 1; // Both flags high, index remains 8
        #10 wr_flag = 0; rd_flag = 0; // No operation 
        
        // Test read operations
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 7
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 6
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 5
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 4
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 3
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 2
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 1
        #10 wr_flag = 0; rd_flag = 1; // Decrement index to 0 (empty)
        #10 wr_flag = 1; rd_flag = 1; // Both flags high, index remains 0
        #10 wr_flag = 0; rd_flag = 0; // No operation   

        // Finish simulation
        #10 $finish;
    end

endmodule  
