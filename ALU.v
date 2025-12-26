//i have made 4 stages for this project to reduce slack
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
reg [31:0]A_s2,B_s2;
reg [3:0]op_s2;
reg [63:0]result_s2;

always @(posedge clk) begin
A_s2<=A_s1;
B_s2<=B_s1;
op_s2<=op_s1;

case(op_s1)
4'b0000: result_s2 <= A_s1 + B_s1;  // ADD
4'b0001: result_s2 <= A_s1 - B_s1;  // SUB
4'b0100: result_s2 <= A_s1 & B_s1;  // AND
4'b0101: result_s2 <= A_s1 | B_s1;  // OR
4'b0110: result_s2 <= A_s1 ^ B_s1;  // XOR
4'b0111: result_s2 <= ~A_s1;        // NOT
4'b1000: result_s2 <= A_s1 << 1;    // LSHIFT
4'b1001: result_s2 <= A_s1 >> 1;    // RSHIFT
default: result_s2 <= 64'd0;
endcase
end

//s tage 3:heavy operation 
reg [3:0]op_s3;
reg [63:0]result_s3;
always @(posedge clk) begin
op_s3<=op_s2;
result_s3<=result_s2;

case(op_s2)
4'b0010: begin // Multiplication
result_s3<= A_s2 * B_s2;
end
4'b0011: begin // Division
if (B_s2 != 0) result_s3<= A_s2/ B_s2;
else result_s3<=64'b0;
end
endcase
end

//stage 4: output stage
always @(posedge clk) begin
result<=result_s3;
end
assign carry=result[32];

endmodule
