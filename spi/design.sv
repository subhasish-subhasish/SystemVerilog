`timescale 1ns/1ps
module spi_master #(
    parameter CLK_DIV_WIDTH = 8
)(
    input  wire        clk,
    input  wire        rst_n,
    
    // SPI Interface
    output logic       spi_sck,
    output logic       spi_mosi,
    input  wire       spi_miso,
    output logic       spi_cs_n,
    
    // Control Interface
    input  wire        start,
    input  wire [7:0]  data_in,
    output logic [7:0] data_out,
    output logic       done,
    
    // Clock Divider
    input  wire [CLK_DIV_WIDTH-1:0] clk_div
);

    typedef enum logic [1:0] {
        IDLE,
        TRANSFER,
        COMPLETE
    } state_t;

    state_t CS, NS;

    logic [CLK_DIV_WIDTH-1:0] clk_div_counter;
    logic                      sck_toggle;
    logic [2:0]                bit_counter;
    logic [7:0]                shift_reg;

    // State Transition
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            CS <= IDLE;
        else
            CS <= NS;
    end

    // Next State Logic
    always_comb begin
        NS = CS;
        case (CS)
            IDLE: begin
                if (start)
                    NS = TRANSFER;
            end
            TRANSFER: begin
                if (bit_counter == 7)
                    NS = COMPLETE;
            end
            COMPLETE: begin
                NS = IDLE;
            end
        endcase
    end

    //outputs and internal logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            spi_sck         <= 1'b0;
            spi_mosi        <= 1'b0;
            spi_cs_n       <= 1'b1;
            clk_div_counter <= {CLK_DIV_WIDTH{1'b0}};
            sck_toggle      <= 1'b0;
            bit_counter     <= 3'd0;
            shift_reg       <= 8'd0;
            data_out        <= 8'd0;
            done            <= 1'b0;
        end else begin
            case (CS)
                IDLE: begin
                    spi_cs_n <= 1'b1;
                    done     <= 1'b0;
                    if (start) begin
                        spi_cs_n       <= 1'b0;
                        shift_reg      <= data_in;
                        bit_counter    <= 3'd0;
                        clk_div_counter <= {CLK_DIV_WIDTH{1'b0}};
                    end
                end
                TRANSFER: begin
                    // Clock Divider Logic
                    if (clk_div_counter == clk_div) begin
                        clk_div_counter <= {CLK_DIV_WIDTH{1'b0}};
                        sck_toggle      <= ~sck_toggle;
                        
                        if (sck_toggle) begin
                            // Rising edge of SCK
                            spi_sck <= 1'b1;
                            spi_mosi <= shift_reg[7];
                        end else begin
                            // Falling edge of SCK
                            spi_sck <= 1'b0;
                            shift_reg <= {shift_reg[6:0], spi_miso};
                            bit_counter <= bit_counter + 1;
                        end
                    end else begin
                        clk_div_counter <= clk_div_counter + 1;
                    end
                end
                COMPLETE: begin
                    spi_cs_n <= 1'b1;
                    data_out <= shift_reg;
                    done     <= 1'b1;
                end
            endcase
        end 

endmodule