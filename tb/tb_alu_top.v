module tb_alu_top;
  reg         clk;
  reg  [31:0] a;
  reg  [31:0] b;
  reg  [3:0]  op;
  wire [31:0] result;

  alu_top uut (.clk(clk), .a(a), .b(b), .op(op), .result(result));

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("tb_alu_top.vcd");
    $dumpvars(0, tb_alu_top);
    a = 32'd0; b = 32'd0; op = 4'd0;
    repeat (3) @(posedge clk);

    a = 32'h00000005; b = 32'h00000007; op = 4'd0;   // add   -> 0x0000000C (ends t=55)
    repeat (3) @(posedge clk);

    a = 32'h00000003; b = 32'h00000005; op = 4'd1;   // sub   -> 0xFFFFFFFE (ends t=85)
    repeat (3) @(posedge clk);

    a = 32'h80000000; b = 32'h00000004; op = 4'd8;   // sra   -> 0xF8000000 (ends t=115)
    repeat (3) @(posedge clk);

    a = 32'h00000001; b = 32'h0000001F; op = 4'd3;   // sll   -> 0x80000000 (ends t=145)
    repeat (3) @(posedge clk);

    a = 32'hFFFFFFFF; b = 32'h00000001; op = 4'd4;   // slt   -> 0x00000001 (ends t=175)
    repeat (3) @(posedge clk);

    a = 32'hFFFFFFFF; b = 32'h00000001; op = 4'd5;   // sltu  -> 0x00000000 (ends t=205)
    repeat (3) @(posedge clk);

    a = 32'hF0F0F0F0; b = 32'hFF00FF00; op = 4'd6;   // xor   -> 0x0FF00FF0 (ends t=235)
    repeat (3) @(posedge clk);

    a = 32'h80000000; b = 32'h0000001F; op = 4'd7;   // srl   -> 0x00000001 (ends t=265)
    repeat (3) @(posedge clk);

    a = 32'hF0F0F0F0; b = 32'h0F0F0F0F; op = 4'd9;   // or    -> 0xFFFFFFFF (ends t=295)
    repeat (3) @(posedge clk);

    a = 32'hF0F0F0F0; b = 32'hFF00FF00; op = 4'd10;  // and   -> 0xF000F000 (ends t=325)
    repeat (3) @(posedge clk);

    a = 32'h12345678; b = 32'h9ABCDEF0; op = 4'd11;  // default -> 0x00000000 (ends t=355)
    repeat (3) @(posedge clk);

    $finish;
  end
endmodule
