/* matrixmul_kernel.cl
 * Matrix multiplication: C = A × B
 * Device code.
 *
 * Matrix dimensions:
 *   A: HA × WA
 *   B: HB × WB
 *   C: HC × WC
 *
 * The work performed to calculate one element of the output matrix C.
 */

// OpenCL Kernel
__kernel void matrixmul(__global float* C, __global float* A, __global float* B,
                        int wA, int wC)
{
    // Get the row and column index for this work item
    int col = get_global_id(0);  // x-dimension = column (0 to WC-1)
    int row = get_global_id(1);  // y-dimension = row (0 to HC-1)

    // Compute dot product of row from A and column from B
    float sum = 0.0f;
    for (int k = 0; k < wA; k++) {
        sum += A[row * wA + k] * B[k * wC + col];
    }
    C[row * wC + col] = sum;
}
