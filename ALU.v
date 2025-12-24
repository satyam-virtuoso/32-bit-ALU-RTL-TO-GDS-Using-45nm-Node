module ALU(A,B,clk,Opcode,result,carry);
input clk;
input [31:0]A,B;
input [3:0]Opcode;
output carry;
output reg [63:0]result;

assign carry=result[32];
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

endmodule
