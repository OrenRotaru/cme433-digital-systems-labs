module adder_tb #(
    parameter int unsigned DATA_WIDTH
) (
    input bit clk,
    output logic [DATA_WIDTH-1:0] A,
    output logic [DATA_WIDTH-1:0] B,
    output logic Cin,
    input logic [DATA_WIDTH-1:0] Sum_rca,
    input logic Cout_rca,
    input logic [DATA_WIDTH-1:0] Sum_cla,
    input logic Cout_cla,
    input logic P_cla,
    input logic G_cla
);


  localparam int unsigned NUM_TESTS_PER_TASK = 10;

  int unsigned total_errors;


  task reset_init;
    $display("================= INIT ==================");
    total_errors = 0;
    A <= {DATA_WIDTH{1'b0}};
    B <= {DATA_WIDTH{1'b0}};
    Cin <= 1'b0;
    repeat (5) @(posedge clk);
    $display("================= INIT COMPLETED ==================");
  endtask


  task verify_sum;
    logic [DATA_WIDTH-1:0] expected_sum;

    $display("================= VERIFY SUM ==================");
    $display("A: %10d | B: %10d | Cin: %10d | Expected: %10d | RCA: %10d | CLA: %10d",
             0, 0, 0, 0, 0, 0);
    expected_sum = 0;

    for (int i = 0; i < NUM_TESTS_PER_TASK; i = i + 1) begin
      A = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      B = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      Cin = $urandom_range(0, 1);
      expected_sum = A + B + Cin;
      repeat (3) @(posedge clk);
      $display("A: %10d | B: %10d | Cin: %10d | Expected: %10d | RCA: %10d | CLA: %10d",
               A, B, Cin, expected_sum, Sum_rca, Sum_cla);

      // Verify RCA Sum
      if (Sum_rca !== expected_sum) begin
        $error("RCA Sum mismatch: expected %0d, actual %0d", expected_sum, Sum_rca);
        total_errors++;
      end

      // Verify CLA Sum
      if (Sum_cla !== expected_sum) begin
        $error("CLA Sum mismatch: expected %0d, actual %0d", expected_sum, Sum_cla);
        total_errors++;
      end
    end
    $display("================= VERIFY SUM COMPLETED ==================");
  endtask

  task verify_cout;
    bit expected_cout;
    logic [DATA_WIDTH:0] full_sum;

    $display("================= VERIFY COUT ==================");
    $display("A: %10d | B: %10d | Cin: %10d | Expected: %10d | RCA_Cout: %10d | CLA_Cout: %10d",
             0, 0, 0, 0, 0, 0);
    expected_cout = 0;
    full_sum = 0;

    for (int i = 0; i < NUM_TESTS_PER_TASK; i = i + 1) begin
      A = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      B = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      full_sum = A + B;
      expected_cout = full_sum[DATA_WIDTH];
      repeat (3) @(posedge clk);
      $display("A: %10d | B: %10d | Cin: %10d | Expected: %10d | RCA_Cout: %10d | CLA_Cout: %10d",
               A, B, Cin, expected_cout, Cout_rca, Cout_cla);

      // Verify RCA Cout
      if (Cout_rca !== expected_cout) begin
        $error("RCA Cout mismatch: expected %0d, actual %0d", expected_cout, Cout_rca);
        total_errors++;
      end

      // Verify CLA Cout
      if (Cout_cla !== expected_cout) begin
        $error("CLA Cout mismatch: expected %0d, actual %0d", expected_cout, Cout_cla);
      end
    end
    $display("================= VERIFY COUT COMPLETED ==================");
  endtask

  task verify_p;
    logic expected_p;

    $display("================= VERIFY P ==================");
    $display("A: %10d | B: %10d | Cin: %10d | Expected P: %10d | P_cla: %10d", 0, 0, 0, 0, 0);
    expected_p = 0;

    for (int i = 0; i < NUM_TESTS_PER_TASK; i = i + 1) begin
      A = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      B = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      expected_p = &(A ^ B);
      repeat (3) @(posedge clk);
      $display("A: %10d | B: %10d | Cin: %10d | Expected P: %10d | P_cla: %10d",
               A, B, Cin, expected_p, P_cla);

      if (P_cla !== expected_p) begin
        $error("P_cla mismatch: expected %b, actual %b", expected_p, P_cla);
        total_errors++;
      end
    end
    $display("================= VERIFY P COMPLETED ==================");
  endtask

  task verify_g;
    logic expected_g;
    logic [DATA_WIDTH:0] full_sum;

    $display("================= VERIFY G ==================");
    $display("A: %10d | B: %10d | Cin: %10d | Expected G: %10d | G_cla: %10d", 0, 0, 0, 0, 0);
    expected_g = 0;

    for (int i = 0; i < NUM_TESTS_PER_TASK; i = i + 1) begin
      A = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      B = $urandom_range(0, 2 ** DATA_WIDTH - 1);
      full_sum = A + B;
      expected_g = full_sum[DATA_WIDTH];
      repeat (3) @(posedge clk);
      $display("A: %10d | B: %10d | Cin: %10d | Expected G: %10d | G_cla: %10d",
               A, B, Cin, expected_g, G_cla);

      if (G_cla !== expected_g) begin
        $error("G_cla mismatch: expected %b, actual %b", expected_g, G_cla);
        total_errors++;
      end
    end
    $display("================= VERIFY G COMPLETED ==================");
  endtask

  initial begin
    $display("Starting Simulation.");
    reset_init;
    verify_sum;
    verify_cout;
    verify_p;
    verify_g;
    $finish;
  end

  final begin
    $display("Total errors: %0d", total_errors);
  end


endmodule
