
///////---------RECEIVER-------//////////////

module receiver #(parameter oversample = 16)(
                    input clk,rst,
                    input rx_data,
                    output rx_done,
                    output [7:0]byte);

parameter IDLE=0;
parameter START=1;
parameter DATA=2;
parameter STOP=3;

reg [7:0]r_rx_data;
reg [2:0]index;
reg [4:0]clk_count;
reg [1:0]state;
reg r_rx_done;

always @(posedge clk)begin
if (rst)begin
    state <= IDLE;
    index <= 0;
    clk_count <=0;
    r_rx_done <= 0;
    r_rx_data <= 0;
    end
else begin
    case (state)
IDLE : begin
        index <=0;
        clk_count <=0;
        r_rx_done <=0;
        if (rx_data ==1)begin
            state <= START;
             $display("00");

            end
            else
                state <= IDLE;
end

START : begin
        if(clk_count == oversample/2)begin
            if(rx_data==0)begin
                state <= DATA;
                clk_count <=0;
                 $display("11");

                end
                else begin
                    state <= IDLE; end
            end
            else begin 
                state <= START; 
                clk_count <= clk_count+1;
                end
end

DATA : begin
        if(clk_count <(oversample))begin
            state <= DATA; $display("22");

            clk_count <= clk_count +1;
            end
            else begin
                r_rx_data[index] <= rx_data;
                 $display("VIJAY %t",$time);

                clk_count <= 0;
                if(index !=7)begin
                     $display("33");

                    index <= index+1;
                    state <= DATA;
                    end
                    else begin
                         $display("44");

                        index <=0;
                        state <= STOP;
                        end
                end
end

STOP : begin
        if(clk_count < (oversample))begin
            state <= STOP;
            clk_count <= clk_count+1;
            end
            else begin
                state <= IDLE;
                clk_count <=0;
                r_rx_done <= 1;
                $display("55");
                end
end
default : state <= IDLE;
    endcase
    end
end

assign rx_done = r_rx_done;
assign byte = r_rx_done ? r_rx_data : 8'h00;

endmodule




