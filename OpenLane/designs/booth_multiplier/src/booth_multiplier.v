module booth_multiplier #(parameter WIDTH = 8) (
    input wire clk, rst, start,
    input wire signed [WIDTH-1:0] multiplicand, multiplier,
    output reg signed [(2*WIDTH)-1:0] product,
    output reg done
);
    localparam IDLE = 2'b00, CALC = 2'b01, DONE = 2'b10;
    reg [1:0] state;
    reg [WIDTH-1:0] A_reg, M_reg, Q_reg;
    reg Q_minus_1;
    reg [3:0] count;
    wire [WIDTH-1:0] add_sub_result = ({Q_reg[0], Q_minus_1} == 2'b01) ? (A_reg + M_reg) :
                                    ({Q_reg[0], Q_minus_1} == 2'b10) ? (A_reg - M_reg) : A_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin state <= IDLE; done <= 0; end
        else case (state)
            IDLE: if (start) begin M_reg <= multiplicand; Q_reg <= multiplier; A_reg <= 0; Q_minus_1 <= 0; count <= WIDTH; state <= CALC; done <= 0; end
            CALC: if (count > 0) begin Q_minus_1 <= Q_reg[0]; Q_reg <= {add_sub_result[0], Q_reg[WIDTH-1:1]}; A_reg <= {add_sub_result[WIDTH-1], add_sub_result[WIDTH-1:1]}; count <= count - 1; end
                  else state <= DONE;
            DONE: begin product <= {A_reg, Q_reg}; done <= 1; state <= IDLE; end
        endcase
    end
endmodule
