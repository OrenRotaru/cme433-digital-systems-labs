module interrupt_module (
input clk, sync_reset,
input [7:0] og_pm_addr,
input interrupt_signal,
input [7:0] interrupt_address,
input return_from_interrupt_signal,
output reg disable_interrupt,
output reg [7:0] return_addr,
output reg [7:0] new_pm_addr
);

always @ (posedge clk)
if (sync_reset)
    return_addr = 8'H00;
else if (interrupt_signal == 1'b1 && disable_interrupt == 1'b0)
    return_addr = og_pm_addr;
else
    return_addr = return_addr;


always @ (posedge clk)
if (sync_reset)
    disable_interrupt = 1'b0;
else if (interrupt_signal == 1'b1)
    disable_interrupt = 1'b1;
else if (return_from_interrupt_signal)
    disable_interrupt = 1'b0;
else
    disable_interrupt = disable_interrupt;


// Logic for new_pm_addr
always @ (*)
if (sync_reset == 1'b1)
    new_pm_addr = 8'h00;
else if (return_from_interrupt_signal == 1'b1) // interrupt is done
    new_pm_addr = return_addr;
else if (interrupt_signal == 1'b1 && disable_interrupt == 1'b0) // if ready for interrupt
    new_pm_addr = interrupt_address;
else
    new_pm_addr = og_pm_addr; // normal operation






endmodule