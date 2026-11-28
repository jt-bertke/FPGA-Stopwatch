module time_counter_1dig_tb;

    // Inputs
    reg en;
    reg clk;
    reg rst;
    reg clr;
    reg dir;
    reg [3:0] max_val;

    // Outputs
    wire [3:0] ct;
    wire bken;
    wire upen;

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, time_counter_1dig_tb);
    end

    // Instantiate the Unit Under Test (UUT)
    time_counter_1dig uut (
        .en(en),
        .clk(clk),
        .rst(rst),
        .clr(clr),
        .dir(dir),
        .max_val(max_val),
        .ct(ct),
        .lap_ct(lap_ct),
        .bken(bken),
        .upen(upen)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100MHz clock (10ns period)
    end

    // Test stimulus
    initial begin
        // Initialize Inputs
        en = 0;
        rst = 0;
        clr = 0;
        dir = 0;
        max_val = 4'd9; // Default max value for BCD counter

        // Reset the counter
        #10;
        rst = 1;
        #10;
        rst = 0;

        // Test case 1: Count up with enable
        en = 1;
        dir = 1; // Count up
        #100; // Count for 10 cycles

        // Test case 2: Disable counter
        en = 0;
        #50; // Hold for 5 cycles

        // Test case 3: Count down
        en = 1;
        dir = 0; // Count down
        #100; // Count for 10 cycles

        // Test case 4: Clear while enabled
        clr = 1;
        #10;
        clr = 0;

        // Test case 5: Change max_val and count up
        max_val = 4'd5; // Set new max value
        #10;
        en = 1;
        dir = 1;
        #100;

        // Test case 6: Reset during operation
        #30;
        rst = 1;
        #10;
        rst = 0;

        // End simulation
        #50;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t rst=%b clr=%b en=%b dir=%b max_val=%d ct=%d bken=%b upen=%b",
                 $time, rst, clr, en, dir, max_val, ct, bken, upen);
    end

endmodule