module ALU_tb;
reg [31:0]A,B;
reg clk;
reg [3:0]Opcode;
wire [63:0]result;
wire carry;

ALU dut(A,B,clk,Opcode,result,carry);

initial begin
clk=0;
forever #5 clk=~clk;
end

initial begin
A = 32'd10; B = 32'd5; 
Opcode = 4'b0000; #10;// Test Addition
Opcode = 4'b0001; #10;// Test Subtraction
Opcode = 4'b0100; #10;// Test AND  
Opcode = 4'b0101; #10;// Test OR
Opcode = 4'b1000; #10;// Test Left Shift
#40;
$finish;
end
endmodule
