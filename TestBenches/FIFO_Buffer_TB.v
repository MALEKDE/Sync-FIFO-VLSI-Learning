module FIFO_Buffer_TB;

    // Inputs
    reg clk;
    reg rst;
    reg dv;
    reg rdv;
    reg [7:0] wr_data;

    // Outputs
    wire [7:0] rd_data;
    wire full_flag;
    wire empty_flag;
    wire wr_error;
    wire rd_error;

    // Instantiate the FIFO Buffer
    FIFO_Buffer uut (
        .clk(clk),
        .rst(rst),
        .dv(dv),
        .rdv(rdv),
        .wr_data(wr_data),
        .rd_data(rd_data),
        .full_flag(full_flag),
        .empty_flag(empty_flag)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, FIFO_Buffer_TB);
        
        // Initialize Inputs
        clk = 0;
        rst = 1;
        dv = 0;
        rdv = 0;
        wr_data = 0;
        
        // Reset the FIFO Buffer
        #10 rst = 0;
        #10 rst = 1;

        // Write data to the FIFO Buffer
        #10 dv = 1; wr_data = 8'hAA; // Write 0xAA
        #10 dv = 1; wr_data = 8'hBB; // Write 0xBB
        #10 dv = 1; wr_data = 8'hCC; // Write 0xCC
        #10 dv = 1; wr_data = 8'hDD; // Write 0xDD
        #10 dv = 1; wr_data = 8'hEE; // Write 0xEE
        #10 dv = 1; wr_data = 8'hFF; // Write 0xFF
        #10 dv = 1; wr_data = 8'h11; // Write 0x11
        #10 dv = 1; wr_data = 8'h22; // Write 0x22 (full)
        #10 dv = 1; wr_data = 8'h33; // Attempt to write when full (should set wr_error)
        #10 dv = 0; // Stop writing

        // Read data from the FIFO Buffer
        #10 rdv = 1; // Read 0xAA
        #10 rdv = 1; // Read 0xBB
        #10 rdv = 1; // Read 0xCC
        #10 rdv = 1; // Read 0xDD
        #10 rdv = 1; // Read 0xEE
        #10 rdv = 1; // Read 0xFF
        #10 rdv = 1; // Read 0x11
        #10 rdv = 1; // Read 0x22 (empty)
        #10 rdv = 1; // Attempt to read when empty (should set rd_error)
        #10 rdv = 0; // Stop reading
        
        // Finish simulation
        #10 $finish;

    end

    endmodule











