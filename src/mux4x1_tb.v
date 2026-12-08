module mux4x1_sim();
    reg I0, I1, I2, I3;
    reg S1, S0;
    wire Y;

    mux4x1 DUT ( .I0(I0), .I1(I1), .I2(I2), .I3(I3), .S1(S1), .S0(S0), .Y(Y) );

    initial begin
        // Truth table header
        $display("------------------------------------------");
        $display(" Time | S1 S0 | I0 I1 I2 I3 | Y");
        $display("------------------------------------------");
        // Print a row whenever any signal changes
        $monitor("%5t |  %b  %b |  %b  %b  %b  %b | %b",
                 $time, S1, S0, I0, I1, I2, I3, Y);
    end

    initial begin
        // Initialize all inputs to 0
        I0 = 0; I1 = 0; I2 = 0; I3 = 0;
        S1 = 0; S0 = 0;

        // ---- Test Case 1 ----  Select I0
        S1 = 0; S0 = 0;
        I0 = 1;
        #100;
        I0 = 0;

        // ---- Test Case 2 ----  Select I1
        S1 = 0; S0 = 1;
        I1 = 1;
        #100;
        I1 = 0;

        // ---- Test Case 3 ----  Select I2
        S1 = 1; S0 = 0;
        I2 = 1;
        #100;
        I2 = 0;

        // ---- Test Case 4 ----  Select I3
        S1 = 1; S0 = 1;
        I3 = 1;
        #100;
        I3 = 0;

        #10;
        $display("------------------------------------------");
        $finish;
    end
endmodule
