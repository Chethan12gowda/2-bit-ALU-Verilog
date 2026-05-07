

module alu_tb;

reg [1:0] A, B;
reg [2:0] sel;
wire [1:0] Y;

// Instantiate ALU
alu_2bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

initial begin
    $monitor("A=%b B=%b sel=%b Y=%b", A, B, sel, Y);

    A = 2'b01; B = 2'b10;

    sel = 3'b000; #10; // ADD
    sel = 3'b001; #10; // SUB
    sel = 3'b010; #10; // AND
    sel = 3'b011; #10; // OR
    sel = 3'b100; #10; // XOR

    $stop;
end

endmodule