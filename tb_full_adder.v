module tb_full_adder;
    reg  a;
    reg  b;
    reg  cin;
    wire sum;
    wire cout;

    integer failed;

    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    task check;
        input exp_sum;
        input exp_cout;
        begin
            #1;
            if (sum !== exp_sum || cout !== exp_cout) begin
                $display("FAIL: a=%b b=%b cin=%b | sum=%b (exp %b) cout=%b (exp %b)",
                    a, b, cin, sum, exp_sum, cout, exp_cout);
                failed = failed + 1;
            end else begin
                $display("PASS: a=%b b=%b cin=%b | sum=%b cout=%b",
                    a, b, cin, sum, cout);
            end
        end
    endtask

    initial begin
        failed = 0;

        a = 0; b = 0; cin = 0; check(0, 0);
        a = 0; b = 0; cin = 1; check(1, 0);
        a = 0; b = 1; cin = 0; check(1, 0);
        a = 0; b = 1; cin = 1; check(0, 1);
        a = 1; b = 0; cin = 0; check(1, 0);
        a = 1; b = 0; cin = 1; check(0, 1);
        a = 1; b = 1; cin = 0; check(0, 1);
        a = 1; b = 1; cin = 1; check(1, 1);

        if (failed == 0)
            $display("PASS: all tests passed");
        else
            $display("FAIL: %0d test(s) failed", failed);

        $finish;
    end

endmodule
