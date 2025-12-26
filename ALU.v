//i have made 5 stages for this project to reduce slack
module ALU(A,B,clk,Opcode,result,carry);
input clk;
input [31:0]A,B;
input [3:0]Opcode;
output carry;
output reg [63:0]result;

//stage 1: input stage
reg [31:0]A_s1,B_s1;
reg [3:0]op_s1;

always @(posedge clk)begin
A_s1<=A;
B_s1<=B;
op_s1<=Opcode;
end

//stafe 2: small operation stage
reg [31:0]A_s1,B_s1;
reg [3:0]op_s1;
reg [63:0]result_s2;

always @(posedge clk) begin

end

always @(posedge clk) begin
case(Opcode)
4'b0000: begin // Addition
result = A + B;
end

4'b0001: begin // Subtraction
result = A - B;
end

4'b0010: begin // Multiplication
result = A * B;
end

4'b0011: begin // Division
if (B != 0) begin
result = A / B;
end 
else begin
result = 16'hXXXX; 
end
end

4'b0100: begin // AND
result = A & B;
end

4'b0101: begin // OR
result = A | B;
end

4'b0110: begin // XOR
result = A ^ B;
end

4'b0111: begin // NOT A
result = ~A;
end

4'b1000: begin // Left Shift
result = A << 1;
end

4'b1001: begin // Right Shift
result = A >> 1;
end
default: begin
result = 0;
end
endcase
end
assign carry=result[32];

endmodule
