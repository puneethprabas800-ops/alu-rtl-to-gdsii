module exp_sll (a, b, result);
  input  [31:0] a;
  input  [31:0] b;
  output reg [31:0] result;
  always @(*) begin
    result = a << b[4:0];
  end
endmodule
