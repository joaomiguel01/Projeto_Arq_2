/*
 * Grupo: João Miguel, Alícia Maria, Silas Silva, Hector
 * Disciplina: Arquitetura e Organização de Computadores - 2026.2
 * Atividade: Projeto 02 (2ª VA) - Implementação de MIPS em Verilog
 * Arquivo: testbench.v
 * Descrição: Testbench adaptado para instruction_2.list
 */

`timescale 1ns/1ps

module testbench;

    reg clk;
    reg rst;

    wire [31:0] pc_out;
    wire [31:0] ula_out;
    wire [31:0] dmem_out;

    // Instância do processador MIPS (DUT)
    mips DUT (
        .clk(clk),
        .rst(rst),
        .pc_out(pc_out),
        .ula_out(ula_out),
        .dmem_out(dmem_out)
    );

    // Clock de 10ns (borda de subida a cada 10ns)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    integer ciclos;

    initial begin
        $dumpfile("ondas.vcd");
        $dumpvars(0, testbench);

        $display("===================================================================================");
        $display(" Ciclo |  Tempo |    PC    | Instrucao (Hex) | Saida ULA (Hex) | Saida DMEM (Hex)");
        $display("===================================================================================");

        // Reset inicial antes da primeira borda de subida
        rst = 1'b1;
        #3;
        rst = 1'b0;

        // Roda até alcançar o label exit (PC = 64 * 4 = 256 = 32'h00000100) ou estourar 200 ciclos
        ciclos = 0;
        while (ciclos < 200 && pc_out !== 32'h00000100) begin
            @(negedge clk);
            ciclos = ciclos + 1;
            $display("  %3d  | %5t  | %h |    %h    |    %h    |     %h",
                     ciclos, $time, pc_out, DUT.instr, ula_out, dmem_out);
        end

        $display("===================================================================================");
        $display("Resumo ao final da simulacao (PC = %h, ciclos = %0d):", pc_out, ciclos);
        $display("$t0 (R8)  = %h (Esperado: fffffffc - apos jump/jal)", DUT.REGFILE_inst.registers[8]);
        $display("$t2 (R10) = %h (Esperado: 00000028 - 40 no teste 1)",  DUT.REGFILE_inst.registers[10]);
        $display("$t3 (R11) = %h (Esperado: 0000001e - 30 no teste 5)",  DUT.REGFILE_inst.registers[11]);
        $display("$t4 (R12) = %h (Esperado: 00000046 - 70 no teste 5)",  DUT.REGFILE_inst.registers[12]);
        $display("$t5 (R13) = %h (Esperado: 0000001b - 27 no teste 1)",  DUT.REGFILE_inst.registers[13]);
        $display("$t6 (R14) = %h (Esperado: ffffffe0 - -32 no teste 1)", DUT.REGFILE_inst.registers[14]);
        $display("$s0 (R16) = %h (Esperado: 0000000a - 10 no teste 5)",  DUT.REGFILE_inst.registers[16]);
        $display("$s1 (R17) = %h (Esperado: 00000014 - 20 no teste 5)",  DUT.REGFILE_inst.registers[17]);
        $display("$t9 (R25) = %h (Esperado: 000fa007 - 1024007)",        DUT.REGFILE_inst.registers[25]);
        $display("$ra (R31) = %h (Esperado: 000000e4 - PC+4 do jal)",   DUT.REGFILE_inst.registers[31]);
        $display("===================================================================================");

        $finish;
    end

endmodule