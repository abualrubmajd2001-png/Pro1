module full_adder (
    a,
    b,
    cin,
    sum,
    cout
);
    input  a;
    input  b;
    input  cin;
    output sum;
    output cout;

    wire sum0;
    wire cout0;
    wire cout1;

    half_adder u0 (
        .a(a),
        .b(b),
        .sum(sum0),
        .cout(cout0)
    );

    half_adder u1 (
        .a(sum0),
        .b(cin),
        .sum(sum),
        .cout(cout1)
    );

    assign cout = cout0 | cout1;

endmodule



