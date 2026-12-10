module enable_nbit_8
  (input  [7:0] i_d,
   input  i_enable,
   output [7:0] o_d);
  wire n4707_o;
  wire n4708_o;
  wire n4709_o;
  wire n4710_o;
  wire n4711_o;
  wire n4712_o;
  wire n4713_o;
  wire n4714_o;
  wire n4715_o;
  wire n4716_o;
  wire n4717_o;
  wire n4718_o;
  wire n4719_o;
  wire n4720_o;
  wire n4721_o;
  wire n4722_o;
  wire [7:0] n4723_o;
  assign o_d = n4723_o; //(module output)
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4707_o = i_d[7]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4708_o = n4707_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4709_o = i_d[6]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4710_o = n4709_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4711_o = i_d[5]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4712_o = n4711_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4713_o = i_d[4]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4714_o = n4713_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4715_o = i_d[3]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4716_o = n4715_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4717_o = i_d[2]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4718_o = n4717_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4719_o = i_d[1]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4720_o = n4719_o & i_enable;
  /* ./components/enable_nBit.vhdl:14:18  */
  assign n4721_o = i_d[0]; // extract
  /* ./components/enable_nBit.vhdl:14:22  */
  assign n4722_o = n4721_o & i_enable;
  /* ./components/comparator_nbit.vhdl:35:3  */
  assign n4723_o = {n4708_o, n4710_o, n4712_o, n4714_o, n4716_o, n4718_o, n4720_o, n4722_o};
endmodule

