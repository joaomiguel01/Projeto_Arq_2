/*
 * Grupo: João Miguel, Alícia Maria, Silas Silva, Hector
 * Disciplina: Arquitetura e Organização de Computadores - 2026.2
 * Atividade: Projeto 02 (2ª VA) - Implementação de MIPS em Verilog
 * Arquivo: ula_ctrl.v
 * Descrição: Unidade de controle de operações da ULA
 */

// Modulo para controle da ULA
module ula_ctrl(aluOp, func, op);
    // entradas e saidas
    input wire [3:0] aluOp;         // ALUOp vindo da unidade de controle
    input wire [5:0] func;          // 6 bits menos significativos da instrucao
    output reg [3:0] op;            // Operacao para ULA

    always @(*) begin
        case (aluOp)
            4'b0000: op = 4'b0000;  // lw, sw -> soma
            4'b0001: op = 4'b0001;  // beq, bne -> subtracao
            4'b0011: op = 4'b0000;  // addi -> soma
            4'b0100: op = 4'b0110;  // slti -> slt com sinal
            4'b0101: op = 4'b0111;  // sltiu -> sltu sem sinal
            4'b0110: op = 4'b0010;  // andi -> and
            4'b0111: op = 4'b0011;  // ori -> or
            4'b1000: op = 4'b0100;  // xori -> xor
            4'b1001: op = 4'b1011;  // lui -> load upper immediate

            4'b0010: begin          // Instrucoes Tipo-R (decodifica pelo func)
                case (func)
                    6'b000000: op = 4'b1000; // sll
                    6'b000010: op = 4'b1001; // srl
                    6'b000011: op = 4'b1010; // sra
                    6'b000100: op = 4'b1000; // sllv
                    6'b000110: op = 4'b1001; // srlv
                    6'b000111: op = 4'b1010; // srav
                    6'b100000: op = 4'b0000; // add
                    6'b100010: op = 4'b0001; // sub
                    6'b100100: op = 4'b0010; // and
                    6'b100101: op = 4'b0011; // or
                    6'b100110: op = 4'b0100; // xor
                    6'b100111: op = 4'b0101; // nor
                    6'b101010: op = 4'b0110; // slt
                    6'b101011: op = 4'b0111; // sltu
                    default:   op = 4'b0000; // jr ou nao definida
                endcase
            end

            default: op = 4'b0000;  // Evita latches
        endcase
    end
endmodule
