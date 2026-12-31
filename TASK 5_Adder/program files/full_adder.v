module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output carry
);
wire s1,c1,c2;
assign s1= a^b;
assign c1= a&b;
assign sum= s1^cin;
assign c2= s1&cin;
assign carry= c1|c2;
endmodule