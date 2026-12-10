module nmea2num (
        ap_clk,
        ap_rst,
        uart_in_V_V_dout,
        uart_in_V_V_empty_n,
        uart_in_V_V_read,
        time_out_V,
        time_out_vld,
        osc_is_ok
)/*synthesis syn_black_box*/;
input   ap_clk;
input   ap_rst;
input  [7:0] uart_in_V_V_dout;
input   uart_in_V_V_empty_n;
output   uart_in_V_V_read;
output  [31:0] time_out_V;
output   time_out_vld;
output   osc_is_ok;
endmodule

