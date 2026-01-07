//////////////BAUD GENERATOR//////////////
module baud_gen #(
    parameter clock_rate = 50_000_000, //25MHz
    parameter baud_rate=115200,
    parameter oversample = 16)(

    input clk,rst,
    output reg tx_tick,
    output reg rx_tick);

 parameter tx_count = clock_rate/(2*baud_rate);
 parameter rx_count = clock_rate/(2*baud_rate*oversample);
 parameter tx_count_width = $clog2(tx_count);
 parameter rx_count_width = $clog2(rx_count);

reg [tx_count_width-1:0]tx_counter;
reg [rx_count_width-1:0]rx_counter;

//////////////----------RX BAUD RATE-----------////////////////
always @(posedge clk)begin
if(rst)begin
    rx_tick <= 0;
    rx_counter <=0;
    end
else if(rx_counter == rx_count-1)begin
    rx_tick <= ~rx_tick;
    rx_counter <= 0;
    end
  else begin
      rx_counter <= rx_counter+1;
      end
end

//////////////----------TX BAUD RATE------------/////////////
always @(posedge clk)begin
if(rst)begin
    tx_tick <= 0;
    tx_counter <=0;
    end
else if(tx_counter == tx_count-1)begin
    tx_tick <= ~tx_tick;
    tx_counter <= 0;
    end
  else begin
      tx_counter <= tx_counter+1;
      end
end

endmodule


