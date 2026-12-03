module ALU #( parameter DATA_WIDTH = 8,
                        OUT_WIDTH  = DATA_WIDTH*2,
                        FUN_WIDTH  = 4 
)(
    input                         CLK,
    input                         RST,
    input       [FUN_WIDTH-1:0]   ALU_FUN,
    input                         Enable,
    input       [DATA_WIDTH-1:0]  A,
    input       [DATA_WIDTH-1:0]  B,
    output  reg [OUT_WIDTH-1:0]   ALU_OUT,
    output  reg                   OUT_VALID
);

    reg [OUT_WIDTH-1:0]  ALU_OUT_comb;
    reg                  OUT_VALID_Comb;

    // Sequential logic block
always @ (posedge CLK or negedge RST)
begin
    if (~RST)
        begin
            ALU_OUT <= 'b0;
            OUT_VALID <= 1'b0;
        end
    else
        begin
           ALU_OUT   <= ALU_OUT_comb;      
           OUT_VALID <= OUT_VALID_Comb;
        end
end

// Combinational logic block
always @ (*)
begin
   if (Enable)
   begin
     OUT_VALID_Comb = 1'b1;

     case (ALU_FUN)
        'b0000:
        begin
          ALU_OUT_comb  = A + B; // Addition with carry
        end

        'b0001:
        begin
            ALU_OUT_comb = A - B; // Subtraction
        end

        'b0010:
        begin
            ALU_OUT_comb = A * B; // Multiplication
        end

        'b0011:
        begin
            ALU_OUT_comb = A / B; // Division
        end

        'b0100:
        begin
            ALU_OUT_comb = A & B; // AND operation
        end

        'b0101:
        begin
            ALU_OUT_comb = A | B; // OR operation
        end

        'b0110:
        begin
            ALU_OUT_comb = ~(A & B); // NAND operation
        end

        'b0111:
        begin
            ALU_OUT_comb = ~(A | B); // NOR operation
        end

        'b1000:
        begin
            ALU_OUT_comb = A ^ B; // XOR operation
        end

        'b1001:
        begin
            ALU_OUT_comb = ~(A ^ B); // XNOR operation
        end

        'b1010:
        begin
            ALU_OUT_comb = (A == B); // Equality check
        end

        'b1011:
        begin
            if (A > B)
                ALU_OUT_comb = 'b10; // A > B
            else
                ALU_OUT_comb = 'b0;
        end

        'b1100:
        begin
            if (A < B)
                ALU_OUT_comb = 'b11; // A < B
            else
                ALU_OUT_comb = 'b0;
        end

        'b1101:
        begin
            ALU_OUT_comb = A >> 1; // Logical shift right
        end

        'b1110:
        begin
            ALU_OUT_comb = A << 1; // Logical shift left
        end

        default:
            ALU_OUT_comb = 'b0; // Default output
    endcase
   end
   else 
    begin
        ALU_OUT_comb = 'b0;
        OUT_VALID_Comb   = 1'b0;
    end
end

endmodule
