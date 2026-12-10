module puncturing (
        ap_clk,
        ap_rst,
        input_V_data_V_dout,
        input_V_data_V_empty_n,
        input_V_data_V_read,
        input_V_last_V_dout,
        input_V_last_V_empty_n,
        input_V_last_V_read,
        output_V_data_V_din,
        output_V_data_V_full_n,
        output_V_data_V_write,
        output_V_last_V_din,
        output_V_last_V_full_n,
        output_V_last_V_write,
        packed_data_ext_V_address0,
        packed_data_ext_V_ce0,
        packed_data_ext_V_q0
)/*synthesis syn_black_box*/;
input   ap_clk;
input   ap_rst;
input  [7:0] input_V_data_V_dout;
input   input_V_data_V_empty_n;
output   input_V_data_V_read;
input  [0:0] input_V_last_V_dout;
input   input_V_last_V_empty_n;
output   input_V_last_V_read;
output  [7:0] output_V_data_V_din;
input   output_V_data_V_full_n;
output   output_V_data_V_write;
output  [0:0] output_V_last_V_din;
input   output_V_last_V_full_n;
output   output_V_last_V_write;
output  [9:0] packed_data_ext_V_address0;
output   packed_data_ext_V_ce0;
input  [7:0] packed_data_ext_V_q0;
endmodule

