vlib work
vlog TX.v +acc
vlog RX.v +acc
vlog baud_genarator.v +acc
vlog UART_top.v +acc
vlog tb.v +acc

vsim work.tb
add wave *
run -all
