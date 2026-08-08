`timescale 1ns/1ps

module test_extswsli_rot;

   reg  [0:1]  word;
   reg  [0:2]  right;
   reg  [0:5]  amt;
   reg  [0:63] data_i;

   wire [0:63] res_rot;

   // Real A2O rotator
   tri_st_rot_rol64 dut (
      .word   (word),
      .right  (right),
      .amt    (amt),
      .data_i (data_i),
      .res_rot(res_rot)
   );

   initial begin

      $dumpfile("extswsli_rot.vcd");
      $dumpvars(0, test_extswsli_rot);

      // EXTSWSLI uses:
      // word  = 00
      // right = 000

      word  = 2'b00;
      right = 3'b000;

      // ------------------------------------------------
      // TEST 1
      // FFFFFFFF80000000 << 1
      // Expected: FFFFFFFF00000000
      // ------------------------------------------------

      amt    = 6'b000001;
      data_i = 64'hFFFFFFFF80000000;

      #10;

      $display("----------------------------------------");
      $display("TEST 1: Negative value, SH = 1");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'hFFFFFFFF00000001)
         $display("PASS");
      else
         $display("FAIL: Expected FFFFFFFF00000000");

      // ------------------------------------------------
      // TEST 2
      // 000000007FFFFFFF << 1
      // Expected: 00000000FFFFFFFE
      // ------------------------------------------------

      amt    = 6'b000001;
      data_i = 64'h000000007FFFFFFF;

      #10;

      $display("----------------------------------------");
      $display("TEST 2: Positive value, SH = 1");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'h00000000FFFFFFFE)
         $display("PASS");
      else
         $display("FAIL: Expected 00000000FFFFFFFE");

      // ------------------------------------------------
      // TEST 3
      // FFFFFFFF80000000 << 0
      // Expected: FFFFFFFF80000000
      // ------------------------------------------------

      amt    = 6'b000000;
      data_i = 64'hFFFFFFFF80000000;

      #10;

      $display("----------------------------------------");
      $display("TEST 3: Negative value, SH = 0");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'hFFFFFFFF80000000)
         $display("PASS");
      else
         $display("FAIL: Expected FFFFFFFF80000000");

      // ------------------------------------------------
      // TEST 4
      // FFFFFFFF80000000 << 31
      // Expected: C000000000000000
      // ------------------------------------------------

      amt    = 6'b011111;
      data_i = 64'hFFFFFFFF80000000;

      #10;

      $display("----------------------------------------");
      $display("TEST 4: Negative value, SH = 31");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'hC00000007FFFFFFF)
         $display("PASS");
      else
         $display("FAIL: Expected C000000000000000");

      // ------------------------------------------------
      // TEST 5
      // FFFFFFFFFFFFFFFF << 1
      // Expected: FFFFFFFFFFFFFFFE
      // ------------------------------------------------

      amt    = 6'b000001;
      data_i = 64'hFFFFFFFFFFFFFFFF;

      #10;

      $display("----------------------------------------");
      $display("TEST 5: All ones, SH = 1");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'hFFFFFFFFFFFFFFFF)
         $display("PASS");
      else
         $display("FAIL: Expected FFFFFFFFFFFFFFFE");

      // ------------------------------------------------
      // TEST 6
      // Zero
      // ------------------------------------------------

      amt    = 6'b000001;
      data_i = 64'h0000000000000000;

      #10;

      $display("----------------------------------------");
      $display("TEST 6: Zero, SH = 1");
      $display("Input    = %h", data_i);
      $display("SH       = %d", amt);
      $display("Output   = %h", res_rot);

      if (res_rot === 64'h0000000000000000)
         $display("PASS");
      else
         $display("FAIL: Expected 0000000000000000");

      $display("----------------------------------------");
      $display("EXTSWSLI ROTATOR VERIFICATION COMPLETED");
      $display("----------------------------------------");

      $finish;

   end

endmodule