module alu_top (clk, a, b, op, result);
  input         clk;
  input  [31:0] a;
  input  [31:0] b;
  input  [3:0]  op;
  output reg [31:0] result;

  reg  [31:0] a_r;
  reg  [31:0] b_r;
  reg  [3:0]  op_r;
  wire [31:0] alu_out;

  alu u_alu (.a(a_r), .b(b_r), .op(op_r), .result(alu_out));

  always @(posedge clk) begin
    a_r    <= a;
    b_r    <= b;
    op_r   <= op;
    result <= alu_out;
  end
endmodule
