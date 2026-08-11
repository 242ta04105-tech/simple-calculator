```verilog
//======================================================
// Simple Calculator using Verilog
// File: calculator.v
// Operations: Addition, Subtraction, Multiplication,
//             Division
//======================================================

module calculator (
    input  [3:0] A,
    input  [3:0] B,
    input  [1:0] OP,
    output reg [7:0] RESULT,
    output reg ERROR
);

    // Operation codes
    // 00 = Addition
    // 01 = Subtraction
    // 10 = Multiplication
    // 11 = Division

    always @(*) begin

        // Default values
        RESULT = 8'b0;
        ERROR  = 1'b0;

        case (OP)

            // Addition
            2'b00: begin
                RESULT = A + B;
            end

            // Subtraction
            2'b01: begin
                RESULT = A - B;
            end

            // Multiplication
            2'b10: begin
                RESULT = A * B;
            end

            // Division
            2'b11: begin
                if (B == 4'b0000) begin
                    RESULT = 8'b0;
                    ERROR  = 1'b1;
                end
                else begin
                    RESULT = A / B;
                end
            end

            default: begin
                RESULT = 8'b0;
                ERROR  = 1'b1;
            end

        endcase
    end

endmodule
```

### Operation table

| `OP` | Operation              |
| ---- | ---------------------- |
| `00` | Addition `A + B`       |
| `01` | Subtraction `A - B`    |
| `10` | Multiplication `A × B` |
| `11` | Division `A / B`       |

`ERROR = 1` when division by zero is attempted.
