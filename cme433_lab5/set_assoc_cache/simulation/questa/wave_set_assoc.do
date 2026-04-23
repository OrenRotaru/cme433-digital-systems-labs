onerror {resume}
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|valid[1][1]~q , \prog_sequencer|valid[1][0]~q }} valid1
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|valid[0][1]~q , \prog_sequencer|valid[0][0]~q }} valid0
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[0][1][3]~q , \prog_sequencer|tagId[0][1][2]~q , \prog_sequencer|tagId[0][1][1]~q , \prog_sequencer|tagId[0][1][0]~q , \prog_sequencer|tagId[0][0][3]~q , \prog_sequencer|tagId[0][0][2]~q , \prog_sequencer|tagId[0][0][1]~q , \prog_sequencer|tagId[0][0][0]~q }} tagId_0
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[1][1][3]~q , \prog_sequencer|tagId[1][1][2]~q , \prog_sequencer|tagId[1][1][1]~q , \prog_sequencer|tagId[1][1][0]~q , \prog_sequencer|tagId[1][0][3]~q , \prog_sequencer|tagId[1][0][2]~q , \prog_sequencer|tagId[1][0][1]~q , \prog_sequencer|tagId[1][0][0]~q }} tagId_1
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Control Signals}
add wave -noupdate -color Gold -label clk /microprocessor_tb/uut/clk
add wave -noupdate -color Gold -label reset /microprocessor_tb/uut/reset
add wave -noupdate -color Gold -label sync_reset /microprocessor_tb/uut/sync_reset
add wave -noupdate -divider Error
add wave -noupdate -color Red -label o_reg /microprocessor_tb/uut/o_reg
add wave -noupdate -divider Instructions
add wave -noupdate -label pm_address /microprocessor_tb/uut/pm_address
add wave -noupdate -label pm_data /microprocessor_tb/uut/pm_data
add wave -noupdate -color Magenta -label pc /microprocessor_tb/uut/pc
add wave -noupdate -color {Dark Green} -label ir /microprocessor_tb/uut/ir
add wave -noupdate -divider {Lab5 Signals}
add wave -noupdate -label cache_wrline /microprocessor_tb/uut/cache_wrline
add wave -noupdate -label cache_rdline /microprocessor_tb/uut/cache_rdline
add wave -noupdate -label currdentry {/microprocessor_tb/uut/\prog_sequencer|currdentry~combout }
add wave -noupdate -label lastused {/microprocessor_tb/uut/\prog_sequencer|lastused }
add wave -noupdate -expand -group valid -label valid1 /microprocessor_tb/uut/valid1
add wave -noupdate -expand -group valid -label valid0 /microprocessor_tb/uut/valid0
add wave -noupdate -expand -group tagId -label tagId_1 -radix hexadecimal -childformat {{{/microprocessor_tb/uut/tagId_1[7]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[6]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[5]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[4]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[3]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[2]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[1]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_1[0]} -radix hexadecimal}} -subitemconfig {{/microprocessor_tb/uut/\prog_sequencer|tagId[1][1][3]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][1][2]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][1][1]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][1][0]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][0][3]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][0][2]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][0][1]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[1][0][0]~q } {-radix hexadecimal}} /microprocessor_tb/uut/tagId_1
add wave -noupdate -expand -group tagId -label tagId_0 -radix hexadecimal -childformat {{{/microprocessor_tb/uut/tagId_0[7]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[6]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[5]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[4]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[3]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[2]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[1]} -radix hexadecimal} {{/microprocessor_tb/uut/tagId_0[0]} -radix hexadecimal}} -subitemconfig {{/microprocessor_tb/uut/\prog_sequencer|tagId[0][1][3]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][1][2]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][1][1]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][1][0]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][0][3]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][0][2]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][0][1]~q } {-radix hexadecimal} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][0][0]~q } {-radix hexadecimal}} /microprocessor_tb/uut/tagId_0
add wave -noupdate -divider {Cache Related}
add wave -noupdate -label next_intr_logic /microprocessor_tb/uut/next_instr_logic
add wave -noupdate -label cache_wroffset /microprocessor_tb/uut/cache_wroffset
add wave -noupdate -label cache_wren /microprocessor_tb/uut/cache_wren
add wave -noupdate -label cache_rdoffset /microprocessor_tb/uut/cache_rdoffset
add wave -noupdate -label cache_q /microprocessor_tb/uut/cache_q
add wave -noupdate -label hold_out /microprocessor_tb/uut/hold_out
add wave -noupdate -label hold {/microprocessor_tb/uut/\prog_sequencer|hold~q }
add wave -noupdate -label hold_count {/microprocessor_tb/uut/\prog_sequencer|hold_count }
add wave -noupdate -label rom_address /microprocessor_tb/uut/rom_address
add wave -noupdate -label start_hold {/microprocessor_tb/uut/\prog_sequencer|start_hold~combout }
add wave -noupdate -label end_hold {/microprocessor_tb/uut/\prog_sequencer|end_hold~combout }
add wave -noupdate -label sync_reset_1 {/microprocessor_tb/uut/\prog_sequencer|sync_reset_1~q }
add wave -noupdate -label reset_1shot {/microprocessor_tb/uut/\prog_sequencer|reset_1shot~q }
add wave -noupdate -divider {CACHE DATA}
add wave -noupdate -label q_tmp_1 {/microprocessor_tb/uut/\cache_inst|q_tmp_1 }
add wave -noupdate -label q_tmp_0 {/microprocessor_tb/uut/\cache_inst|q_tmp_0 }
add wave -noupdate -divider Regs/ALU
add wave -noupdate -label x0 /microprocessor_tb/uut/x0
add wave -noupdate -label x1 /microprocessor_tb/uut/x1
add wave -noupdate -label y0 /microprocessor_tb/uut/y0
add wave -noupdate -label y1 /microprocessor_tb/uut/y1
add wave -noupdate -label m /microprocessor_tb/uut/m
add wave -noupdate -label r /microprocessor_tb/uut/r
add wave -noupdate -label i /microprocessor_tb/uut/i
add wave -noupdate -divider Flags
add wave -noupdate -label zero_flag /microprocessor_tb/uut/zero_flag
add wave -noupdate -label NOPC8 /microprocessor_tb/uut/NOPC8
add wave -noupdate -label NOPCF /microprocessor_tb/uut/NOPCF
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {641500000 ps} 0} {{Cursor 2} {699500000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 133
configure wave -valuecolwidth 64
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
WaveRestoreZoom {0 ps} {59968835 ps}
