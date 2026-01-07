
////------TOP----------///////
module uart_top #(
        parameter clock_rate =50_000_000,
        parameter baud_rate = 115200,
        parameter rx_oversample =16)(

        input clk,rst,
        input [7:0]tx_data,
        input tx_rdy,
        output RX_done,
        output [7:0]data);

wire rx_clk_tick,tx_clk_tick;
wire tx_rx;

wire tx_dn,tx_actv;

baud_gen BAUD
(.clk(clk),.rst(rst),.tx_tick(tx_clk_tick),.rx_tick(rx_clk_tick));

transmitter TX(.clk(tx_clk_tick),.rst(rst),.data(tx_data),.tx_ready(tx_rdy),.tx_done(tx_dn),.tx_active(tx_actv),.tx_data(tx_rx));

receiver RX(
      .clk(rx_clk_tick),.rst(rst),.rx_data(tx_rx),.rx_done(RX_done),.byte(data));


endmodule
