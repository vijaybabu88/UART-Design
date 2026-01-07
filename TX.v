/////////////////---TRANSMITTER---//////////////////

module transmitter(
    input clk,rst,
    input [7:0]data,
    input tx_ready,
    output reg tx_done,
    output reg tx_active,   //asserted for 1 clk cycle after receinving one bte of data
    output reg tx_data);

parameter TX_IDLE =0;
parameter TX_START =1;
parameter TX_DATA =2;
parameter TX_STOP =3;

reg[2:0] index;
reg [1:0]state;

always @(posedge clk)begin
if (rst)begin
    tx_data<=1;
    tx_done <=0;
    tx_active <=0 ;
    index <=0;
    state <= TX_IDLE;
    end
else begin
    case (state)
TX_IDLE : begin
    index <=0;
    tx_done <= 0;
    tx_data <= 1;
    if (tx_ready ==1)begin
    state <= TX_START;
    tx_active <= 1;
    end
    else begin
        state <= TX_IDLE;tx_active<=0;end
    end

TX_START : begin
        tx_data <=0;
        state <= TX_DATA;
end

TX_DATA : begin
        tx_data = data[index];
       if(index <7)begin
           index <= index+1;
           state <= TX_DATA;
           end
       else begin
           index <=0;
           state <= TX_STOP;
           end
end

TX_STOP : begin
        state <= TX_IDLE;
        tx_done <= 1;
        tx_active <= 0;
        tx_data <= 1;
end
    default :  state <= TX_IDLE;
    endcase
    end
end

endmodule


