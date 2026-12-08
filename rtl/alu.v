module alu (a, b, op, result);
  input      [31:0] a;       // first operand
  input      [31:0] b;       // second operand (shift amount uses b[4:0])
  input      [3:0]  op;      // operation select
  output reg [31:0] result;  // answer

  always @(*) begin
    case (op)
      4'b0000: result = a + b;                                     // add
      4'b0001: result = a - b;                                     // sub
      4'b0011: result = a << b[4:0];                               // sll
      4'b0100: result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0; // slt
      4'b0101: result = (a < b) ? 32'd1 : 32'd0;                   // sltu
      4'b0110: result = a ^ b;                                     // xor
      4'b0111: result = a >> b[4:0];                               // srl
      4'b1000: result = $signed(a) >>> b[4:0];                     // sra
      4'b1001: result = a | b;                                     // or
      4'b1010: result = a & b;                                     // and
      default: result = 32'd0;
    endcase
  end
endmodule
