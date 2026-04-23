// Behavioral Dual-Port RAM Implementation
// Equivalent to Intel Quartus IP Core Dual-Port RAM
// Configuration:
// - 256-bit width (32 bytes x 8 bits)
// - 1 word depth
// - One read port and one write port
// - Mixed port read-during-write: Don't care
// - Byte enable for port A
// - No output register

module dual_port_ram (
    input wire [31:0] byteena_a,    // Byte enable (32-bit 1-hot for write selection)
    input wire clock,                // Clock signal
    input wire [255:0] data,         // 256-bit input data (32 bytes)
    input wire rdaddress,            // Read address (always 0 for single word)
    input wire wraddress,            // Write address (always 0 for single word)
    input wire wren,                 // Write enable
    output wire [255:0] q            // 256-bit output data
);

    // Internal RAM storage - 1 word of 256 bits (32 bytes)
    reg [7:0] ram [0:31];  // 32 bytes

    // Initialize RAM to zero
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1) begin
            ram[i] = 8'b0;
        end
    end

    // Write operation with byte enable
    always @(posedge clock) begin
        if (wren && wraddress == 1'b0) begin
            // Write only the enabled bytes
            if (byteena_a[0])  ram[0]  <= data[7:0];
            if (byteena_a[1])  ram[1]  <= data[15:8];
            if (byteena_a[2])  ram[2]  <= data[23:16];
            if (byteena_a[3])  ram[3]  <= data[31:24];
            if (byteena_a[4])  ram[4]  <= data[39:32];
            if (byteena_a[5])  ram[5]  <= data[47:40];
            if (byteena_a[6])  ram[6]  <= data[55:48];
            if (byteena_a[7])  ram[7]  <= data[63:56];
            if (byteena_a[8])  ram[8]  <= data[71:64];
            if (byteena_a[9])  ram[9]  <= data[79:72];
            if (byteena_a[10]) ram[10] <= data[87:80];
            if (byteena_a[11]) ram[11] <= data[95:88];
            if (byteena_a[12]) ram[12] <= data[103:96];
            if (byteena_a[13]) ram[13] <= data[111:104];
            if (byteena_a[14]) ram[14] <= data[119:112];
            if (byteena_a[15]) ram[15] <= data[127:120];
            if (byteena_a[16]) ram[16] <= data[135:128];
            if (byteena_a[17]) ram[17] <= data[143:136];
            if (byteena_a[18]) ram[18] <= data[151:144];
            if (byteena_a[19]) ram[19] <= data[159:152];
            if (byteena_a[20]) ram[20] <= data[167:160];
            if (byteena_a[21]) ram[21] <= data[175:168];
            if (byteena_a[22]) ram[22] <= data[183:176];
            if (byteena_a[23]) ram[23] <= data[191:184];
            if (byteena_a[24]) ram[24] <= data[199:192];
            if (byteena_a[25]) ram[25] <= data[207:200];
            if (byteena_a[26]) ram[26] <= data[215:208];
            if (byteena_a[27]) ram[27] <= data[223:216];
            if (byteena_a[28]) ram[28] <= data[231:224];
            if (byteena_a[29]) ram[29] <= data[239:232];
            if (byteena_a[30]) ram[30] <= data[247:240];
            if (byteena_a[31]) ram[31] <= data[255:248];
        end
    end

    // Read operation (combinational - no output register as per spec)
    assign q = {ram[31], ram[30], ram[29], ram[28],
                ram[27], ram[26], ram[25], ram[24],
                ram[23], ram[22], ram[21], ram[20],
                ram[19], ram[18], ram[17], ram[16],
                ram[15], ram[14], ram[13], ram[12],
                ram[11], ram[10], ram[9],  ram[8],
                ram[7],  ram[6],  ram[5],  ram[4],
                ram[3],  ram[2],  ram[1],  ram[0]};

endmodule

