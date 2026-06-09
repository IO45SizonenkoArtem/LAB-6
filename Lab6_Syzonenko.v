// Lab6_Syzonenko.v
`timescale 1 ns/1 ps

module bitsum (A, B, S, Cin, Cout);
    input A, B, Cin;
    output S, Cout;
    wire c1, c2, Res;

    xor(Res, A, B);
    and(c1, A, B);
    xor(S, Cin, Res);
    and(c2, Cin, Res);
    or(Cout, c1, c2);
endmodule

module my_sum_6bit (Ain, Bin, Ci, Sout, Co);
    input [5:0] Ain, Bin;
    input Ci;
    output [5:0] Sout;
    output Co;
    wire [5:0] C;

    bitsum sum0(Ain[0], Bin[0], Sout[0], Ci,   C[0]);
    bitsum sum1(Ain[1], Bin[1], Sout[1], C[0], C[1]);
    bitsum sum2(Ain[2], Bin[2], Sout[2], C[1], C[2]);
    bitsum sum3(Ain[3], Bin[3], Sout[3], C[2], C[3]);
    bitsum sum4(Ain[4], Bin[4], Sout[4], C[3], C[4]);
    bitsum sum5(Ain[5], Bin[5], Sout[5], C[4], C[5]);

    assign Co = C[5];
endmodule


module ref_sum_6bit (Ain, Bin, Ci, Sout, Co);
    input [5:0] Ain, Bin;
    input Ci;
    output [5:0] Sout;
    output Co;
    
    wire [6:0] S; 

    assign S = Ain + Bin + Ci;
    assign Sout = S[5:0];
    assign Co = S[6];
endmodule

module test_sum_6bit;
    reg [5:0] Ain_r, Bin_r;
    reg Ci_r;

    wire [5:0] res_my, res_ref;
    wire cm, cr;

    my_sum_6bit my_block (Ain_r, Bin_r, Ci_r, res_my, cm);
    
    ref_sum_6bit ref_block (Ain_r, Bin_r, Ci_r, res_ref, cr);

    initial begin
        $display("\t\t Time \t Ain \t Bin \t Ci \t res_my \t cm \t res_ref \t cr");
        $monitor("%d \t %d \t %d \t %b \t %d \t\t %b \t %d \t\t %b", $time, Ain_r, Bin_r, Ci_r, res_my, cm, res_ref, cr);

        
        Ain_r = 6'd15; Bin_r = 6'd10; Ci_r = 0;   
        #50 Ain_r = 6'd25; Bin_r = 6'd30; Ci_r = 1; 
        #50 Ain_r = 6'd63; Bin_r = 6'd1;  Ci_r = 0; 
        #50 Ain_r = 6'd40; Bin_r = 6'd20; Ci_r = 1; 
        #50 Ain_r = 6'd0;  Bin_r = 6'd0;  Ci_r = 0;
        #50 $finish; 
    end
endmodule
