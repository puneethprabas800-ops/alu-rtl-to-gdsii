module exp_cmp (a, b, op, result);
  input  [31:0] a;
  input  [31:0] b;
  input         op;
  output reg [31:0] result;
  always @(*) begin
    if (op) result = (a < b) ? 32'd1 : 32'd0;
    else    result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
  end
endmodule
