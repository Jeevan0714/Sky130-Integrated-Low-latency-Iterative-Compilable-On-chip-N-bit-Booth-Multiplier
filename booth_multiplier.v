module booth_multiplier #(parameter WIDTH = 8) (
    input wire clk,
    input wire rst,
    input wire start,
    input wire signed [WIDTH-1:0] multiplicand,
    input wire signed [WIDTH-1:0] multiplier,
    output reg signed [(2*WIDTH)-1:0] product,
    output reg done
);

    // FSM State Definitions
    localparam IDLE = 2'b00;
    localparam CALC = 2'b01;
    localparam DONE = 2'b10;

    reg [1:0] state;
    reg [WIDTH-1:0] A_reg, M_reg, Q_reg;
    reg Q_minus_1;
    reg [$clog2(WIDTH):0] count;

    // Combinational logic for Add/Subtract based on Booth's rules
    wire [WIDTH-1:0] add_sub_result;
    
    assign add_sub_result = ( {Q_reg[0], Q_minus_1} == 2'b01 ) ? (A_reg + M_reg) :
                            ( {Q_reg[0], Q_minus_1} == 2'b10 ) ? (A_reg - M_reg) : A_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            A_reg <= 0;
            M_reg <= 0;
            Q_reg <= 0;
            Q_minus_1 <= 0;
            count <= 0;
            product <= 0;
            done <= 0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0;
                    if (start) begin
                        M_reg <= multiplicand;
                        Q_reg <= multiplier;
                        A_reg <= {WIDTH{1'b0}}; // Clear Accumulator
                        Q_minus_1 <= 1'b0;      // Clear Q-1 bit
                        count <= WIDTH;         // Load loop counter
                        state <= CALC;
                    end
                end

                CALC: begin
                    if (count > 0) begin
                        // Arithmetic Right Shift (ARS) of {A, Q, Q_minus_1}
                        Q_minus_1 <= Q_reg[0];
                        Q_reg <= {add_sub_result[0], Q_reg[WIDTH-1:1]};
                        
                        // Shift A and preserve the sign bit (Sign Extension)
                        A_reg <= {add_sub_result[WIDTH-1], add_sub_result[WIDTH-1:1]}; 
                        
                        count <= count - 1;
                    end else begin
                        state <= DONE;
                    end
                end

                DONE: begin
                    // Concatenate Accumulator and Q register for final product
                    product <= {A_reg, Q_reg};
                    done <= 1;
                    state <= IDLE;
                end
                
                default: state <= IDLE;
            endcase
        end
    end
endmodule