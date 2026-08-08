`timescale 1ns/1ps

module test_extswsli_dec;

   reg [0:31] i;

   wire       ex1_zm_ins;
   wire [0:5] ex1_mb_ins;
   wire [0:5] ex1_me_ins_b;
   wire [0:5] ex1_sh_amt;
   wire       ex1_sh_right;
   wire       ex1_sh_word;

   wire       ex1_use_rb_amt_hi;
   wire       ex1_use_rb_amt_lo;
   wire       ex1_use_me_rb_hi;
   wire       ex1_use_me_rb_lo;
   wire       ex1_use_mb_rb_hi;
   wire       ex1_use_mb_rb_lo;
   wire       ex1_use_me_ins_hi;
   wire       ex1_use_me_ins_lo;
   wire       ex1_use_mb_ins_hi;
   wire       ex1_use_mb_ins_lo;
   wire       ex1_ins_prtyw;
   wire       ex1_ins_prtyd;

   wire       ex1_chk_shov_wd;
   wire       ex1_chk_shov_dw;
   wire       ex1_mb_gt_me;

   wire       ex1_cmp_byt;

   wire       ex1_sgnxtd_byte;
   wire       ex1_sgnxtd_half;
   wire       ex1_sgnxtd_wd;
   wire       ex1_sra_dw;
   wire       ex1_sra_wd;

   wire [0:3] ex1_log_fcn;

   wire       ex1_sel_rot_log;
   wire       ex1_extswsli;


   // =========================================================
   // Instantiate the REAL A2O decoder
   // =========================================================

   tri_st_rot_dec dut (
      .i(i),

      .ex1_zm_ins(ex1_zm_ins),
      .ex1_mb_ins(ex1_mb_ins),
      .ex1_me_ins_b(ex1_me_ins_b),
      .ex1_sh_amt(ex1_sh_amt),
      .ex1_sh_right(ex1_sh_right),
      .ex1_sh_word(ex1_sh_word),

      .ex1_use_rb_amt_hi(ex1_use_rb_amt_hi),
      .ex1_use_rb_amt_lo(ex1_use_rb_amt_lo),

      .ex1_use_me_rb_hi(ex1_use_me_rb_hi),
      .ex1_use_me_rb_lo(ex1_use_me_rb_lo),

      .ex1_use_mb_rb_hi(ex1_use_mb_rb_hi),
      .ex1_use_mb_rb_lo(ex1_use_mb_rb_lo),

      .ex1_use_me_ins_hi(ex1_use_me_ins_hi),
      .ex1_use_me_ins_lo(ex1_use_me_ins_lo),

      .ex1_use_mb_ins_hi(ex1_use_mb_ins_hi),
      .ex1_use_mb_ins_lo(ex1_use_mb_ins_lo),

      .ex1_ins_prtyw(ex1_ins_prtyw),
      .ex1_ins_prtyd(ex1_ins_prtyd),

      .ex1_chk_shov_wd(ex1_chk_shov_wd),
      .ex1_chk_shov_dw(ex1_chk_shov_dw),

      .ex1_mb_gt_me(ex1_mb_gt_me),

      .ex1_cmp_byt(ex1_cmp_byt),

      .ex1_sgnxtd_byte(ex1_sgnxtd_byte),
      .ex1_sgnxtd_half(ex1_sgnxtd_half),
      .ex1_sgnxtd_wd(ex1_sgnxtd_wd),

      .ex1_sra_dw(ex1_sra_dw),
      .ex1_sra_wd(ex1_sra_wd),

      .ex1_log_fcn(ex1_log_fcn),
      .ex1_sel_rot_log(ex1_sel_rot_log),

      .ex1_extswsli(ex1_extswsli)
   );


   // =========================================================
   // TESTS
   // =========================================================

   initial begin

      $dumpfile("extswsli_dec.vcd");
      $dumpvars(0, test_extswsli_dec);


      // ======================================================
      // TEST 1: Valid EXTSWSLI
      //
      // opcode     = 011111
      // SH         = 000000
      // fixed bits = 110111101
      // ======================================================

      i = 32'b011111_00000_00000_00000_110111101_00;

      #10;

      $display("----------------------------------------");
      $display("TEST 1: VALID EXTSWSLI");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);
      $display("ex1_sh_amt    = %b", ex1_sh_amt);

      if ((ex1_extswsli === 1'b1) &&
          (ex1_sh_amt === 6'b000000))
         $display("PASS: EXTSWSLI detected with SH=0");
      else
         $display("FAIL: EXTSWSLI detection");


      // ======================================================
      // TEST 2: Invalid EXTSWSLI
      //
      // One fixed pattern bit changed.
      // ======================================================

      i = 32'b011111_00000_00000_00000_110111100_00;

      #10;

      $display("----------------------------------------");
      $display("TEST 2: INVALID EXTSWSLI");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);

      if (ex1_extswsli === 1'b0)
         $display("PASS: Invalid instruction rejected");
      else
         $display("FAIL: Invalid instruction detected");


      // ======================================================
      // TEST 3: Completely different instruction
      // ======================================================

      i = 32'b00000000000000000000000000000000;

      #10;

      $display("----------------------------------------");
      $display("TEST 3: OTHER INSTRUCTION");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);

      if (ex1_extswsli === 1'b0)
         $display("PASS: Other instruction rejected");
      else
         $display("FAIL: False EXTSWSLI detection");


      // ======================================================
      // TEST 4: EXTSWSLI with SH = 0
      // ======================================================

      i = 32'b011111_00000_00000_00000_110111101_00;

      #10;

      $display("----------------------------------------");
      $display("TEST 4: EXTSWSLI SH = 0");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);
      $display("ex1_sh_amt    = %b", ex1_sh_amt);

      if ((ex1_extswsli === 1'b1) &&
          (ex1_sh_amt === 6'b000000))
         $display("PASS: SH = 0");
      else
         $display("FAIL: SH = 0");


      // ======================================================
      // TEST 5: EXTSWSLI with SH = 1
      //
      // opcode     = 011111
      // RS         = 00000
      // RA         = 00000
      // SH         = 00001
      // XO         = 110111101
      // sh         = 0
      // Rc         = 0
      // ======================================================

      i = 32'b011111_00000_00000_00001_110111101_00;

      #10;

      $display("----------------------------------------");
      $display("TEST 5: EXTSWSLI SH = 1");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);
      $display("ex1_sh_amt    = %b", ex1_sh_amt);

      if ((ex1_extswsli === 1'b1) &&
          (ex1_sh_amt === 6'b000001))
         $display("PASS: SH = 1");
      else
         $display("FAIL: SH = 1");


      // ======================================================
      // TEST 6: EXTSWSLI with SH = 31
      //
      // i[16:20] = 11111
      // i[30]    = 0
      //
      // Therefore SH = 011111
      // ======================================================

      i = 32'b011111_00000_00000_11111_110111101_00;

      #10;

      $display("----------------------------------------");
      $display("TEST 6: EXTSWSLI SH = 31");
      $display("Instruction   = %b", i);
      $display("ex1_extswsli  = %b", ex1_extswsli);
      $display("ex1_sh_amt    = %b", ex1_sh_amt);

      if ((ex1_extswsli === 1'b1) &&
          (ex1_sh_amt === 6'b011111))
         $display("PASS: SH = 31");
      else
         $display("FAIL: SH = 31");


      // ======================================================
      // VERIFICATION COMPLETE
      // ======================================================

      $display("----------------------------------------");
      $display("DECODER VERIFICATION COMPLETED");
      $display("----------------------------------------");

      $finish;

   end

endmodule