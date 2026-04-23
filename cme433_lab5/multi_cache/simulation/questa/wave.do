onerror {resume}
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[0][2]~q , \prog_sequencer|tagId[0][1]~q , \prog_sequencer|tagId[0][0]~q }} tagId0
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[1][2]~q , \prog_sequencer|tagId[1][1]~q , \prog_sequencer|tagId[1][0]~q }} tagId1
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[2][2]~q , \prog_sequencer|tagId[2][1]~q , \prog_sequencer|tagId[2][0]~q }} tagId2
quietly virtual signal -install /microprocessor_tb/uut { (context /microprocessor_tb/uut )&{\prog_sequencer|tagId[3][2]~q , \prog_sequencer|tagId[3][1]~q , \prog_sequencer|tagId[3][0]~q }} tagId3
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
add wave -noupdate -color {Dark Green} -label ir -subitemconfig {{/microprocessor_tb/uut/ir[7]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[6]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[5]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[4]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[3]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[2]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[1]} {-color {Dark Green}} {/microprocessor_tb/uut/ir[0]} {-color {Dark Green}}} /microprocessor_tb/uut/ir
add wave -noupdate -divider {Lab5 Signals}
add wave -noupdate -label cache_wrline /microprocessor_tb/uut/cache_wrline
add wave -noupdate -label cache_rdline /microprocessor_tb/uut/cache_rdline
add wave -noupdate -label valid -radix hexadecimal {/microprocessor_tb/uut/\prog_sequencer|valid }
add wave -noupdate -expand -group tagId -label tagId3 -radix binary /microprocessor_tb/uut/tagId3
add wave -noupdate -expand -group tagId -label tagId2 -radix binary /microprocessor_tb/uut/tagId2
add wave -noupdate -expand -group tagId -label tag_id1 -radix binary /microprocessor_tb/uut/tagId1
add wave -noupdate -expand -group tagId -label tagId0 -radix binary -childformat {{{/microprocessor_tb/uut/tagId0[2]} -radix binary} {{/microprocessor_tb/uut/tagId0[1]} -radix binary} {{/microprocessor_tb/uut/tagId0[0]} -radix binary}} -subitemconfig {{/microprocessor_tb/uut/\prog_sequencer|tagId[0][2]~q } {-radix binary} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][1]~q } {-radix binary} {/microprocessor_tb/uut/\prog_sequencer|tagId[0][0]~q } {-radix binary}} /microprocessor_tb/uut/tagId0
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
add wave -noupdate -color Blue -label q_tmp -subitemconfig {{/microprocessor_tb/uut/\cache_inst|q_tmp [63]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [62]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [61]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [60]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [59]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [58]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [57]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [56]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [55]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [54]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [53]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [52]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [51]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [50]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [49]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [48]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [47]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [46]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [45]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [44]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [43]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [42]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [41]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [40]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [39]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [38]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [37]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [36]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [35]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [34]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [33]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [32]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [31]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [30]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [29]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [28]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [27]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [26]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [25]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [24]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [23]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [22]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [21]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [20]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [19]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [18]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [17]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [16]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [15]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [14]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [13]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [12]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [11]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [10]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [9]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [8]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [7]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [6]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [5]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [4]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [3]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [2]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [1]} {-color Blue} {/microprocessor_tb/uut/\cache_inst|q_tmp [0]} {-color Blue}} {/microprocessor_tb/uut/\cache_inst|q_tmp }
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
WaveRestoreCursors {{Cursor 1} {641500000 ps} 0} {{Cursor 2} {707500000 ps} 0}
quietly wave cursor active 2
configure wave -namecolwidth 139
configure wave -valuecolwidth 38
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
WaveRestoreZoom {640500 ns} {709027612 ps}
