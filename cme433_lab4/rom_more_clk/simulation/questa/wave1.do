onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Control Signals}
add wave -noupdate -color Gold /microprocessor_tb/uut/clk
add wave -noupdate -color Gold /microprocessor_tb/uut/reset
add wave -noupdate -color Gold /microprocessor_tb/uut/sync_reset
add wave -noupdate -divider Error
add wave -noupdate -color Red /microprocessor_tb/uut/o_reg
add wave -noupdate -divider Instructions
add wave -noupdate /microprocessor_tb/uut/pm_address
add wave -noupdate /microprocessor_tb/uut/pm_data
add wave -noupdate -color Magenta /microprocessor_tb/uut/pc
add wave -noupdate /microprocessor_tb/uut/ir
add wave -noupdate -divider Regs/ALU
add wave -noupdate /microprocessor_tb/uut/x0
add wave -noupdate /microprocessor_tb/uut/x1
add wave -noupdate /microprocessor_tb/uut/y0
add wave -noupdate /microprocessor_tb/uut/y1
add wave -noupdate /microprocessor_tb/uut/m
add wave -noupdate /microprocessor_tb/uut/r
add wave -noupdate /microprocessor_tb/uut/i
add wave -noupdate -divider Flags
add wave -noupdate /microprocessor_tb/uut/zero_flag
add wave -noupdate /microprocessor_tb/uut/NOPC8
add wave -noupdate /microprocessor_tb/uut/NOPCF
add wave -noupdate -divider {Cache Related}
add wave -noupdate /microprocessor_tb/uut/next_instr_logic
add wave -noupdate /microprocessor_tb/uut/cache_wroffset
add wave -noupdate /microprocessor_tb/uut/cache_wren
add wave -noupdate /microprocessor_tb/uut/cache_rdoffset
add wave -noupdate /microprocessor_tb/uut/cache_q
add wave -noupdate /microprocessor_tb/uut/hold_out
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|hold~q }
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|hold_count }
add wave -noupdate /microprocessor_tb/uut/rom_address
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|start_hold~combout }
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|end_hold~combout }
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|sync_reset_1~q }
add wave -noupdate {/microprocessor_tb/uut/\prog_sequencer|reset_1shot~q }
add wave -noupdate -divider {CACHE DATA}
add wave -noupdate -color {Cornflower Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp }
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {269000001 ps} 0} {{Cursor 2} {301000001 ps} 0}
quietly wave cursor active 2
configure wave -namecolwidth 379
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits us
update
WaveRestoreZoom {240220509 ps} {378417019 ps}