module comparator_nbit_7
  (input  [6:0] i_a,
   input  [6:0] i_b,
   output o_gt,
   output o_lt,
   output o_gteq);
  reg [7:0] gt;
  reg [7:0] lt;
  wire n4630_o;
  wire n4631_o;
  wire n4632_o;
  wire n4633_o;
  wire n4634_o;
  wire n4635_o;
  wire n4636_o;
  wire n4637_o;
  wire c_i_n1_comp_i_n4638;
  wire c_i_n1_comp_i_n4639;
  wire c_i_n1_comp_i_o_gt;
  wire c_i_n1_comp_i_o_lt;
  wire n4644_o;
  wire n4645_o;
  wire n4646_o;
  wire n4647_o;
  wire c_i_n2_comp_i_n4648;
  wire c_i_n2_comp_i_n4649;
  wire c_i_n2_comp_i_o_gt;
  wire c_i_n2_comp_i_o_lt;
  wire n4654_o;
  wire n4655_o;
  wire n4656_o;
  wire n4657_o;
  wire c_i_n3_comp_i_n4658;
  wire c_i_n3_comp_i_n4659;
  wire c_i_n3_comp_i_o_gt;
  wire c_i_n3_comp_i_o_lt;
  wire n4664_o;
  wire n4665_o;
  wire n4666_o;
  wire n4667_o;
  wire c_i_n4_comp_i_n4668;
  wire c_i_n4_comp_i_n4669;
  wire c_i_n4_comp_i_o_gt;
  wire c_i_n4_comp_i_o_lt;
  wire n4674_o;
  wire n4675_o;
  wire n4676_o;
  wire n4677_o;
  wire c_i_n5_comp_i_n4678;
  wire c_i_n5_comp_i_n4679;
  wire c_i_n5_comp_i_o_gt;
  wire c_i_n5_comp_i_o_lt;
  wire n4684_o;
  wire n4685_o;
  wire n4686_o;
  wire n4687_o;
  wire c_i_n6_comp_i_n4688;
  wire c_i_n6_comp_i_n4689;
  wire c_i_n6_comp_i_o_gt;
  wire c_i_n6_comp_i_o_lt;
  wire n4694_o;
  wire n4695_o;
  wire n4696_o;
  wire n4697_o;
  wire c_i_n7_comp_i_n4698;
  wire c_i_n7_comp_i_n4699;
  wire c_i_n7_comp_i_o_gt;
  wire c_i_n7_comp_i_o_lt;
  wire [7:0] n4704_o;
  wire [7:0] n4705_o;
  assign o_gt = n4630_o; //(module output)
  assign o_lt = n4631_o; //(module output)
  assign o_gteq = n4633_o; //(module output)
  /* ./components/comparator_nbit.vhdl:23:12  */
  always @*
    gt = n4704_o; // (isignal)
  initial
    gt = 8'b00000000;
  /* ./components/comparator_nbit.vhdl:23:16  */
  always @*
    lt = n4705_o; // (isignal)
  initial
    lt = 8'b00000000;
  /* ./components/comparator_nbit.vhdl:29:15  */
  assign n4630_o = gt[0]; // extract
  /* ./components/comparator_nbit.vhdl:30:15  */
  assign n4631_o = lt[0]; // extract
  /* ./components/comparator_nbit.vhdl:31:19  */
  assign n4632_o = lt[0]; // extract
  /* ./components/comparator_nbit.vhdl:31:13  */
  assign n4633_o = ~n4632_o;
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4634_o = gt[7]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4635_o = lt[7]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4636_o = i_a[6]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4637_o = i_b[6]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n1_comp_i_n4638 = c_i_n1_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n1_comp_i_n4639 = c_i_n1_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n1_comp_i (
    .i_gtprevious(n4634_o),
    .i_ltprevious(n4635_o),
    .i_ai(n4636_o),
    .i_bi(n4637_o),
    .o_gt(c_i_n1_comp_i_o_gt),
    .o_lt(c_i_n1_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4644_o = gt[6]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4645_o = lt[6]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4646_o = i_a[5]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4647_o = i_b[5]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n2_comp_i_n4648 = c_i_n2_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n2_comp_i_n4649 = c_i_n2_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n2_comp_i (
    .i_gtprevious(n4644_o),
    .i_ltprevious(n4645_o),
    .i_ai(n4646_o),
    .i_bi(n4647_o),
    .o_gt(c_i_n2_comp_i_o_gt),
    .o_lt(c_i_n2_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4654_o = gt[5]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4655_o = lt[5]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4656_o = i_a[4]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4657_o = i_b[4]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n3_comp_i_n4658 = c_i_n3_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n3_comp_i_n4659 = c_i_n3_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n3_comp_i (
    .i_gtprevious(n4654_o),
    .i_ltprevious(n4655_o),
    .i_ai(n4656_o),
    .i_bi(n4657_o),
    .o_gt(c_i_n3_comp_i_o_gt),
    .o_lt(c_i_n3_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4664_o = gt[4]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4665_o = lt[4]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4666_o = i_a[3]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4667_o = i_b[3]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n4_comp_i_n4668 = c_i_n4_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n4_comp_i_n4669 = c_i_n4_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n4_comp_i (
    .i_gtprevious(n4664_o),
    .i_ltprevious(n4665_o),
    .i_ai(n4666_o),
    .i_bi(n4667_o),
    .o_gt(c_i_n4_comp_i_o_gt),
    .o_lt(c_i_n4_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4674_o = gt[3]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4675_o = lt[3]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4676_o = i_a[2]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4677_o = i_b[2]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n5_comp_i_n4678 = c_i_n5_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n5_comp_i_n4679 = c_i_n5_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n5_comp_i (
    .i_gtprevious(n4674_o),
    .i_ltprevious(n4675_o),
    .i_ai(n4676_o),
    .i_bi(n4677_o),
    .o_gt(c_i_n5_comp_i_o_gt),
    .o_lt(c_i_n5_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4684_o = gt[2]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4685_o = lt[2]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4686_o = i_a[1]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4687_o = i_b[1]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n6_comp_i_n4688 = c_i_n6_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n6_comp_i_n4689 = c_i_n6_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n6_comp_i (
    .i_gtprevious(n4684_o),
    .i_ltprevious(n4685_o),
    .i_ai(n4686_o),
    .i_bi(n4687_o),
    .o_gt(c_i_n6_comp_i_o_gt),
    .o_lt(c_i_n6_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n4694_o = gt[1]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n4695_o = lt[1]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n4696_o = i_a[0]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n4697_o = i_b[0]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n7_comp_i_n4698 = c_i_n7_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n7_comp_i_n4699 = c_i_n7_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n7_comp_i (
    .i_gtprevious(n4694_o),
    .i_ltprevious(n4695_o),
    .i_ai(n4696_o),
    .i_bi(n4697_o),
    .o_gt(c_i_n7_comp_i_o_gt),
    .o_lt(c_i_n7_comp_i_o_lt));
  assign n4704_o = {1'b0, c_i_n1_comp_i_n4638, c_i_n2_comp_i_n4648, c_i_n3_comp_i_n4658, c_i_n4_comp_i_n4668, c_i_n5_comp_i_n4678, c_i_n6_comp_i_n4688, c_i_n7_comp_i_n4698};
  assign n4705_o = {1'b0, c_i_n1_comp_i_n4639, c_i_n2_comp_i_n4649, c_i_n3_comp_i_n4659, c_i_n4_comp_i_n4669, c_i_n5_comp_i_n4679, c_i_n6_comp_i_n4689, c_i_n7_comp_i_n4699};
endmodule

module binarycounter_nbit_7
  (input  i_clock,
   input  i_enable,
   input  i_resetlow,
   output [6:0] o_count);
  reg [6:0] int_count;
  reg [6:0] int_t;
  wire n4510_o;
  wire n4511_o;
  wire n4512_o;
  wire n4513_o;
  wire n4514_o;
  wire n4515_o;
  wire n4516_o;
  wire n4517_o;
  wire n4518_o;
  wire n4519_o;
  wire n4520_o;
  wire n4521_o;
  wire n4522_o;
  wire n4523_o;
  wire n4524_o;
  wire n4525_o;
  wire n4526_o;
  wire n4527_o;
  wire n4528_o;
  wire n4529_o;
  wire n4530_o;
  wire n4531_o;
  wire n4532_o;
  wire n4533_o;
  wire n4534_o;
  wire n4535_o;
  wire n4536_o;
  wire n4537_o;
  wire n4538_o;
  wire n4539_o;
  wire n4540_o;
  wire n4541_o;
  wire n4542_o;
  wire n4543_o;
  wire n4544_o;
  wire n4545_o;
  wire n4546_o;
  wire n4547_o;
  wire n4548_o;
  wire n4549_o;
  wire n4550_o;
  wire n4551_o;
  wire n4552_o;
  wire n4553_o;
  wire n4554_o;
  wire n4555_o;
  wire n4556_o;
  wire n4557_o;
  wire n4558_o;
  wire n4559_o;
  wire n4560_o;
  wire n4561_o;
  wire n4562_o;
  wire n4563_o;
  wire n4564_o;
  wire n4565_o;
  wire n4566_o;
  wire bits_n1_bit_n4567;
  wire bits_n1_bit_o_q;
  wire bits_n1_bit_o_qbar;
  wire n4572_o;
  wire n4573_o;
  wire n4574_o;
  wire bits_n2_bit_n4575;
  wire bits_n2_bit_o_q;
  wire bits_n2_bit_o_qbar;
  wire n4580_o;
  wire n4581_o;
  wire n4582_o;
  wire bits_n3_bit_n4583;
  wire bits_n3_bit_o_q;
  wire bits_n3_bit_o_qbar;
  wire n4588_o;
  wire n4589_o;
  wire n4590_o;
  wire bits_n4_bit_n4591;
  wire bits_n4_bit_o_q;
  wire bits_n4_bit_o_qbar;
  wire n4596_o;
  wire n4597_o;
  wire n4598_o;
  wire bits_n5_bit_n4599;
  wire bits_n5_bit_o_q;
  wire bits_n5_bit_o_qbar;
  wire n4604_o;
  wire n4605_o;
  wire n4606_o;
  wire bits_n6_bit_n4607;
  wire bits_n6_bit_o_q;
  wire bits_n6_bit_o_qbar;
  wire n4612_o;
  wire n4613_o;
  wire n4614_o;
  wire bits_n7_bit_n4615;
  wire bits_n7_bit_o_q;
  wire bits_n7_bit_o_qbar;
  wire [6:0] n4620_o;
  wire [6:0] n4621_o;
  wire [6:0] n4622_o;
  assign o_count = n4622_o; //(module output)
  /* ./components/binaryCounter_nbit.vhdl:24:10  */
  always @*
    int_count = n4620_o; // (isignal)
  initial
    int_count = 7'b0000000;
  /* ./components/binaryCounter_nbit.vhdl:25:10  */
  always @*
    int_t = n4621_o; // (isignal)
  initial
    int_t = 7'b0000000;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4510_o = int_count[5]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4511_o = int_t[5]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4512_o = n4510_o & n4511_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4513_o = n4512_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4514_o = n4513_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4515_o = int_count[6]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4516_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4517_o = n4515_o & n4516_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4518_o = n4514_o | n4517_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4519_o = int_count[4]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4520_o = int_t[4]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4521_o = n4519_o & n4520_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4522_o = n4521_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4523_o = n4522_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4524_o = int_count[5]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4525_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4526_o = n4524_o & n4525_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4527_o = n4523_o | n4526_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4528_o = int_count[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4529_o = int_t[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4530_o = n4528_o & n4529_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4531_o = n4530_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4532_o = n4531_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4533_o = int_count[4]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4534_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4535_o = n4533_o & n4534_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4536_o = n4532_o | n4535_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4537_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4538_o = int_t[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4539_o = n4537_o & n4538_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4540_o = n4539_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4541_o = n4540_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4542_o = int_count[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4543_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4544_o = n4542_o & n4543_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4545_o = n4541_o | n4544_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4546_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4547_o = int_t[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4548_o = n4546_o & n4547_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4549_o = n4548_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4550_o = n4549_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4551_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4552_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4553_o = n4551_o & n4552_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4554_o = n4550_o | n4553_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n4555_o = int_count[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n4556_o = int_t[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n4557_o = n4555_o & n4556_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n4558_o = n4557_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n4559_o = n4558_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n4560_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n4561_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n4562_o = n4560_o & n4561_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n4563_o = n4559_o | n4562_o;
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4564_o = int_count[6]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4565_o = n4564_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4566_o = int_t[6]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n1_bit_n4567 = bits_n1_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n1_bit (
    .i_t(n4566_o),
    .i_clock(i_clock),
    .o_q(bits_n1_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4572_o = int_count[5]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4573_o = n4572_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4574_o = int_t[5]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n2_bit_n4575 = bits_n2_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n2_bit (
    .i_t(n4574_o),
    .i_clock(i_clock),
    .o_q(bits_n2_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4580_o = int_count[4]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4581_o = n4580_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4582_o = int_t[4]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n3_bit_n4583 = bits_n3_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n3_bit (
    .i_t(n4582_o),
    .i_clock(i_clock),
    .o_q(bits_n3_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4588_o = int_count[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4589_o = n4588_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4590_o = int_t[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n4_bit_n4591 = bits_n4_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n4_bit (
    .i_t(n4590_o),
    .i_clock(i_clock),
    .o_q(bits_n4_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4596_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4597_o = n4596_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4598_o = int_t[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n5_bit_n4599 = bits_n5_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n5_bit (
    .i_t(n4598_o),
    .i_clock(i_clock),
    .o_q(bits_n5_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4604_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4605_o = n4604_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4606_o = int_t[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n6_bit_n4607 = bits_n6_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n6_bit (
    .i_t(n4606_o),
    .i_clock(i_clock),
    .o_q(bits_n6_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4612_o = int_count[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4613_o = n4612_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4614_o = int_t[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n7_bit_n4615 = bits_n7_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n7_bit (
    .i_t(n4614_o),
    .i_clock(i_clock),
    .o_q(bits_n7_bit_o_q),
    .o_qbar());
  assign n4620_o = {bits_n1_bit_n4567, bits_n2_bit_n4575, bits_n3_bit_n4583, bits_n4_bit_n4591, bits_n5_bit_n4599, bits_n6_bit_n4607, bits_n7_bit_n4615};
  assign n4621_o = {n4518_o, n4527_o, n4536_o, n4545_o, n4554_o, n4563_o, i_enable};
  assign n4622_o = {n4565_o, n4573_o, n4581_o, n4589_o, n4597_o, n4605_o, n4613_o};
endmodule

module onebitadder
  (input  i_carryin,
   input  i_ai,
   input  i_bi,
   output o_sum,
   output o_carryout);
  wire int_carryout1;
  wire int_carryout2;
  wire int_carryout3;
  wire n4501_o;
  wire n4502_o;
  wire n4503_o;
  wire n4504_o;
  wire n4505_o;
  wire n4506_o;
  assign o_sum = n4506_o; //(module output)
  assign o_carryout = n4504_o; //(module output)
  /* ./components/onebitadder.vhdl:39:16  */
  assign int_carryout1 = n4501_o; // (signal)
  /* ./components/onebitadder.vhdl:39:31  */
  assign int_carryout2 = n4502_o; // (signal)
  /* ./components/onebitadder.vhdl:39:46  */
  assign int_carryout3 = n4503_o; // (signal)
  /* ./components/onebitadder.vhdl:44:36  */
  assign n4501_o = i_carryin ^ i_ai;
  /* ./components/onebitadder.vhdl:45:40  */
  assign n4502_o = int_carryout1 & i_bi;
  /* ./components/onebitadder.vhdl:46:36  */
  assign n4503_o = i_carryin & i_ai;
  /* ./components/onebitadder.vhdl:49:37  */
  assign n4504_o = int_carryout2 | int_carryout3;
  /* ./components/onebitadder.vhdl:50:28  */
  assign n4505_o = i_carryin ^ i_ai;
  /* ./components/onebitadder.vhdl:50:37  */
  assign n4506_o = n4505_o ^ i_bi;
endmodule

module decoder8_nbit_8
  (input  [2:0] sel,
   input  [7:0] i_d,
   output [7:0] o_1,
   output [7:0] o_2,
   output [7:0] o_3,
   output [7:0] o_4,
   output [7:0] o_5,
   output [7:0] o_6,
   output [7:0] o_7,
   output [7:0] o_8);
  wire [7:0] int_en;
  wire dec_n4434;
  wire dec_n4435;
  wire dec_n4436;
  wire dec_n4437;
  wire dec_n4438;
  wire dec_n4439;
  wire dec_n4440;
  wire dec_n4441;
  wire dec_o_1;
  wire dec_o_2;
  wire dec_o_3;
  wire dec_o_4;
  wire dec_o_5;
  wire dec_o_6;
  wire dec_o_7;
  wire dec_o_8;
  wire n4458_o;
  wire [7:0] en1_n4459;
  wire [7:0] en1_o_d;
  wire n4462_o;
  wire [7:0] en2_n4463;
  wire [7:0] en2_o_d;
  wire n4466_o;
  wire [7:0] en3_n4467;
  wire [7:0] en3_o_d;
  wire n4470_o;
  wire [7:0] en4_n4471;
  wire [7:0] en4_o_d;
  wire n4474_o;
  wire [7:0] en5_n4475;
  wire [7:0] en5_o_d;
  wire n4478_o;
  wire [7:0] en6_n4479;
  wire [7:0] en6_o_d;
  wire n4482_o;
  wire [7:0] en7_n4483;
  wire [7:0] en7_o_d;
  wire n4486_o;
  wire [7:0] en8_n4487;
  wire [7:0] en8_o_d;
  wire [7:0] n4490_o;
  assign o_1 = en1_n4459; //(module output)
  assign o_2 = en2_n4463; //(module output)
  assign o_3 = en3_n4467; //(module output)
  assign o_4 = en4_n4471; //(module output)
  assign o_5 = en5_n4475; //(module output)
  assign o_6 = en6_n4479; //(module output)
  assign o_7 = en7_n4483; //(module output)
  assign o_8 = en8_n4487; //(module output)
  /* ./components/decoder8_nBit.vhdl:31:10  */
  assign int_en = n4490_o; // (signal)
  /* ./components/decoder8_nBit.vhdl:39:15  */
  assign dec_n4434 = dec_o_1; // (signal)
  /* ./components/decoder8_nBit.vhdl:40:15  */
  assign dec_n4435 = dec_o_2; // (signal)
  /* ./components/decoder8_nBit.vhdl:41:15  */
  assign dec_n4436 = dec_o_3; // (signal)
  /* ./components/decoder8_nBit.vhdl:42:15  */
  assign dec_n4437 = dec_o_4; // (signal)
  /* ./components/decoder8_nBit.vhdl:43:15  */
  assign dec_n4438 = dec_o_5; // (signal)
  /* ./components/decoder8_nBit.vhdl:44:15  */
  assign dec_n4439 = dec_o_6; // (signal)
  /* ./components/decoder8_nBit.vhdl:45:15  */
  assign dec_n4440 = dec_o_7; // (signal)
  /* ./components/decoder8_nBit.vhdl:46:15  */
  assign dec_n4441 = dec_o_8; // (signal)
  /* ./components/decoder8_nBit.vhdl:36:3  */
  decoder8_1bit dec (
    .sel(sel),
    .o_1(dec_o_1),
    .o_2(dec_o_2),
    .o_3(dec_o_3),
    .o_4(dec_o_4),
    .o_5(dec_o_5),
    .o_6(dec_o_6),
    .o_7(dec_o_7),
    .o_8(dec_o_8));
  /* ./components/decoder8_nBit.vhdl:51:25  */
  assign n4458_o = int_en[0]; // extract
  /* ./components/decoder8_nBit.vhdl:51:30  */
  assign en1_n4459 = en1_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:49:3  */
  enable_nbit_8 en1 (
    .i_d(i_d),
    .i_enable(n4458_o),
    .o_d(en1_o_d));
  /* ./components/decoder8_nBit.vhdl:54:25  */
  assign n4462_o = int_en[1]; // extract
  /* ./components/decoder8_nBit.vhdl:54:30  */
  assign en2_n4463 = en2_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:52:3  */
  enable_nbit_8 en2 (
    .i_d(i_d),
    .i_enable(n4462_o),
    .o_d(en2_o_d));
  /* ./components/decoder8_nBit.vhdl:57:25  */
  assign n4466_o = int_en[2]; // extract
  /* ./components/decoder8_nBit.vhdl:57:30  */
  assign en3_n4467 = en3_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:55:3  */
  enable_nbit_8 en3 (
    .i_d(i_d),
    .i_enable(n4466_o),
    .o_d(en3_o_d));
  /* ./components/decoder8_nBit.vhdl:60:25  */
  assign n4470_o = int_en[3]; // extract
  /* ./components/decoder8_nBit.vhdl:60:30  */
  assign en4_n4471 = en4_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:58:3  */
  enable_nbit_8 en4 (
    .i_d(i_d),
    .i_enable(n4470_o),
    .o_d(en4_o_d));
  /* ./components/decoder8_nBit.vhdl:63:25  */
  assign n4474_o = int_en[4]; // extract
  /* ./components/decoder8_nBit.vhdl:63:30  */
  assign en5_n4475 = en5_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:61:3  */
  enable_nbit_8 en5 (
    .i_d(i_d),
    .i_enable(n4474_o),
    .o_d(en5_o_d));
  /* ./components/decoder8_nBit.vhdl:66:25  */
  assign n4478_o = int_en[5]; // extract
  /* ./components/decoder8_nBit.vhdl:66:30  */
  assign en6_n4479 = en6_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:64:3  */
  enable_nbit_8 en6 (
    .i_d(i_d),
    .i_enable(n4478_o),
    .o_d(en6_o_d));
  /* ./components/decoder8_nBit.vhdl:69:25  */
  assign n4482_o = int_en[6]; // extract
  /* ./components/decoder8_nBit.vhdl:69:30  */
  assign en7_n4483 = en7_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:67:3  */
  enable_nbit_8 en7 (
    .i_d(i_d),
    .i_enable(n4482_o),
    .o_d(en7_o_d));
  /* ./components/decoder8_nBit.vhdl:72:25  */
  assign n4486_o = int_en[7]; // extract
  /* ./components/decoder8_nBit.vhdl:72:30  */
  assign en8_n4487 = en8_o_d; // (signal)
  /* ./components/decoder8_nBit.vhdl:70:3  */
  enable_nbit_8 en8 (
    .i_d(i_d),
    .i_enable(n4486_o),
    .o_d(en8_o_d));
  assign n4490_o = {dec_n4441, dec_n4440, dec_n4439, dec_n4438, dec_n4437, dec_n4436, dec_n4435, dec_n4434};
endmodule

module decoder8_1bit
  (input  [2:0] sel,
   output o_1,
   output o_2,
   output o_3,
   output o_4,
   output o_5,
   output o_6,
   output o_7,
   output o_8);
  wire n4374_o;
  wire n4375_o;
  wire n4376_o;
  wire n4377_o;
  wire n4378_o;
  wire n4379_o;
  wire n4380_o;
  wire n4381_o;
  wire n4382_o;
  wire n4383_o;
  wire n4384_o;
  wire n4385_o;
  wire n4386_o;
  wire n4387_o;
  wire n4388_o;
  wire n4389_o;
  wire n4390_o;
  wire n4391_o;
  wire n4392_o;
  wire n4393_o;
  wire n4394_o;
  wire n4395_o;
  wire n4396_o;
  wire n4397_o;
  wire n4398_o;
  wire n4399_o;
  wire n4400_o;
  wire n4401_o;
  wire n4402_o;
  wire n4403_o;
  wire n4404_o;
  wire n4405_o;
  wire n4406_o;
  wire n4407_o;
  wire n4408_o;
  wire n4409_o;
  wire n4410_o;
  wire n4411_o;
  wire n4412_o;
  wire n4413_o;
  wire n4414_o;
  wire n4415_o;
  wire n4416_o;
  wire n4417_o;
  wire n4418_o;
  wire n4419_o;
  wire n4420_o;
  wire n4421_o;
  wire n4422_o;
  wire n4423_o;
  wire n4424_o;
  wire n4425_o;
  assign o_1 = n4381_o; //(module output)
  assign o_2 = n4388_o; //(module output)
  assign o_3 = n4395_o; //(module output)
  assign o_4 = n4401_o; //(module output)
  assign o_5 = n4408_o; //(module output)
  assign o_6 = n4414_o; //(module output)
  assign o_7 = n4420_o; //(module output)
  assign o_8 = n4425_o; //(module output)
  /* ./components/decoder8_1bit.vhdl:13:17  */
  assign n4374_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:13:10  */
  assign n4375_o = ~n4374_o;
  /* ./components/decoder8_1bit.vhdl:13:32  */
  assign n4376_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:13:25  */
  assign n4377_o = ~n4376_o;
  /* ./components/decoder8_1bit.vhdl:13:21  */
  assign n4378_o = n4375_o & n4377_o;
  /* ./components/decoder8_1bit.vhdl:13:47  */
  assign n4379_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:13:40  */
  assign n4380_o = ~n4379_o;
  /* ./components/decoder8_1bit.vhdl:13:36  */
  assign n4381_o = n4378_o & n4380_o;
  /* ./components/decoder8_1bit.vhdl:14:17  */
  assign n4382_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:14:10  */
  assign n4383_o = ~n4382_o;
  /* ./components/decoder8_1bit.vhdl:14:32  */
  assign n4384_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:14:25  */
  assign n4385_o = ~n4384_o;
  /* ./components/decoder8_1bit.vhdl:14:21  */
  assign n4386_o = n4383_o & n4385_o;
  /* ./components/decoder8_1bit.vhdl:14:43  */
  assign n4387_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:14:36  */
  assign n4388_o = n4386_o & n4387_o;
  /* ./components/decoder8_1bit.vhdl:15:17  */
  assign n4389_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:15:10  */
  assign n4390_o = ~n4389_o;
  /* ./components/decoder8_1bit.vhdl:15:28  */
  assign n4391_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:15:21  */
  assign n4392_o = n4390_o & n4391_o;
  /* ./components/decoder8_1bit.vhdl:15:43  */
  assign n4393_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:15:36  */
  assign n4394_o = ~n4393_o;
  /* ./components/decoder8_1bit.vhdl:15:32  */
  assign n4395_o = n4392_o & n4394_o;
  /* ./components/decoder8_1bit.vhdl:16:17  */
  assign n4396_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:16:10  */
  assign n4397_o = ~n4396_o;
  /* ./components/decoder8_1bit.vhdl:16:28  */
  assign n4398_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:16:21  */
  assign n4399_o = n4397_o & n4398_o;
  /* ./components/decoder8_1bit.vhdl:16:39  */
  assign n4400_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:16:32  */
  assign n4401_o = n4399_o & n4400_o;
  /* ./components/decoder8_1bit.vhdl:17:13  */
  assign n4402_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:17:28  */
  assign n4403_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:17:21  */
  assign n4404_o = ~n4403_o;
  /* ./components/decoder8_1bit.vhdl:17:17  */
  assign n4405_o = n4402_o & n4404_o;
  /* ./components/decoder8_1bit.vhdl:17:43  */
  assign n4406_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:17:36  */
  assign n4407_o = ~n4406_o;
  /* ./components/decoder8_1bit.vhdl:17:32  */
  assign n4408_o = n4405_o & n4407_o;
  /* ./components/decoder8_1bit.vhdl:18:13  */
  assign n4409_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:18:28  */
  assign n4410_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:18:21  */
  assign n4411_o = ~n4410_o;
  /* ./components/decoder8_1bit.vhdl:18:17  */
  assign n4412_o = n4409_o & n4411_o;
  /* ./components/decoder8_1bit.vhdl:18:39  */
  assign n4413_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:18:32  */
  assign n4414_o = n4412_o & n4413_o;
  /* ./components/decoder8_1bit.vhdl:19:13  */
  assign n4415_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:19:24  */
  assign n4416_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:19:17  */
  assign n4417_o = n4415_o & n4416_o;
  /* ./components/decoder8_1bit.vhdl:19:39  */
  assign n4418_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:19:32  */
  assign n4419_o = ~n4418_o;
  /* ./components/decoder8_1bit.vhdl:19:28  */
  assign n4420_o = n4417_o & n4419_o;
  /* ./components/decoder8_1bit.vhdl:20:13  */
  assign n4421_o = sel[2]; // extract
  /* ./components/decoder8_1bit.vhdl:20:24  */
  assign n4422_o = sel[1]; // extract
  /* ./components/decoder8_1bit.vhdl:20:17  */
  assign n4423_o = n4421_o & n4422_o;
  /* ./components/decoder8_1bit.vhdl:20:35  */
  assign n4424_o = sel[0]; // extract
  /* ./components/decoder8_1bit.vhdl:20:28  */
  assign n4425_o = n4423_o & n4424_o;
endmodule

module shiftregister_10
  (input  i_clock,
   input  i_resetlow,
   input  i_load,
   input  i_shiftl,
   input  i_shiftr,
   input  i_shiftextension,
   input  [9:0] i_d,
   output [9:0] o_q);
  reg [9:0] int_d;
  reg [9:0] int_q;
  reg [1:0] int_sel;
  wire n4223_o;
  wire n4224_o;
  wire n4225_o;
  wire n4226_o;
  wire n4227_o;
  wire n4228_o;
  wire muxes_n1_mux_i_n4229;
  wire muxes_n1_mux_i_o;
  wire n4232_o;
  wire n4233_o;
  wire n4234_o;
  wire n4235_o;
  wire muxes_n2_mux_i_n4236;
  wire muxes_n2_mux_i_o;
  wire n4239_o;
  wire n4240_o;
  wire n4241_o;
  wire n4242_o;
  wire muxes_n3_mux_i_n4243;
  wire muxes_n3_mux_i_o;
  wire n4246_o;
  wire n4247_o;
  wire n4248_o;
  wire n4249_o;
  wire muxes_n4_mux_i_n4250;
  wire muxes_n4_mux_i_o;
  wire n4253_o;
  wire n4254_o;
  wire n4255_o;
  wire n4256_o;
  wire muxes_n5_mux_i_n4257;
  wire muxes_n5_mux_i_o;
  wire n4260_o;
  wire n4261_o;
  wire n4262_o;
  wire n4263_o;
  wire muxes_n6_mux_i_n4264;
  wire muxes_n6_mux_i_o;
  wire n4267_o;
  wire n4268_o;
  wire n4269_o;
  wire n4270_o;
  wire muxes_n7_mux_i_n4271;
  wire muxes_n7_mux_i_o;
  wire n4274_o;
  wire n4275_o;
  wire n4276_o;
  wire n4277_o;
  wire muxes_n8_mux_i_n4278;
  wire muxes_n8_mux_i_o;
  wire n4281_o;
  wire n4282_o;
  wire n4283_o;
  wire mux_lsb_n4284;
  wire mux_lsb_o;
  wire n4287_o;
  wire n4288_o;
  wire n4289_o;
  wire mux_msb_n4290;
  wire mux_msb_o;
  wire n4293_o;
  localparam n4294_o = 1'b1;
  wire bits_n1_b_i_n4295;
  wire bits_n1_b_i_o_q;
  wire bits_n1_b_i_o_qbar;
  wire n4300_o;
  localparam n4301_o = 1'b1;
  wire bits_n2_b_i_n4302;
  wire bits_n2_b_i_o_q;
  wire bits_n2_b_i_o_qbar;
  wire n4307_o;
  localparam n4308_o = 1'b1;
  wire bits_n3_b_i_n4309;
  wire bits_n3_b_i_o_q;
  wire bits_n3_b_i_o_qbar;
  wire n4314_o;
  localparam n4315_o = 1'b1;
  wire bits_n4_b_i_n4316;
  wire bits_n4_b_i_o_q;
  wire bits_n4_b_i_o_qbar;
  wire n4321_o;
  localparam n4322_o = 1'b1;
  wire bits_n5_b_i_n4323;
  wire bits_n5_b_i_o_q;
  wire bits_n5_b_i_o_qbar;
  wire n4328_o;
  localparam n4329_o = 1'b1;
  wire bits_n6_b_i_n4330;
  wire bits_n6_b_i_o_q;
  wire bits_n6_b_i_o_qbar;
  wire n4335_o;
  localparam n4336_o = 1'b1;
  wire bits_n7_b_i_n4337;
  wire bits_n7_b_i_o_q;
  wire bits_n7_b_i_o_qbar;
  wire n4342_o;
  localparam n4343_o = 1'b1;
  wire bits_n8_b_i_n4344;
  wire bits_n8_b_i_o_q;
  wire bits_n8_b_i_o_qbar;
  wire n4349_o;
  localparam n4350_o = 1'b1;
  wire bits_n9_b_i_n4351;
  wire bits_n9_b_i_o_q;
  wire bits_n9_b_i_o_qbar;
  wire n4356_o;
  localparam n4357_o = 1'b1;
  wire bits_n10_b_i_n4358;
  wire bits_n10_b_i_o_q;
  wire bits_n10_b_i_o_qbar;
  wire [9:0] n4363_o;
  wire [9:0] n4364_o;
  wire [1:0] n4365_o;
  assign o_q = int_q; //(module output)
  /* ./components/shiftRegisterParallel_nbit.vhdl:35:10  */
  always @*
    int_d = n4363_o; // (isignal)
  initial
    int_d = 10'b0000000000;
  /* ./components/shiftRegisterParallel_nbit.vhdl:35:17  */
  always @*
    int_q = n4364_o; // (isignal)
  initial
    int_q = 10'b0000000000;
  /* ./components/shiftRegisterParallel_nbit.vhdl:36:10  */
  always @*
    int_sel = n4365_o; // (isignal)
  initial
    int_sel = 2'b00;
  /* ./components/shiftRegisterParallel_nbit.vhdl:60:26  */
  assign n4223_o = i_shiftl | i_load;
  /* ./components/shiftRegisterParallel_nbit.vhdl:61:26  */
  assign n4224_o = i_shiftr | i_load;
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4225_o = int_q[8]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4226_o = int_q[9]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4227_o = int_q[7]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4228_o = i_d[8]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n1_mux_i_n4229 = muxes_n1_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n1_mux_i (
    .a(n4225_o),
    .b(n4226_o),
    .c(n4227_o),
    .d(n4228_o),
    .sel(int_sel),
    .o(muxes_n1_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4232_o = int_q[7]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4233_o = int_q[8]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4234_o = int_q[6]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4235_o = i_d[7]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n2_mux_i_n4236 = muxes_n2_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n2_mux_i (
    .a(n4232_o),
    .b(n4233_o),
    .c(n4234_o),
    .d(n4235_o),
    .sel(int_sel),
    .o(muxes_n2_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4239_o = int_q[6]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4240_o = int_q[7]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4241_o = int_q[5]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4242_o = i_d[6]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n3_mux_i_n4243 = muxes_n3_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n3_mux_i (
    .a(n4239_o),
    .b(n4240_o),
    .c(n4241_o),
    .d(n4242_o),
    .sel(int_sel),
    .o(muxes_n3_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4246_o = int_q[5]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4247_o = int_q[6]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4248_o = int_q[4]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4249_o = i_d[5]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n4_mux_i_n4250 = muxes_n4_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n4_mux_i (
    .a(n4246_o),
    .b(n4247_o),
    .c(n4248_o),
    .d(n4249_o),
    .sel(int_sel),
    .o(muxes_n4_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4253_o = int_q[4]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4254_o = int_q[5]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4255_o = int_q[3]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4256_o = i_d[4]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n5_mux_i_n4257 = muxes_n5_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n5_mux_i (
    .a(n4253_o),
    .b(n4254_o),
    .c(n4255_o),
    .d(n4256_o),
    .sel(int_sel),
    .o(muxes_n5_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4260_o = int_q[3]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4261_o = int_q[4]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4262_o = int_q[2]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4263_o = i_d[3]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n6_mux_i_n4264 = muxes_n6_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n6_mux_i (
    .a(n4260_o),
    .b(n4261_o),
    .c(n4262_o),
    .d(n4263_o),
    .sel(int_sel),
    .o(muxes_n6_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4267_o = int_q[2]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4268_o = int_q[3]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4269_o = int_q[1]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4270_o = i_d[2]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n7_mux_i_n4271 = muxes_n7_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n7_mux_i (
    .a(n4267_o),
    .b(n4268_o),
    .c(n4269_o),
    .d(n4270_o),
    .sel(int_sel),
    .o(muxes_n7_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:67:17  */
  assign n4274_o = int_q[1]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:68:17  */
  assign n4275_o = int_q[2]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:69:17  */
  assign n4276_o = int_q[0]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:70:15  */
  assign n4277_o = i_d[1]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:72:12  */
  assign muxes_n8_mux_i_n4278 = muxes_n8_mux_i_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:65:5  */
  mux4_1bit muxes_n8_mux_i (
    .a(n4274_o),
    .b(n4275_o),
    .c(n4276_o),
    .d(n4277_o),
    .sel(int_sel),
    .o(muxes_n8_mux_i_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:80:15  */
  assign n4281_o = int_q[0]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:81:15  */
  assign n4282_o = int_q[1]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:83:13  */
  assign n4283_o = i_d[0]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:85:10  */
  assign mux_lsb_n4284 = mux_lsb_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:78:3  */
  mux4_1bit mux_lsb (
    .a(n4281_o),
    .b(n4282_o),
    .c(i_shiftextension),
    .d(n4283_o),
    .sel(int_sel),
    .o(mux_lsb_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:91:15  */
  assign n4287_o = int_q[9]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:93:15  */
  assign n4288_o = int_q[8]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:94:13  */
  assign n4289_o = i_d[9]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:96:10  */
  assign mux_msb_n4290 = mux_msb_o; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:89:3  */
  mux4_1bit mux_msb (
    .a(n4287_o),
    .b(i_shiftextension),
    .c(n4288_o),
    .d(n4289_o),
    .sel(int_sel),
    .o(mux_msb_o));
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4293_o = int_d[9]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n1_b_i_n4295 = bits_n1_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n1_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4293_o),
    .i_enable(n4294_o),
    .i_clock(i_clock),
    .o_q(bits_n1_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4300_o = int_d[8]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n2_b_i_n4302 = bits_n2_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n2_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4300_o),
    .i_enable(n4301_o),
    .i_clock(i_clock),
    .o_q(bits_n2_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4307_o = int_d[7]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n3_b_i_n4309 = bits_n3_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n3_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4307_o),
    .i_enable(n4308_o),
    .i_clock(i_clock),
    .o_q(bits_n3_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4314_o = int_d[6]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n4_b_i_n4316 = bits_n4_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n4_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4314_o),
    .i_enable(n4315_o),
    .i_clock(i_clock),
    .o_q(bits_n4_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4321_o = int_d[5]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n5_b_i_n4323 = bits_n5_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n5_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4321_o),
    .i_enable(n4322_o),
    .i_clock(i_clock),
    .o_q(bits_n5_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4328_o = int_d[4]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n6_b_i_n4330 = bits_n6_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n6_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4328_o),
    .i_enable(n4329_o),
    .i_clock(i_clock),
    .o_q(bits_n6_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4335_o = int_d[3]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n7_b_i_n4337 = bits_n7_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n7_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4335_o),
    .i_enable(n4336_o),
    .i_clock(i_clock),
    .o_q(bits_n7_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4342_o = int_d[2]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n8_b_i_n4344 = bits_n8_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n8_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4342_o),
    .i_enable(n4343_o),
    .i_clock(i_clock),
    .o_q(bits_n8_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4349_o = int_d[1]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n9_b_i_n4351 = bits_n9_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n9_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4349_o),
    .i_enable(n4350_o),
    .i_clock(i_clock),
    .o_q(bits_n9_b_i_o_q),
    .o_qbar());
  /* ./components/shiftRegisterParallel_nbit.vhdl:106:19  */
  assign n4356_o = int_d[0]; // extract
  /* ./components/shiftRegisterParallel_nbit.vhdl:107:14  */
  assign bits_n10_b_i_n4358 = bits_n10_b_i_o_q; // (signal)
  /* ./components/shiftRegisterParallel_nbit.vhdl:101:5  */
  enardff_2 bits_n10_b_i (
    .i_resetbar(i_resetlow),
    .i_d(n4356_o),
    .i_enable(n4357_o),
    .i_clock(i_clock),
    .o_q(bits_n10_b_i_o_q),
    .o_qbar());
  assign n4363_o = {mux_msb_n4290, muxes_n1_mux_i_n4229, muxes_n2_mux_i_n4236, muxes_n3_mux_i_n4243, muxes_n4_mux_i_n4250, muxes_n5_mux_i_n4257, muxes_n6_mux_i_n4264, muxes_n7_mux_i_n4271, muxes_n8_mux_i_n4278, mux_lsb_n4284};
  assign n4364_o = {bits_n1_b_i_n4295, bits_n2_b_i_n4302, bits_n3_b_i_n4309, bits_n4_b_i_n4316, bits_n5_b_i_n4323, bits_n6_b_i_n4330, bits_n7_b_i_n4337, bits_n8_b_i_n4344, bits_n9_b_i_n4351, bits_n10_b_i_n4358};
  assign n4365_o = {n4223_o, n4224_o};
endmodule

module project_uarttx_control
  (input  i_baud,
   input  i_resetbar,
   input  i_tdreread,
   input  i_tdrload,
   output o_tsrload,
   output o_tsrshift,
   output o_tdreset,
   output o_issending);
  reg [1:0] int_state;
  reg [1:0] int_statenext;
  reg int_enablecounter;
  reg int_clearcounterlow;
  reg [3:0] int_count;
  reg int_countgt0;
  reg int_countatleast8;
  reg int_tdreset;
  wire int_tsrload;
  wire n4149_o;
  localparam n4150_o = 1'b1;
  wire state_n1_s_i_n4151;
  wire state_n1_s_i_o_q;
  wire state_n1_s_i_o_qbar;
  wire n4156_o;
  localparam n4157_o = 1'b1;
  wire state_n2_s_i_n4158;
  wire state_n2_s_i_o_q;
  wire state_n2_s_i_o_qbar;
  wire [3:0] bitcounter_n4163;
  wire [3:0] bitcounter_o_count;
  localparam [3:0] n4166_o = 4'b1001;
  wire gt9_n4169;
  wire gt9_o_gt;
  wire gt9_o_lt;
  wire gt9_o_gteq;
  wire n4174_o;
  wire n4175_o;
  wire n4176_o;
  wire n4177_o;
  wire n4178_o;
  wire n4179_o;
  wire n4180_o;
  wire n4181_o;
  wire n4182_o;
  wire n4183_o;
  wire n4184_o;
  wire n4185_o;
  wire n4186_o;
  wire n4187_o;
  wire n4188_o;
  wire n4189_o;
  wire n4190_o;
  wire n4191_o;
  wire n4192_o;
  wire n4193_o;
  wire n4194_o;
  wire n4195_o;
  wire n4196_o;
  wire n4197_o;
  wire n4198_o;
  wire n4199_o;
  wire n4200_o;
  wire n4201_o;
  wire n4202_o;
  wire n4203_o;
  wire n4204_o;
  wire n4205_o;
  wire n4206_o;
  wire n4207_o;
  wire n4208_o;
  wire n4209_o;
  wire n4210_o;
  wire n4211_o;
  wire n4212_o;
  wire n4213_o;
  wire n4214_o;
  wire n4215_o;
  wire n4216_o;
  wire [1:0] n4217_o;
  wire [1:0] n4218_o;
  assign o_tsrload = int_tsrload; //(module output)
  assign o_tsrshift = n4212_o; //(module output)
  assign o_tdreset = int_tdreset; //(module output)
  assign o_issending = n4216_o; //(module output)
  /* ./project_uartTx_control.vhdl:45:10  */
  always @*
    int_state = n4217_o; // (isignal)
  initial
    int_state = 2'b00;
  /* ./project_uartTx_control.vhdl:45:21  */
  always @*
    int_statenext = n4218_o; // (isignal)
  initial
    int_statenext = 2'b00;
  /* ./project_uartTx_control.vhdl:52:10  */
  always @*
    int_enablecounter = n4174_o; // (isignal)
  initial
    int_enablecounter = 1'b0;
  /* ./project_uartTx_control.vhdl:53:10  */
  always @*
    int_clearcounterlow = n4185_o; // (isignal)
  initial
    int_clearcounterlow = 1'b1;
  /* ./project_uartTx_control.vhdl:54:10  */
  always @*
    int_count = bitcounter_n4163; // (isignal)
  initial
    int_count = 4'b0000;
  /* ./project_uartTx_control.vhdl:56:10  */
  always @*
    int_countgt0 = n4192_o; // (isignal)
  initial
    int_countgt0 = 1'b0;
  /* ./project_uartTx_control.vhdl:57:10  */
  always @*
    int_countatleast8 = gt9_n4169; // (isignal)
  initial
    int_countatleast8 = 1'b0;
  /* ./project_uartTx_control.vhdl:59:10  */
  always @*
    int_tdreset = n4215_o; // (isignal)
  initial
    int_tdreset = 1'b0;
  /* ./project_uartTx_control.vhdl:60:10  */
  assign int_tsrload = n4211_o; // (signal)
  /* ./project_uartTx_control.vhdl:68:29  */
  assign n4149_o = int_statenext[1]; // extract
  /* ./project_uartTx_control.vhdl:69:16  */
  assign state_n1_s_i_n4151 = state_n1_s_i_o_q; // (signal)
  /* ./project_uartTx_control.vhdl:64:5  */
  enardff_2 state_n1_s_i (
    .i_resetbar(i_resetbar),
    .i_d(n4149_o),
    .i_enable(n4150_o),
    .i_clock(i_baud),
    .o_q(state_n1_s_i_o_q),
    .o_qbar());
  /* ./project_uartTx_control.vhdl:68:29  */
  assign n4156_o = int_statenext[0]; // extract
  /* ./project_uartTx_control.vhdl:69:16  */
  assign state_n2_s_i_n4158 = state_n2_s_i_o_q; // (signal)
  /* ./project_uartTx_control.vhdl:64:5  */
  enardff_2 state_n2_s_i (
    .i_resetbar(i_resetbar),
    .i_d(n4156_o),
    .i_enable(n4157_o),
    .i_clock(i_baud),
    .o_q(state_n2_s_i_o_q),
    .o_qbar());
  /* ./project_uartTx_control.vhdl:80:18  */
  assign bitcounter_n4163 = bitcounter_o_count; // (signal)
  /* ./project_uartTx_control.vhdl:74:3  */
  binarycounter_nbit_4 bitcounter (
    .i_clock(i_baud),
    .i_enable(int_enablecounter),
    .i_resetlow(int_clearcounterlow),
    .o_count(bitcounter_o_count));
  /* ./project_uartTx_control.vhdl:89:17  */
  assign gt9_n4169 = gt9_o_gteq; // (signal)
  /* ./project_uartTx_control.vhdl:84:3  */
  comparator_nbit_4 gt9 (
    .i_a(int_count),
    .i_b(n4166_o),
    .o_gt(),
    .o_lt(),
    .o_gteq(gt9_o_gteq));
  assign n4174_o = int_state[1]; // extract
  assign n4175_o = int_state[0]; // extract
  assign n4176_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:93:50  */
  assign n4177_o = n4176_o & n4175_o;
  /* ./project_uartTx_control.vhdl:93:42  */
  assign n4178_o = ~n4177_o;
  /* ./project_uartTx_control.vhdl:93:37  */
  assign n4179_o = i_resetbar & n4178_o;
  assign n4180_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:93:67  */
  assign n4181_o = ~n4180_o;
  assign n4182_o = int_state[0]; // extract
  /* ./project_uartTx_control.vhdl:93:74  */
  assign n4183_o = n4181_o & n4182_o;
  /* ./project_uartTx_control.vhdl:93:63  */
  assign n4184_o = ~n4183_o;
  /* ./project_uartTx_control.vhdl:93:59  */
  assign n4185_o = n4179_o & n4184_o;
  /* ./project_uartTx_control.vhdl:94:28  */
  assign n4186_o = int_count[0]; // extract
  /* ./project_uartTx_control.vhdl:94:44  */
  assign n4187_o = int_count[1]; // extract
  /* ./project_uartTx_control.vhdl:94:32  */
  assign n4188_o = n4186_o | n4187_o;
  /* ./project_uartTx_control.vhdl:94:60  */
  assign n4189_o = int_count[2]; // extract
  /* ./project_uartTx_control.vhdl:94:48  */
  assign n4190_o = n4188_o | n4189_o;
  /* ./project_uartTx_control.vhdl:94:76  */
  assign n4191_o = int_count[3]; // extract
  /* ./project_uartTx_control.vhdl:94:64  */
  assign n4192_o = n4190_o | n4191_o;
  /* ./project_uartTx_control.vhdl:97:30  */
  assign n4193_o = ~int_countatleast8;
  assign n4194_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:97:26  */
  assign n4195_o = n4194_o & n4193_o;
  assign n4196_o = int_state[0]; // extract
  /* ./project_uartTx_control.vhdl:97:19  */
  assign n4197_o = n4196_o | n4195_o;
  assign n4198_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:99:15  */
  assign n4199_o = ~n4198_o;
  /* ./project_uartTx_control.vhdl:99:27  */
  assign n4200_o = ~i_tdreread;
  /* ./project_uartTx_control.vhdl:99:45  */
  assign n4201_o = ~int_tdreset;
  /* ./project_uartTx_control.vhdl:99:42  */
  assign n4202_o = n4200_o | n4201_o;
  /* ./project_uartTx_control.vhdl:99:22  */
  assign n4203_o = n4199_o & n4202_o;
  assign n4204_o = int_statenext[1]; // extract
  /* ./project_uartTx_control.vhdl:100:4  */
  assign n4205_o = ~n4204_o;
  /* ./project_uartTx_control.vhdl:100:1  */
  assign n4206_o = n4203_o | n4205_o;
  /* ./project_uartTx_control.vhdl:103:26  */
  assign n4207_o = ~int_countgt0;
  assign n4208_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:103:22  */
  assign n4209_o = n4208_o & n4207_o;
  /* ./project_uartTx_control.vhdl:103:48  */
  assign n4210_o = ~i_resetbar;
  /* ./project_uartTx_control.vhdl:103:44  */
  assign n4211_o = n4209_o | n4210_o;
  assign n4212_o = int_state[1]; // extract
  /* ./project_uartTx_control.vhdl:108:34  */
  assign n4213_o = ~i_tdrload;
  /* ./project_uartTx_control.vhdl:108:30  */
  assign n4214_o = i_tdreread & n4213_o;
  /* ./project_uartTx_control.vhdl:108:49  */
  assign n4215_o = n4214_o | int_tsrload;
  assign n4216_o = int_state[1]; // extract
  assign n4217_o = {state_n1_s_i_n4151, state_n2_s_i_n4158};
  assign n4218_o = {n4197_o, n4206_o};
endmodule

module project_uartrx_control
  (input  i_baud8,
   input  i_resetbar,
   input  i_rxd,
   input  i_rdrfread,
   output o_state,
   output o_rsrshift,
   output o_rdrload,
   output o_feset,
   output o_oeset);
  reg [1:0] int_state;
  reg [1:0] int_statenext;
  reg int_encounter;
  reg int_resetbarcounter;
  reg [6:0] int_count;
  reg int_countmod4iszero;
  reg int_countisnotzero;
  reg int_donereceiving;
  reg int_clockisoffset;
  reg int_parityflip;
  reg int_parityqbar;
  wire [6:0] clockoffset_n4039;
  wire [6:0] clockoffset_o_count;
  localparam [6:0] n4042_o = 7'b0000101;
  wire isoffset_n4045;
  wire isoffset_o_gt;
  wire isoffset_o_lt;
  wire isoffset_o_gteq;
  localparam [6:0] n4050_o = 7'b0000001;
  wire iscounting_n4053;
  wire iscounting_o_gt;
  wire iscounting_o_lt;
  wire iscounting_o_gteq;
  wire n4058_o;
  wire n4059_o;
  wire n4060_o;
  wire n4061_o;
  wire n4062_o;
  wire n4063_o;
  wire n4064_o;
  localparam [6:0] n4065_o = 7'b1000101;
  wire countis68_n4068;
  wire countis68_o_gt;
  wire countis68_o_lt;
  wire countis68_o_gteq;
  wire parity_n4074;
  wire parity_o_q;
  wire parity_o_qbar;
  wire n4079_o;
  wire n4080_o;
  wire n4081_o;
  wire n4082_o;
  wire n4083_o;
  wire n4084_o;
  wire n4085_o;
  wire n4086_o;
  wire n4087_o;
  wire n4088_o;
  wire n4089_o;
  wire n4090_o;
  wire n4091_o;
  wire n4092_o;
  wire n4093_o;
  wire n4094_o;
  wire n4095_o;
  wire n4096_o;
  wire n4097_o;
  wire n4098_o;
  wire n4099_o;
  wire n4100_o;
  wire n4101_o;
  wire n4102_o;
  wire n4103_o;
  wire n4104_o;
  wire n4105_o;
  wire n4106_o;
  wire n4107_o;
  wire n4108_o;
  wire n4109_o;
  wire n4110_o;
  wire n4111_o;
  localparam n4112_o = 1'b1;
  wire state_n1_state_i_n4113;
  wire state_n1_state_i_o_q;
  wire state_n1_state_i_o_qbar;
  wire n4118_o;
  localparam n4119_o = 1'b1;
  wire state_n2_state_i_n4120;
  wire state_n2_state_i_o_q;
  wire state_n2_state_i_o_qbar;
  wire n4125_o;
  wire n4126_o;
  wire n4127_o;
  wire n4128_o;
  wire n4129_o;
  wire n4130_o;
  wire n4131_o;
  wire n4132_o;
  wire n4133_o;
  wire [1:0] n4134_o;
  wire [1:0] n4135_o;
  localparam n4136_o = 1'bZ;
  assign o_state = n4136_o; //(module output)
  assign o_rsrshift = n4086_o; //(module output)
  assign o_rdrload = n4081_o; //(module output)
  assign o_feset = n4130_o; //(module output)
  assign o_oeset = n4133_o; //(module output)
  /* ./project_uartRx_control.vhdl:44:10  */
  always @*
    int_state = n4134_o; // (isignal)
  initial
    int_state = 2'b01;
  /* ./project_uartRx_control.vhdl:44:21  */
  always @*
    int_statenext = n4135_o; // (isignal)
  initial
    int_statenext = 2'b01;
  /* ./project_uartRx_control.vhdl:49:10  */
  always @*
    int_encounter = n4091_o; // (isignal)
  initial
    int_encounter = 1'b0;
  /* ./project_uartRx_control.vhdl:50:10  */
  always @*
    int_resetbarcounter = n4093_o; // (isignal)
  initial
    int_resetbarcounter = 1'b1;
  /* ./project_uartRx_control.vhdl:51:10  */
  always @*
    int_count = clockoffset_n4039; // (isignal)
  initial
    int_count = 7'b0000000;
  /* ./project_uartRx_control.vhdl:53:10  */
  always @*
    int_countmod4iszero = n4064_o; // (isignal)
  initial
    int_countmod4iszero = 1'b0;
  /* ./project_uartRx_control.vhdl:54:10  */
  always @*
    int_countisnotzero = iscounting_n4053; // (isignal)
  initial
    int_countisnotzero = 1'b0;
  /* ./project_uartRx_control.vhdl:55:10  */
  always @*
    int_donereceiving = countis68_n4068; // (isignal)
  initial
    int_donereceiving = 1'b0;
  /* ./project_uartRx_control.vhdl:56:10  */
  always @*
    int_clockisoffset = isoffset_n4045; // (isignal)
  initial
    int_clockisoffset = 1'b0;
  /* ./project_uartRx_control.vhdl:58:10  */
  always @*
    int_parityflip = n4079_o; // (isignal)
  initial
    int_parityflip = 1'b0;
  /* ./project_uartRx_control.vhdl:59:10  */
  always @*
    int_parityqbar = parity_n4074; // (isignal)
  initial
    int_parityqbar = 1'b1;
  /* ./project_uartRx_control.vhdl:72:18  */
  assign clockoffset_n4039 = clockoffset_o_count; // (signal)
  /* ./project_uartRx_control.vhdl:66:3  */
  binarycounter_nbit_7 clockoffset (
    .i_clock(i_baud8),
    .i_enable(int_encounter),
    .i_resetlow(int_resetbarcounter),
    .o_count(clockoffset_o_count));
  /* ./project_uartRx_control.vhdl:80:17  */
  assign isoffset_n4045 = isoffset_o_gteq; // (signal)
  /* ./project_uartRx_control.vhdl:75:3  */
  comparator_nbit_7 isoffset (
    .i_a(int_count),
    .i_b(n4042_o),
    .o_gt(),
    .o_lt(),
    .o_gteq(isoffset_o_gteq));
  /* ./project_uartRx_control.vhdl:88:17  */
  assign iscounting_n4053 = iscounting_o_gteq; // (signal)
  /* ./project_uartRx_control.vhdl:83:3  */
  comparator_nbit_7 iscounting (
    .i_a(int_count),
    .i_b(n4050_o),
    .o_gt(),
    .o_lt(),
    .o_gteq(iscounting_o_gteq));
  /* ./project_uartRx_control.vhdl:92:35  */
  assign n4058_o = int_count[2]; // extract
  /* ./project_uartRx_control.vhdl:92:56  */
  assign n4059_o = int_count[1]; // extract
  /* ./project_uartRx_control.vhdl:92:43  */
  assign n4060_o = ~n4059_o;
  /* ./project_uartRx_control.vhdl:92:39  */
  assign n4061_o = n4058_o & n4060_o;
  /* ./project_uartRx_control.vhdl:92:77  */
  assign n4062_o = int_count[0]; // extract
  /* ./project_uartRx_control.vhdl:92:64  */
  assign n4063_o = ~n4062_o;
  /* ./project_uartRx_control.vhdl:92:60  */
  assign n4064_o = n4061_o & n4063_o;
  /* ./project_uartRx_control.vhdl:100:17  */
  assign countis68_n4068 = countis68_o_gteq; // (signal)
  /* ./project_uartRx_control.vhdl:95:3  */
  comparator_nbit_7 countis68 (
    .i_a(int_count),
    .i_b(n4065_o),
    .o_gt(),
    .o_lt(),
    .o_gteq(countis68_o_gteq));
  /* ./project_uartRx_control.vhdl:110:17  */
  assign parity_n4074 = parity_o_qbar; // (signal)
  /* ./project_uartRx_control.vhdl:103:3  */
  enardff_2 parity (
    .i_resetbar(int_resetbarcounter),
    .i_d(int_parityqbar),
    .i_enable(int_parityflip),
    .i_clock(i_baud8),
    .o_q(),
    .o_qbar(parity_o_qbar));
  /* ./project_uartRx_control.vhdl:119:41  */
  assign n4079_o = int_countmod4iszero & i_rxd;
  assign n4080_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:120:19  */
  assign n4081_o = n4080_o & int_donereceiving;
  assign n4082_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:121:20  */
  assign n4083_o = n4082_o & int_countmod4iszero;
  /* ./project_uartRx_control.vhdl:121:44  */
  assign n4084_o = n4083_o & int_clockisoffset;
  /* ./project_uartRx_control.vhdl:121:70  */
  assign n4085_o = ~int_donereceiving;
  /* ./project_uartRx_control.vhdl:121:66  */
  assign n4086_o = n4084_o & n4085_o;
  /* ./project_uartRx_control.vhdl:123:33  */
  assign n4087_o = int_statenext[1]; // extract
  /* ./project_uartRx_control.vhdl:123:41  */
  assign n4088_o = ~i_rxd;
  assign n4089_o = int_state[0]; // extract
  /* ./project_uartRx_control.vhdl:123:51  */
  assign n4090_o = n4088_o & n4089_o;
  /* ./project_uartRx_control.vhdl:123:37  */
  assign n4091_o = n4087_o | n4090_o;
  assign n4092_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:124:38  */
  assign n4093_o = i_resetbar & n4092_o;
  /* ./project_uartRx_control.vhdl:126:31  */
  assign n4094_o = ~i_rxd;
  assign n4095_o = int_state[0]; // extract
  /* ./project_uartRx_control.vhdl:126:27  */
  assign n4096_o = n4095_o & n4094_o;
  /* ./project_uartRx_control.vhdl:126:53  */
  assign n4097_o = ~int_donereceiving;
  assign n4098_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:126:49  */
  assign n4099_o = n4098_o & n4097_o;
  /* ./project_uartRx_control.vhdl:126:42  */
  assign n4100_o = n4096_o | n4099_o;
  assign n4101_o = int_state[0]; // extract
  /* ./project_uartRx_control.vhdl:127:27  */
  assign n4102_o = n4101_o & i_rxd;
  assign n4103_o = int_state[0]; // extract
  /* ./project_uartRx_control.vhdl:127:42  */
  assign n4104_o = ~n4103_o;
  /* ./project_uartRx_control.vhdl:127:53  */
  assign n4105_o = ~int_countisnotzero;
  /* ./project_uartRx_control.vhdl:127:49  */
  assign n4106_o = n4104_o & n4105_o;
  /* ./project_uartRx_control.vhdl:127:38  */
  assign n4107_o = n4102_o | n4106_o;
  assign n4108_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:127:84  */
  assign n4109_o = n4108_o & int_donereceiving;
  /* ./project_uartRx_control.vhdl:127:77  */
  assign n4110_o = n4107_o | n4109_o;
  /* ./project_uartRx_control.vhdl:134:27  */
  assign n4111_o = int_statenext[1]; // extract
  /* ./project_uartRx_control.vhdl:135:14  */
  assign state_n1_state_i_n4113 = state_n1_state_i_o_q; // (signal)
  /* ./project_uartRx_control.vhdl:130:5  */
  enardff_2 state_n1_state_i (
    .i_resetbar(i_resetbar),
    .i_d(n4111_o),
    .i_enable(n4112_o),
    .i_clock(i_baud8),
    .o_q(state_n1_state_i_o_q),
    .o_qbar());
  /* ./project_uartRx_control.vhdl:134:27  */
  assign n4118_o = int_statenext[0]; // extract
  /* ./project_uartRx_control.vhdl:135:14  */
  assign state_n2_state_i_n4120 = state_n2_state_i_o_q; // (signal)
  /* ./project_uartRx_control.vhdl:130:5  */
  enardff_2 state_n2_state_i (
    .i_resetbar(i_resetbar),
    .i_d(n4118_o),
    .i_enable(n4119_o),
    .i_clock(i_baud8),
    .o_q(state_n2_state_i_o_q),
    .o_qbar());
  assign n4125_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:140:17  */
  assign n4126_o = n4125_o & int_countisnotzero;
  /* ./project_uartRx_control.vhdl:140:44  */
  assign n4127_o = ~i_rxd;
  /* ./project_uartRx_control.vhdl:140:40  */
  assign n4128_o = n4126_o & n4127_o;
  /* ./project_uartRx_control.vhdl:140:58  */
  assign n4129_o = ~i_rdrfread;
  /* ./project_uartRx_control.vhdl:140:54  */
  assign n4130_o = n4128_o & n4129_o;
  assign n4131_o = int_state[1]; // extract
  /* ./project_uartRx_control.vhdl:141:17  */
  assign n4132_o = n4131_o & int_countisnotzero;
  /* ./project_uartRx_control.vhdl:141:40  */
  assign n4133_o = n4132_o & i_rdrfread;
  assign n4134_o = {state_n1_state_i_n4113, state_n2_state_i_n4120};
  assign n4135_o = {n4100_o, n4110_o};
endmodule

module binarycounter_nbit_4
  (input  i_clock,
   input  i_enable,
   input  i_resetlow,
   output [3:0] o_count);
  reg [3:0] int_count;
  reg [3:0] int_t;
  wire n3959_o;
  wire n3960_o;
  wire n3961_o;
  wire n3962_o;
  wire n3963_o;
  wire n3964_o;
  wire n3965_o;
  wire n3966_o;
  wire n3967_o;
  wire n3968_o;
  wire n3969_o;
  wire n3970_o;
  wire n3971_o;
  wire n3972_o;
  wire n3973_o;
  wire n3974_o;
  wire n3975_o;
  wire n3976_o;
  wire n3977_o;
  wire n3978_o;
  wire n3979_o;
  wire n3980_o;
  wire n3981_o;
  wire n3982_o;
  wire n3983_o;
  wire n3984_o;
  wire n3985_o;
  wire n3986_o;
  wire n3987_o;
  wire n3988_o;
  wire bits_n1_bit_n3989;
  wire bits_n1_bit_o_q;
  wire bits_n1_bit_o_qbar;
  wire n3994_o;
  wire n3995_o;
  wire n3996_o;
  wire bits_n2_bit_n3997;
  wire bits_n2_bit_o_q;
  wire bits_n2_bit_o_qbar;
  wire n4002_o;
  wire n4003_o;
  wire n4004_o;
  wire bits_n3_bit_n4005;
  wire bits_n3_bit_o_q;
  wire bits_n3_bit_o_qbar;
  wire n4010_o;
  wire n4011_o;
  wire n4012_o;
  wire bits_n4_bit_n4013;
  wire bits_n4_bit_o_q;
  wire bits_n4_bit_o_qbar;
  wire [3:0] n4018_o;
  wire [3:0] n4019_o;
  wire [3:0] n4020_o;
  assign o_count = n4020_o; //(module output)
  /* ./components/binaryCounter_nbit.vhdl:24:10  */
  always @*
    int_count = n4018_o; // (isignal)
  initial
    int_count = 4'b0000;
  /* ./components/binaryCounter_nbit.vhdl:25:10  */
  always @*
    int_t = n4019_o; // (isignal)
  initial
    int_t = 4'b0000;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3959_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3960_o = int_t[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3961_o = n3959_o & n3960_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3962_o = n3961_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3963_o = n3962_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3964_o = int_count[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3965_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3966_o = n3964_o & n3965_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3967_o = n3963_o | n3966_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3968_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3969_o = int_t[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3970_o = n3968_o & n3969_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3971_o = n3970_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3972_o = n3971_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3973_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3974_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3975_o = n3973_o & n3974_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3976_o = n3972_o | n3975_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3977_o = int_count[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3978_o = int_t[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3979_o = n3977_o & n3978_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3980_o = n3979_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3981_o = n3980_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3982_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3983_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3984_o = n3982_o & n3983_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3985_o = n3981_o | n3984_o;
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n3986_o = int_count[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n3987_o = n3986_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n3988_o = int_t[3]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n1_bit_n3989 = bits_n1_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n1_bit (
    .i_t(n3988_o),
    .i_clock(i_clock),
    .o_q(bits_n1_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n3994_o = int_count[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n3995_o = n3994_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n3996_o = int_t[2]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n2_bit_n3997 = bits_n2_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n2_bit (
    .i_t(n3996_o),
    .i_clock(i_clock),
    .o_q(bits_n2_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4002_o = int_count[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4003_o = n4002_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4004_o = int_t[1]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n3_bit_n4005 = bits_n3_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n3_bit (
    .i_t(n4004_o),
    .i_clock(i_clock),
    .o_q(bits_n3_bit_o_q),
    .o_qbar());
  /* ./components/binaryCounter_nbit.vhdl:39:28  */
  assign n4010_o = int_count[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:39:32  */
  assign n4011_o = n4010_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:43:19  */
  assign n4012_o = int_t[0]; // extract
  /* ./components/binaryCounter_nbit.vhdl:44:14  */
  assign bits_n4_bit_n4013 = bits_n4_bit_o_q; // (signal)
  /* ./components/binaryCounter_nbit.vhdl:40:5  */
  tff bits_n4_bit (
    .i_t(n4012_o),
    .i_clock(i_clock),
    .o_q(bits_n4_bit_o_q),
    .o_qbar());
  assign n4018_o = {bits_n1_bit_n3989, bits_n2_bit_n3997, bits_n3_bit_n4005, bits_n4_bit_n4013};
  assign n4019_o = {n3967_o, n3976_o, n3985_o, i_enable};
  assign n4020_o = {n3987_o, n3995_o, n4003_o, n4011_o};
endmodule

module comparator_nbit_15
  (input  [14:0] i_a,
   input  [14:0] i_b,
   output o_gt,
   output o_lt,
   output o_gteq);
  reg [15:0] gt;
  reg [15:0] lt;
  wire n3800_o;
  wire n3801_o;
  wire n3802_o;
  wire n3803_o;
  wire n3804_o;
  wire n3805_o;
  wire n3806_o;
  wire n3807_o;
  wire c_i_n1_comp_i_n3808;
  wire c_i_n1_comp_i_n3809;
  wire c_i_n1_comp_i_o_gt;
  wire c_i_n1_comp_i_o_lt;
  wire n3814_o;
  wire n3815_o;
  wire n3816_o;
  wire n3817_o;
  wire c_i_n2_comp_i_n3818;
  wire c_i_n2_comp_i_n3819;
  wire c_i_n2_comp_i_o_gt;
  wire c_i_n2_comp_i_o_lt;
  wire n3824_o;
  wire n3825_o;
  wire n3826_o;
  wire n3827_o;
  wire c_i_n3_comp_i_n3828;
  wire c_i_n3_comp_i_n3829;
  wire c_i_n3_comp_i_o_gt;
  wire c_i_n3_comp_i_o_lt;
  wire n3834_o;
  wire n3835_o;
  wire n3836_o;
  wire n3837_o;
  wire c_i_n4_comp_i_n3838;
  wire c_i_n4_comp_i_n3839;
  wire c_i_n4_comp_i_o_gt;
  wire c_i_n4_comp_i_o_lt;
  wire n3844_o;
  wire n3845_o;
  wire n3846_o;
  wire n3847_o;
  wire c_i_n5_comp_i_n3848;
  wire c_i_n5_comp_i_n3849;
  wire c_i_n5_comp_i_o_gt;
  wire c_i_n5_comp_i_o_lt;
  wire n3854_o;
  wire n3855_o;
  wire n3856_o;
  wire n3857_o;
  wire c_i_n6_comp_i_n3858;
  wire c_i_n6_comp_i_n3859;
  wire c_i_n6_comp_i_o_gt;
  wire c_i_n6_comp_i_o_lt;
  wire n3864_o;
  wire n3865_o;
  wire n3866_o;
  wire n3867_o;
  wire c_i_n7_comp_i_n3868;
  wire c_i_n7_comp_i_n3869;
  wire c_i_n7_comp_i_o_gt;
  wire c_i_n7_comp_i_o_lt;
  wire n3874_o;
  wire n3875_o;
  wire n3876_o;
  wire n3877_o;
  wire c_i_n8_comp_i_n3878;
  wire c_i_n8_comp_i_n3879;
  wire c_i_n8_comp_i_o_gt;
  wire c_i_n8_comp_i_o_lt;
  wire n3884_o;
  wire n3885_o;
  wire n3886_o;
  wire n3887_o;
  wire c_i_n9_comp_i_n3888;
  wire c_i_n9_comp_i_n3889;
  wire c_i_n9_comp_i_o_gt;
  wire c_i_n9_comp_i_o_lt;
  wire n3894_o;
  wire n3895_o;
  wire n3896_o;
  wire n3897_o;
  wire c_i_n10_comp_i_n3898;
  wire c_i_n10_comp_i_n3899;
  wire c_i_n10_comp_i_o_gt;
  wire c_i_n10_comp_i_o_lt;
  wire n3904_o;
  wire n3905_o;
  wire n3906_o;
  wire n3907_o;
  wire c_i_n11_comp_i_n3908;
  wire c_i_n11_comp_i_n3909;
  wire c_i_n11_comp_i_o_gt;
  wire c_i_n11_comp_i_o_lt;
  wire n3914_o;
  wire n3915_o;
  wire n3916_o;
  wire n3917_o;
  wire c_i_n12_comp_i_n3918;
  wire c_i_n12_comp_i_n3919;
  wire c_i_n12_comp_i_o_gt;
  wire c_i_n12_comp_i_o_lt;
  wire n3924_o;
  wire n3925_o;
  wire n3926_o;
  wire n3927_o;
  wire c_i_n13_comp_i_n3928;
  wire c_i_n13_comp_i_n3929;
  wire c_i_n13_comp_i_o_gt;
  wire c_i_n13_comp_i_o_lt;
  wire n3934_o;
  wire n3935_o;
  wire n3936_o;
  wire n3937_o;
  wire c_i_n14_comp_i_n3938;
  wire c_i_n14_comp_i_n3939;
  wire c_i_n14_comp_i_o_gt;
  wire c_i_n14_comp_i_o_lt;
  wire n3944_o;
  wire n3945_o;
  wire n3946_o;
  wire n3947_o;
  wire c_i_n15_comp_i_n3948;
  wire c_i_n15_comp_i_n3949;
  wire c_i_n15_comp_i_o_gt;
  wire c_i_n15_comp_i_o_lt;
  wire [15:0] n3954_o;
  wire [15:0] n3955_o;
  assign o_gt = n3800_o; //(module output)
  assign o_lt = n3801_o; //(module output)
  assign o_gteq = n3803_o; //(module output)
  /* ./components/comparator_nbit.vhdl:23:12  */
  always @*
    gt = n3954_o; // (isignal)
  initial
    gt = 16'b0000000000000000;
  /* ./components/comparator_nbit.vhdl:23:16  */
  always @*
    lt = n3955_o; // (isignal)
  initial
    lt = 16'b0000000000000000;
  /* ./components/comparator_nbit.vhdl:29:15  */
  assign n3800_o = gt[0]; // extract
  /* ./components/comparator_nbit.vhdl:30:15  */
  assign n3801_o = lt[0]; // extract
  /* ./components/comparator_nbit.vhdl:31:19  */
  assign n3802_o = lt[0]; // extract
  /* ./components/comparator_nbit.vhdl:31:13  */
  assign n3803_o = ~n3802_o;
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3804_o = gt[15]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3805_o = lt[15]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3806_o = i_a[14]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3807_o = i_b[14]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n1_comp_i_n3808 = c_i_n1_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n1_comp_i_n3809 = c_i_n1_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n1_comp_i (
    .i_gtprevious(n3804_o),
    .i_ltprevious(n3805_o),
    .i_ai(n3806_o),
    .i_bi(n3807_o),
    .o_gt(c_i_n1_comp_i_o_gt),
    .o_lt(c_i_n1_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3814_o = gt[14]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3815_o = lt[14]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3816_o = i_a[13]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3817_o = i_b[13]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n2_comp_i_n3818 = c_i_n2_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n2_comp_i_n3819 = c_i_n2_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n2_comp_i (
    .i_gtprevious(n3814_o),
    .i_ltprevious(n3815_o),
    .i_ai(n3816_o),
    .i_bi(n3817_o),
    .o_gt(c_i_n2_comp_i_o_gt),
    .o_lt(c_i_n2_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3824_o = gt[13]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3825_o = lt[13]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3826_o = i_a[12]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3827_o = i_b[12]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n3_comp_i_n3828 = c_i_n3_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n3_comp_i_n3829 = c_i_n3_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n3_comp_i (
    .i_gtprevious(n3824_o),
    .i_ltprevious(n3825_o),
    .i_ai(n3826_o),
    .i_bi(n3827_o),
    .o_gt(c_i_n3_comp_i_o_gt),
    .o_lt(c_i_n3_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3834_o = gt[12]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3835_o = lt[12]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3836_o = i_a[11]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3837_o = i_b[11]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n4_comp_i_n3838 = c_i_n4_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n4_comp_i_n3839 = c_i_n4_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n4_comp_i (
    .i_gtprevious(n3834_o),
    .i_ltprevious(n3835_o),
    .i_ai(n3836_o),
    .i_bi(n3837_o),
    .o_gt(c_i_n4_comp_i_o_gt),
    .o_lt(c_i_n4_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3844_o = gt[11]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3845_o = lt[11]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3846_o = i_a[10]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3847_o = i_b[10]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n5_comp_i_n3848 = c_i_n5_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n5_comp_i_n3849 = c_i_n5_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n5_comp_i (
    .i_gtprevious(n3844_o),
    .i_ltprevious(n3845_o),
    .i_ai(n3846_o),
    .i_bi(n3847_o),
    .o_gt(c_i_n5_comp_i_o_gt),
    .o_lt(c_i_n5_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3854_o = gt[10]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3855_o = lt[10]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3856_o = i_a[9]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3857_o = i_b[9]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n6_comp_i_n3858 = c_i_n6_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n6_comp_i_n3859 = c_i_n6_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n6_comp_i (
    .i_gtprevious(n3854_o),
    .i_ltprevious(n3855_o),
    .i_ai(n3856_o),
    .i_bi(n3857_o),
    .o_gt(c_i_n6_comp_i_o_gt),
    .o_lt(c_i_n6_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3864_o = gt[9]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3865_o = lt[9]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3866_o = i_a[8]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3867_o = i_b[8]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n7_comp_i_n3868 = c_i_n7_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n7_comp_i_n3869 = c_i_n7_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n7_comp_i (
    .i_gtprevious(n3864_o),
    .i_ltprevious(n3865_o),
    .i_ai(n3866_o),
    .i_bi(n3867_o),
    .o_gt(c_i_n7_comp_i_o_gt),
    .o_lt(c_i_n7_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3874_o = gt[8]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3875_o = lt[8]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3876_o = i_a[7]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3877_o = i_b[7]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n8_comp_i_n3878 = c_i_n8_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n8_comp_i_n3879 = c_i_n8_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n8_comp_i (
    .i_gtprevious(n3874_o),
    .i_ltprevious(n3875_o),
    .i_ai(n3876_o),
    .i_bi(n3877_o),
    .o_gt(c_i_n8_comp_i_o_gt),
    .o_lt(c_i_n8_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3884_o = gt[7]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3885_o = lt[7]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3886_o = i_a[6]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3887_o = i_b[6]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n9_comp_i_n3888 = c_i_n9_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n9_comp_i_n3889 = c_i_n9_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n9_comp_i (
    .i_gtprevious(n3884_o),
    .i_ltprevious(n3885_o),
    .i_ai(n3886_o),
    .i_bi(n3887_o),
    .o_gt(c_i_n9_comp_i_o_gt),
    .o_lt(c_i_n9_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3894_o = gt[6]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3895_o = lt[6]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3896_o = i_a[5]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3897_o = i_b[5]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n10_comp_i_n3898 = c_i_n10_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n10_comp_i_n3899 = c_i_n10_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n10_comp_i (
    .i_gtprevious(n3894_o),
    .i_ltprevious(n3895_o),
    .i_ai(n3896_o),
    .i_bi(n3897_o),
    .o_gt(c_i_n10_comp_i_o_gt),
    .o_lt(c_i_n10_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3904_o = gt[5]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3905_o = lt[5]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3906_o = i_a[4]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3907_o = i_b[4]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n11_comp_i_n3908 = c_i_n11_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n11_comp_i_n3909 = c_i_n11_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n11_comp_i (
    .i_gtprevious(n3904_o),
    .i_ltprevious(n3905_o),
    .i_ai(n3906_o),
    .i_bi(n3907_o),
    .o_gt(c_i_n11_comp_i_o_gt),
    .o_lt(c_i_n11_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3914_o = gt[4]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3915_o = lt[4]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3916_o = i_a[3]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3917_o = i_b[3]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n12_comp_i_n3918 = c_i_n12_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n12_comp_i_n3919 = c_i_n12_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n12_comp_i (
    .i_gtprevious(n3914_o),
    .i_ltprevious(n3915_o),
    .i_ai(n3916_o),
    .i_bi(n3917_o),
    .o_gt(c_i_n12_comp_i_o_gt),
    .o_lt(c_i_n12_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3924_o = gt[3]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3925_o = lt[3]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3926_o = i_a[2]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3927_o = i_b[2]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n13_comp_i_n3928 = c_i_n13_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n13_comp_i_n3929 = c_i_n13_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n13_comp_i (
    .i_gtprevious(n3924_o),
    .i_ltprevious(n3925_o),
    .i_ai(n3926_o),
    .i_bi(n3927_o),
    .o_gt(c_i_n13_comp_i_o_gt),
    .o_lt(c_i_n13_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3934_o = gt[2]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3935_o = lt[2]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3936_o = i_a[1]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3937_o = i_b[1]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n14_comp_i_n3938 = c_i_n14_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n14_comp_i_n3939 = c_i_n14_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n14_comp_i (
    .i_gtprevious(n3934_o),
    .i_ltprevious(n3935_o),
    .i_ai(n3936_o),
    .i_bi(n3937_o),
    .o_gt(c_i_n14_comp_i_o_gt),
    .o_lt(c_i_n14_comp_i_o_lt));
  /* ./components/comparator_nbit.vhdl:37:25  */
  assign n3944_o = gt[1]; // extract
  /* ./components/comparator_nbit.vhdl:38:25  */
  assign n3945_o = lt[1]; // extract
  /* ./components/comparator_nbit.vhdl:39:18  */
  assign n3946_o = i_a[0]; // extract
  /* ./components/comparator_nbit.vhdl:40:18  */
  assign n3947_o = i_b[0]; // extract
  /* ./components/comparator_nbit.vhdl:41:15  */
  assign c_i_n15_comp_i_n3948 = c_i_n15_comp_i_o_gt; // (signal)
  /* ./components/comparator_nbit.vhdl:42:15  */
  assign c_i_n15_comp_i_n3949 = c_i_n15_comp_i_o_lt; // (signal)
  /* ./components/comparator_nbit.vhdl:35:3  */
  onebitcomparator c_i_n15_comp_i (
    .i_gtprevious(n3944_o),
    .i_ltprevious(n3945_o),
    .i_ai(n3946_o),
    .i_bi(n3947_o),
    .o_gt(c_i_n15_comp_i_o_gt),
    .o_lt(c_i_n15_comp_i_o_lt));
  assign n3954_o = {1'b0, c_i_n1_comp_i_n3808, c_i_n2_comp_i_n3818, c_i_n3_comp_i_n3828, c_i_n4_comp_i_n3838, c_i_n5_comp_i_n3848, c_i_n6_comp_i_n3858, c_i_n7_comp_i_n3868, c_i_n8_comp_i_n3878, c_i_n9_comp_i_n3888, c_i_n10_comp_i_n3898, c_i_n11_comp_i_n3908, c_i_n12_comp_i_n3918, c_i_n13_comp_i_n3928, c_i_n14_comp_i_n3938, c_i_n15_comp_i_n3948};
  assign n3955_o = {1'b0, c_i_n1_comp_i_n3809, c_i_n2_comp_i_n3819, c_i_n3_comp_i_n3829, c_i_n4_comp_i_n3839, c_i_n5_comp_i_n3849, c_i_n6_comp_i_n3859, c_i_n7_comp_i_n3869, c_i_n8_comp_i_n3879, c_i_n9_comp_i_n3889, c_i_n10_comp_i_n3899, c_i_n11_comp_i_n3909, c_i_n12_comp_i_n3919, c_i_n13_comp_i_n3929, c_i_n14_comp_i_n3939, c_i_n15_comp_i_n3949};
endmodule

module binarycounter_nbit_15
  (input  i_clock,
   input  i_enable,
   input  i_resetlow,
   output [14:0] o_count);
  reg [14:0] int_count;
  reg [14:0] int_t;
  wire n3544_o;
  wire n3545_o;
  wire n3546_o;
  wire n3547_o;
  wire n3548_o;
  wire n3549_o;
  wire n3550_o;
  wire n3551_o;
  wire n3552_o;
  wire n3553_o;
  wire n3554_o;
  wire n3555_o;
  wire n3556_o;
  wire n3557_o;
  wire n3558_o;
  wire n3559_o;
  wire n3560_o;
  wire n3561_o;
  wire n3562_o;
  wire n3563_o;
  wire n3564_o;
  wire n3565_o;
  wire n3566_o;
  wire n3567_o;
  wire n3568_o;
  wire n3569_o;
  wire n3570_o;
  wire n3571_o;
  wire n3572_o;
  wire n3573_o;
  wire n3574_o;
  wire n3575_o;
  wire n3576_o;
  wire n3577_o;
  wire n3578_o;
  wire n3579_o;
  wire n3580_o;
  wire n3581_o;
  wire n3582_o;
  wire n3583_o;
  wire n3584_o;
  wire n3585_o;
  wire n3586_o;
  wire n3587_o;
  wire n3588_o;
  wire n3589_o;
  wire n3590_o;
  wire n3591_o;
  wire n3592_o;
  wire n3593_o;
  wire n3594_o;
  wire n3595_o;
  wire n3596_o;
  wire n3597_o;
  wire n3598_o;
  wire n3599_o;
  wire n3600_o;
  wire n3601_o;
  wire n3602_o;
  wire n3603_o;
  wire n3604_o;
  wire n3605_o;
  wire n3606_o;
  wire n3607_o;
  wire n3608_o;
  wire n3609_o;
  wire n3610_o;
  wire n3611_o;
  wire n3612_o;
  wire n3613_o;
  wire n3614_o;
  wire n3615_o;
  wire n3616_o;
  wire n3617_o;
  wire n3618_o;
  wire n3619_o;
  wire n3620_o;
  wire n3621_o;
  wire n3622_o;
  wire n3623_o;
  wire n3624_o;
  wire n3625_o;
  wire n3626_o;
  wire n3627_o;
  wire n3628_o;
  wire n3629_o;
  wire n3630_o;
  wire n3631_o;
  wire n3632_o;
  wire n3633_o;
  wire n3634_o;
  wire n3635_o;
  wire n3636_o;
  wire n3637_o;
  wire n3638_o;
  wire n3639_o;
  wire n3640_o;
  wire n3641_o;
  wire n3642_o;
  wire n3643_o;
  wire n3644_o;
  wire n3645_o;
  wire n3646_o;
  wire n3647_o;
  wire n3648_o;
  wire n3649_o;
  wire n3650_o;
  wire n3651_o;
  wire n3652_o;
  wire n3653_o;
  wire n3654_o;
  wire n3655_o;
  wire n3656_o;
  wire n3657_o;
  wire n3658_o;
  wire n3659_o;
  wire n3660_o;
  wire n3661_o;
  wire n3662_o;
  wire n3663_o;
  wire n3664_o;
  wire n3665_o;
  wire n3666_o;
  wire n3667_o;
  wire n3668_o;
  wire n3669_o;
  wire n3670_o;
  wire n3671_o;
  wire n3672_o;
  wire bits_n1_bit_n3673;
  wire bits_n1_bit_o_q;
  wire bits_n1_bit_o_qbar;
  wire n3678_o;
  wire n3679_o;
  wire n3680_o;
  wire bits_n2_bit_n3681;
  wire bits_n2_bit_o_q;
  wire bits_n2_bit_o_qbar;
  wire n3686_o;
  wire n3687_o;
  wire n3688_o;
  wire bits_n3_bit_n3689;
  wire bits_n3_bit_o_q;
  wire bits_n3_bit_o_qbar;
  wire n3694_o;
  wire n3695_o;
  wire n3696_o;
  wire bits_n4_bit_n3697;
  wire bits_n4_bit_o_q;
  wire bits_n4_bit_o_qbar;
  wire n3702_o;
  wire n3703_o;
  wire n3704_o;
  wire bits_n5_bit_n3705;
  wire bits_n5_bit_o_q;
  wire bits_n5_bit_o_qbar;
  wire n3710_o;
  wire n3711_o;
  wire n3712_o;
  wire bits_n6_bit_n3713;
  wire bits_n6_bit_o_q;
  wire bits_n6_bit_o_qbar;
  wire n3718_o;
  wire n3719_o;
  wire n3720_o;
  wire bits_n7_bit_n3721;
  wire bits_n7_bit_o_q;
  wire bits_n7_bit_o_qbar;
  wire n3726_o;
  wire n3727_o;
  wire n3728_o;
  wire bits_n8_bit_n3729;
  wire bits_n8_bit_o_q;
  wire bits_n8_bit_o_qbar;
  wire n3734_o;
  wire n3735_o;
  wire n3736_o;
  wire bits_n9_bit_n3737;
  wire bits_n9_bit_o_q;
  wire bits_n9_bit_o_qbar;
  wire n3742_o;
  wire n3743_o;
  wire n3744_o;
  wire bits_n10_bit_n3745;
  wire bits_n10_bit_o_q;
  wire bits_n10_bit_o_qbar;
  wire n3750_o;
  wire n3751_o;
  wire n3752_o;
  wire bits_n11_bit_n3753;
  wire bits_n11_bit_o_q;
  wire bits_n11_bit_o_qbar;
  wire n3758_o;
  wire n3759_o;
  wire n3760_o;
  wire bits_n12_bit_n3761;
  wire bits_n12_bit_o_q;
  wire bits_n12_bit_o_qbar;
  wire n3766_o;
  wire n3767_o;
  wire n3768_o;
  wire bits_n13_bit_n3769;
  wire bits_n13_bit_o_q;
  wire bits_n13_bit_o_qbar;
  wire n3774_o;
  wire n3775_o;
  wire n3776_o;
  wire bits_n14_bit_n3777;
  wire bits_n14_bit_o_q;
  wire bits_n14_bit_o_qbar;
  wire n3782_o;
  wire n3783_o;
  wire n3784_o;
  wire bits_n15_bit_n3785;
  wire bits_n15_bit_o_q;
  wire bits_n15_bit_o_qbar;
  wire [14:0] n3790_o;
  wire [14:0] n3791_o;
  wire [14:0] n3792_o;
  assign o_count = n3792_o; //(module output)
  /* ./components/binaryCounter_nbit.vhdl:24:10  */
  always @*
    int_count = n3790_o; // (isignal)
  initial
    int_count = 15'b000000000000000;
  /* ./components/binaryCounter_nbit.vhdl:25:10  */
  always @*
    int_t = n3791_o; // (isignal)
  initial
    int_t = 15'b000000000000000;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3544_o = int_count[13]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3545_o = int_t[13]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3546_o = n3544_o & n3545_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3547_o = n3546_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3548_o = n3547_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3549_o = int_count[14]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3550_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3551_o = n3549_o & n3550_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3552_o = n3548_o | n3551_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3553_o = int_count[12]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3554_o = int_t[12]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3555_o = n3553_o & n3554_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3556_o = n3555_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3557_o = n3556_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3558_o = int_count[13]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3559_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3560_o = n3558_o & n3559_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3561_o = n3557_o | n3560_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3562_o = int_count[11]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3563_o = int_t[11]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3564_o = n3562_o & n3563_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3565_o = n3564_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3566_o = n3565_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3567_o = int_count[12]; // extract
  /* ./components/binaryCounter_nbit.vhdl:34:26  */
  assign n3568_o = ~i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:34:22  */
  assign n3569_o = n3567_o & n3568_o;
  /* ./components/binaryCounter_nbit.vhdl:34:5  */
  assign n3570_o = n3566_o | n3569_o;
  /* ./components/binaryCounter_nbit.vhdl:33:15  */
  assign n3571_o = int_count[10]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:30  */
  assign n3572_o = int_t[10]; // extract
  /* ./components/binaryCounter_nbit.vhdl:33:21  */
  assign n3573_o = n3571_o & n3572_o;
  /* ./components/binaryCounter_nbit.vhdl:33:36  */
  assign n3574_o = n3573_o & i_resetlow;
  /* ./components/binaryCounter_nbit.vhdl:33:51  */
  assign n3575_o = n3574_o & i_enable;
  /* ./components/binaryCounter_nbit.vhdl:34:18  */
  assign n3576_o = int_count[11]; // extract
  /* 