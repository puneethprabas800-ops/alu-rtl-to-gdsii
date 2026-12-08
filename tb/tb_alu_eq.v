module tb_alu_eq;
  reg  [31:0] a;
  reg  [31:0] b;
  reg  [3:0]  op;
  wire [31:0] r_old;
  wire [31:0] r_new;
  integer     i;
  integer     errors;

  alu        u_old (.a(a), .b(b), .op(op), .result(r_old));
  alu_shared u_new (.a(a), .b(b), .op(op), .result(r_new));

  initial begin
    errors = 0;
    for (i = 0; i < 200000; i = i + 1) begin
      a  = $urandom;
      b  = $urandom;
      op = $urandom;
      case ($urandom % 5)
        0:       a = 32'h80000000;
        1:       a = 32'h7fffffff;
        2:       a = 32'hffffffff;
        default: a = a;
      endcase
      case ($urandom % 5)
        0:       b = 32'h80000000;
        1:       b = 32'h00000001;
        2:       b = 32'hffffffff;
        default: b = b;
      endcase
      if (i % 7 == 0) b = a;
      #1;
      if (r_old !== r_new) begin
        errors = errors + 1;
        if (errors < 6) $display("MISMATCH op=%0d a=%h b=%h old=%h new=%h", op, a, b, r_old, r_new);
      end
    end
    $display("EQUIV done, %0d mismatches in 200000 vectors", errors);
    $finish;
  end
endmodule
