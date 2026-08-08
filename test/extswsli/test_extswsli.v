`timescale 1ns/1ps

module test_extswsli;

reg         ex2_extswsli_q;
reg  [0:63] ex2_rot_rs0;

wire [0:63] ex2_rot_rs0_ext;

// Logic copied from tri_st_rot.v
assign ex2_rot_rs0_ext =
        ex2_extswsli_q ?
        {{32{ex2_rot_rs0[32]}}, ex2_rot_rs0[32:63]} :
        ex2_rot_rs0;

initial begin

    $dumpfile("extswsli.vcd");
    $dumpvars(0, test_extswsli);

    // Test Case 1
    ex2_extswsli_q = 1;
    ex2_rot_rs0 = 64'h0000000080000000;
    #10;

    $display("--------------------------------");
    $display("Test Case 1");
    $display("Input  = %h", ex2_rot_rs0);
    $display("Output = %h", ex2_rot_rs0_ext);
    $display("--------------------------------");

    // Test Case 2
    ex2_rot_rs0 = 64'h000000007FFFFFFF;
    #10;

    $display("Test Case 2");
    $display("Input  = %h", ex2_rot_rs0);
    $display("Output = %h", ex2_rot_rs0_ext);

    // Test Case 3
    ex2_rot_rs0 = 64'h00000000FFFFFFFF;
    #10;

    $display("Test Case 3");
    $display("Input  = %h", ex2_rot_rs0);
    $display("Output = %h", ex2_rot_rs0_ext);

    // Disable EXTSWSLI
    ex2_extswsli_q = 0;
    ex2_rot_rs0 = 64'h1234567887654321;
    #10;

    $display("Test Case 4");
    $display("Input  = %h", ex2_rot_rs0);
    $display("Output = %h", ex2_rot_rs0_ext);

    $finish;

end

endmodule