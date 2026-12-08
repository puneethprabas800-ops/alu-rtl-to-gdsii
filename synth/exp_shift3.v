module exp_shift3 (a, b, op, result);
  input  [31:0] a;
  input  [31:0] b;
  input  [1:0]  op;
  output reg [31:0] result;
  always @(*) begin
    case (op)
      2'd0:    result = a << b[4:0];
      2'd1:    result = a >> b[4:0];
      2'd2:    result = $signed(a) >>> b[4:0];
      default: result = 32'd0;
    endcase
  end
endmodule
