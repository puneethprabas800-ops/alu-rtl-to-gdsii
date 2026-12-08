module alu_shared (a, b, op, result);
  input      [31:0] a;
  input      [31:0] b;
  input      [3:0]  op;
  output reg [31:0] result;

  reg         sub_en;
  reg  [31:0] bm;
  reg  [32:0] sum33;
  reg         slt_bit;
  reg         sltu_bit;

  reg  [31:0] a_rev;
  reg  [31:0] sh_in;
  reg         fill;
  reg  [32:0] shr33;
  reg  [31:0] shr_rev;
  integer     i;
  integer     j;

  // one adder/subtractor for add, sub, slt, sltu
  always @(*) begin
    sub_en = 1'b0;
    if (op == 4'd1 || op == 4'd4 || op == 4'd5) sub_en = 1'b1;
    if (sub_en) bm = ~b;
    else        bm = b;
    sum33    = {1'b0, a} + {1'b0, bm} + {32'd0, sub_en};
    if (a[31] != b[31]) slt_bit = a[31];
    else                slt_bit = sum33[31];
    sltu_bit = ~sum33[32];
  end

  // one right shifter for sll, srl, sra
  always @(*) begin
    for (i = 0; i < 32; i = i + 1) a_rev[i] = a[31 - i];
    if (op == 4'd3) sh_in = a_rev;
    else            sh_in = a;
    if (op == 4'd8) fill = a[31];
    else            fill = 1'b0;
    shr33 = $signed({fill, sh_in}) >>> b[4:0];
    for (j = 0; j < 32; j = j + 1) shr_rev[j] = shr33[31 - j];
  end

  // output select
  always @(*) begin
    case (op)
      4'b0000: result = sum33[31:0];             // add
      4'b0001: result = sum33[31:0];             // sub
      4'b0011: result = shr_rev;                 // sll
      4'b0100: result = {31'd0, slt_bit};        // slt
      4'b0101: result = {31'd0, sltu_bit};       // sltu
      4'b0110: result = a ^ b;                   // xor
      4'b0111: result = shr33[31:0];             // srl
      4'b1000: result = shr33[31:0];             // sra
      4'b1001: result = a | b;                   // or
      4'b1010: result = a & b;                   // and
      default: result = 32'd0;
    endcase
  end
endmodule
