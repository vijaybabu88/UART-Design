module tb();
reg clk,rst;
reg [7:0]tx_data;
reg tx_rdy;

wire RX_done;
wire [7:0]data;

uart_top UART(clk,rst,tx_data,tx_rdy,RX_done,data);

always #10 clk = ~clk;

initial begin
clk=0;
rst=1;#40;
rst=0;
tx_rdy=1;tx_data=8'h14;#20000;tx_rdy=0;
$display("data %d",data);
#104000;
$finish;
end
endmodule

