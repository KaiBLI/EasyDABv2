module dab_prep (
        input_V_dout,
        input_V_empty_n,
        input_V_read,
        output_V_din,
        output_V_full_n,
        output_V_write,
        comb_pat_in_V,
        ap_clk,
        ap_rst
)/*synthesis syn_black_box*/;
input  [8:0] input_V_dout;
input   input_V_empty_n;
output   input_V_read;
output  [32:0] output_V_din;
input   output_V_full_n;
output   output_V_write;
input  [12:0] comb_pat_in_V;
input   ap_clk;
input   ap_rst;
endmodule

