
//=======================================================
// Deena Qannan 11/2/2026
//=======================================================

module 8BitALU(

	//////////// SEG7 //////////
	output		     [7:0]		HEX0,
	output		     [7:0]		HEX1,
	output		     [7:0]		HEX2,
	output		     [7:0]		HEX3,
	output		     [7:0]		HEX4,
	output		     [7:0]		HEX5,

	//////////// KEY //////////
	input 		     [1:0]		KEY,

	//////////// LED //////////
	output		     [9:0]		LEDR,

	//////////// SW //////////
	input 		     [9:0]		SW
);



//=======================================================
//  REG/WIRE declarations
//=======================================================

reg [7:0] a,b,result;
reg[1:0] ALUC;
reg sub;
wire N, Z, V, C, LogicOp;
reg [7:0] sum;

wire carry;
wire [8:0] extended_sum;



//=======================================================
//  Structural coding
//=======================================================
 
always @(*) begin
	ALUC = SW[9:8]; // capture ALU controls from two switches
		if (KEY[1]==0)
				a = SW[7:0]; // if left most key pressed, capture first operand If
				
		if (KEY[0]==0)
				b = SW[7:0];	// if next key pressed, capture second operand
		
end


	
Seg7 digit5(a[7:4], HEX5); // display MSD of a – MSD = Most Significant Digit
Seg7 digit4(a[3:0], HEX4); // display LSD of a – LSD = Least Significant Digit
Seg7 digit3(b[7:4], HEX3); // display MSD of b
Seg7 digit2(b[3:0], HEX2); // display LSD of b

always @(*) begin
	sub = ~ALUC[1] & ALUC[0];
	sum = a + (sub ? ~b : b) + sub;
end

assign extended_sum = {1'b0, a} + {1'b0, (sub ? ~b : b)} + sub;

assign carry = extended_sum[8];


always @(*) begin
	case(ALUC) // what are the ALU control bits choosing?
		2'b00: result = sum; // ADD
		2'b01: result = sum; // SUB (handled above)
		2'b10: result = a & b; // AND
		2'b11: result = a | b; // OR
	default:result =8'b0;
	endcase
end

	
assign LogicOp = ALUC[1];
assign N = result[7];
assign Z = ~(|result);
assign V = ~LogicOp & (a[7] ^ result[7]) & ~(a[7] ^ b[7] ^ sub);
	
	
Seg7 digit1(result[7:4], HEX1); // display MSD of result
Seg7 digit0(result[3:0], HEX0); // display LSD of result

assign LEDR[3] = N;
assign LEDR[2] = Z;
assign LEDR[1] = V;
assign LEDR[0] = C;
assign C = ~LogicOp & carry;

assign LEDR[9:8] = ALUC;
assign LEDR[7:4] = 4'b0000;

endmodule



module Seg7(input [3:0] x,output reg [7:0] HEX);
always @(*) begin
	case (x)
		4'h0: HEX = 8'b11000000;
		4'h1: HEX = 8'b11111001;
		4'h2: HEX = 8'b10100100;
		4'h3: HEX = 8'b10110000;
		4'h4: HEX = 8'b10011001;
		4'h5: HEX = 8'b10010010;
		4'h6: HEX = 8'b10000010;
		4'h7: HEX = 8'B11111000;
		4'h8: HEX = 8'b10000000;
		4'h9: HEX = 8'b10010000;
		4'hA: HEX = 8'b10001000;
		4'hB: HEX = 8'b10000011;
		4'hC: HEX = 8'b11000110;
		4'hD: HEX = 8'b10100001;
		4'hE: HEX = 8'b10000110;
		4'hF: HEX = 8'b10001110;
		default: HEX = 8'b11111111;
		endcase
	end
	
	
	
endmodule
