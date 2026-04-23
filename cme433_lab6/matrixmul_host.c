/*************************************/
/* Matrix Multiplication OpenCL code */
/* matrixC = matrixA x matrixB       */
/* Nov 26, 2016                      */
/* Chandler Janzen                   */
/* Modified by Oren Rotaru           */
/* Dec 4, 2025                       */
/*************************************/

// I recommend you make reference to vectorAdd.c (provided).

// I'm old. I have old code. This gets rid of warnings about me being old.
#define CL_USE_DEPRECATED_OPENCL_1_2_APIS

// system include
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef __APPLE__
#include <OpenCL/opencl.h>
#else
#include <CL/cl.h>
#endif

// define constant (default values if no command line arg)
//   WA: width of matrix A
//   HA: height of matrix A
#define WA 4
#define HA 4
#define WB WA
#define HB HA
#define WC WA
#define HC HA

#define MAX_SOURCE_SIZE (0x100000)

// This DEBUG symbol can be useful for troubleshooting
// #define DEBUG 1

int main(int argc, char **argv) {
  // error code returned from api calls
  int err;

  // Matrix dimensions - set from argv[1] (N×N) or use #define defaults
  int wA, hA, wB, hB, wC, hC;
  if (argc > 1) {
    int N = atoi(argv[1]);
    if (N <= 0) {
      printf("Error: Invalid matrix size '%s'. Using defaults.\n", argv[1]);
      wA = WA; hA = HA;
      wB = WB; hB = HB;
      wC = WC; hC = HC;
    } else {
      wA = N; hA = N;
      wB = N; hB = N;
      wC = N; hC = N;
    }
  } else {
    // Use #define defaults
    wA = WA; hA = HA;
    wB = WB; hB = HB;
    wC = WC; hC = HC;
  }

  printf("Matrix size: A(%dx%d) x B(%dx%d) = C(%dx%d)\n", hA, wA, hB, wB, hC, wC);

  // compute device id
  cl_device_id device_id;
  // compute context
  cl_context context;
  // compute command queue
  cl_command_queue commands;
  // compute program
  cl_program program;
  // compute kernel
  cl_kernel kernel;
  // compute event
  cl_event event;

  // device memory for matrices
  cl_mem d_A;
  cl_mem d_B;
  cl_mem d_C;

  // host memory for matrices
  float *h_A;
  float *h_B;
  float *h_C;

  // allocate host memory for matrices
  h_A = (float *)malloc(sizeof(float) * wA * hA);
  h_B = (float *)malloc(sizeof(float) * wB * hB);
  h_C = (float *)malloc(sizeof(float) * wC * hC);

  // put random value into Matrix A and Matrix B
#ifndef DEBUG
  int seed;
  seed = 256; // Should Randomize this at some point...
  srand(seed);
#endif
  int i;
  for (i = 0; i < wA * hA; i++) {
#ifdef DEBUG
    h_A[i] = rand() % 2000;
#else
    h_A[i] = rand();
#endif
  }
  for (i = 0; i < wB * hB; i++) {
#ifdef DEBUG
    h_B[i] = rand() % 2000;
#else
    h_B[i] = rand();
#endif
  }

  // initialize OpenCL device
  printf("Initializing OpenCL device...\n");

  // get platform ID
  cl_uint dev_cnt = 0;
  clGetPlatformIDs(0, 0, &dev_cnt);              // get the number of devices
  cl_platform_id platform_ids[dev_cnt];          // allocate for them
  clGetPlatformIDs(dev_cnt, platform_ids, NULL); // get their IDs

  // choose a compute device
  int gpu = 1;
  err = clGetDeviceIDs(platform_ids[0],
                       gpu ? CL_DEVICE_TYPE_GPU : CL_DEVICE_TYPE_CPU, 1,
                       &device_id, NULL);
  if (err != CL_SUCCESS) {
    printf("Error: Failed to create a device group!\n");
    return EXIT_FAILURE;
  }

  // print Device Information
  char *value;
  size_t valueSize;
  clGetDeviceInfo(device_id, CL_DEVICE_NAME, 0, NULL, &valueSize);
  value = (char *)malloc(valueSize);
  clGetDeviceInfo(device_id, CL_DEVICE_NAME, valueSize, value, NULL);
  printf("Device: %s\n", value);
  free(value);

  // create a compute context
  context = clCreateContext(0, 1, &device_id, NULL, NULL, &err);
  if (!context) {
    printf("Error: Failed to create a compute context!\n");
    return EXIT_FAILURE;
  }

  // create a command queue
  commands = clCreateCommandQueue(context, device_id, CL_QUEUE_PROFILING_ENABLE, &err);
  if (!commands) {
    printf("Error: Failed to create a command queue!\n");
    return EXIT_FAILURE;
  }

  // create the compute program from the source file
  // read the source file
  FILE *fp;
  const char fileName[] = "./matrixmul_kernel.cl";
  char *KernelSource;
  size_t kernel_size;

  fp = fopen(fileName, "r");
  if (!fp) {
    fprintf(stderr, "Failed to load kernel.\n");
    exit(1);
  }
  KernelSource = (char *)malloc(MAX_SOURCE_SIZE);
  kernel_size = fread(KernelSource, 1, MAX_SOURCE_SIZE, fp);
  fclose(fp);

  // create program
  program = clCreateProgramWithSource(context, 1, (const char **)&KernelSource,
                                      &kernel_size, &err);
  if (!program) {
    printf("Error: Failed to create compute program!\n");
    return EXIT_FAILURE;
  }

  // build the program executable
  err = clBuildProgram(program, 1, &device_id, NULL, NULL, NULL);
  if (err != CL_SUCCESS) {
    size_t len;
    char buffer[2048];
    clGetProgramBuildInfo(program, device_id, CL_PROGRAM_BUILD_LOG,
                          sizeof(buffer), buffer, &len);
    printf("%s\n", buffer);
    exit(1);
  }

  // create compute kernel
  kernel = clCreateKernel(program, "matrixmul", &err);
  if (!kernel || err != CL_SUCCESS) {
    printf("Error: Failed to create compute kernel!\n");
    exit(1);
  }

  //create input and output arrays in device memory
  d_A = clCreateBuffer(context, CL_MEM_READ_WRITE, sizeof(float) * wA * hA, NULL, &err);
  d_B = clCreateBuffer(context, CL_MEM_READ_WRITE, sizeof(float) * wB * hB, NULL, &err);
  d_C = clCreateBuffer(context, CL_MEM_READ_WRITE, sizeof(float) * wC * hC, NULL, &err);
  if (!d_A || !d_B || !d_C) {
    printf("Error: Failed to allocate device memory!\n");
    exit(1);
  }

  printf("Running matrix multiplication for matrices A (%dx%d) and B (%dx%d) ...\n",
         hA, wA, hB, wB);
  // passing arguments to GPU
  // For C = A × B: A is hA×wA, B is hB×wB (hB=wA), C is hC×wC (hC=hA, wC=wB)
  // Kernel needs: wA and wC
  err = clSetKernelArg(kernel, 0, sizeof(cl_mem), (void*)&d_C);
  err |= clSetKernelArg(kernel, 1, sizeof(cl_mem), (void*)&d_A);
  err |= clSetKernelArg(kernel, 2, sizeof(cl_mem), (void*)&d_B);
  err |= clSetKernelArg(kernel, 3, sizeof(int), (void*)&wA);
  err |= clSetKernelArg(kernel, 4, sizeof(int), (void*)&wC);
  if (err != CL_SUCCESS) {
    printf("Error: Failed to set kernel arguments! %d\n", err);
    exit(1);
  }

  // define global and local work size
  // globalWorkSize defines the total number of work items (covers entire output matrix)
  // localWorkSize must evenly divide globalWorkSize.
  size_t globalWorkSize[2] = {(size_t)wC, (size_t)hC};

  size_t localX;
  if (wC >= 16 && wC % 16 == 0) {
      localX = 16;
  } else if (wC >= 8 && wC % 8 == 0) {
      localX = 8;
  } else if (wC >= 4 && wC % 4 == 0) {
      localX = 4;
  } else if (wC >= 2 && wC % 2 == 0) {
      localX = 2;
  } else {
      localX = 1;
  }

  size_t localY;
  if (hC >= 16 && hC % 16 == 0) {
      localY = 16;
  } else if (hC >= 8 && hC % 8 == 0) {
      localY = 8;
  } else if (hC >= 4 && hC % 4 == 0) {
      localY = 4;
  } else if (hC >= 2 && hC % 2 == 0) {
      localY = 2;
  } else {
      localY = 1;
  }

  // Ensure total doesn't exceed 256
  while (localX * localY > 256) {
      if (localX >= localY) localX /= 2;
      else localY /= 2;
  }

  size_t localWorkSize[2] = {localX, localY};

  printf("Global work size: %zu x %zu, Local work size: %zu x %zu\n",
         globalWorkSize[0], globalWorkSize[1], localWorkSize[0], localWorkSize[1]);

  // copy host memory to device
  err = clEnqueueWriteBuffer(commands, d_A, CL_TRUE, 0, sizeof(float) * wA * hA, h_A, 0, NULL, NULL);
  err |= clEnqueueWriteBuffer(commands, d_B, CL_TRUE, 0, sizeof(float) * wB * hB, h_B, 0, NULL, NULL);
  if (err != CL_SUCCESS) {
    printf("Error: Failed to write to device memory!\n");
    exit(1);
  }

  // execute the kernel (2D work items)
  err = clEnqueueNDRangeKernel(commands, kernel, 2, NULL, globalWorkSize, localWorkSize, 0, NULL, &event);
  if (err != CL_SUCCESS) {
    printf("Error: Failed to execute kernel! %d\n", err);
    exit(1);
  }

  // wait for the kernel to finish
  clWaitForEvents(1, &event);

  // calculate the execution time
  cl_ulong time_start, time_end;
  clGetEventProfilingInfo(event, CL_PROFILING_COMMAND_START, sizeof(time_start), &time_start, NULL);
  clGetEventProfilingInfo(event, CL_PROFILING_COMMAND_END, sizeof(time_end), &time_end, NULL);
  double total_time = (double)(time_end - time_start);

  // retrieve result from device
  err = clEnqueueReadBuffer(commands, d_C, CL_TRUE, 0, sizeof(float) * wC * hC, h_C, 0, NULL, NULL);
  if (err != CL_SUCCESS) {
    printf("Error: Failed to read output array!\n");
    exit(1);
  }

  printf("Matrix multiplication completed...\n");

  // original time in nanosecond
  printf("\nExecution time in milliseconds = %0.3f ms\n",
         (total_time / 1000000.0));

#ifdef DEBUG
  // output matrix
  printf("matrixA = ");
  for (i = 0; i < wA * hA; i++) {
    if (i % wA == 0) {
      printf("\n");
    }
    printf("%.0f\t", h_A[i]);
  }
  printf("\n\n");

  printf("matrixB = ");
  for (i = 0; i < wB * hB; i++) {
    if (i % wB == 0) {
      printf("\n");
    }
    printf("%.0f\t", h_B[i]);
  }
  printf("\n\n");

  printf("matrixC = ");
  for (i = 0; i < wC * hC; i++) {
    if (i % wC == 0) {
      printf("\n");
    }
    printf("%.0f\t", h_C[i]);
  }
  printf("\n\n");
#endif

  // cleanup host and device
  clReleaseMemObject(d_A);
  clReleaseMemObject(d_B);
  clReleaseMemObject(d_C);
  clReleaseKernel(kernel);
  clReleaseProgram(program);
  clReleaseCommandQueue(commands);
  clReleaseContext(context);
  free(h_A);
  free(h_B);
  free(h_C);
  free(KernelSource);

  return 0;
}
