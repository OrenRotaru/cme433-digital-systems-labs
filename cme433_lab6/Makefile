CXX = g++
CXXFLAGS = -Wall -Wextra
LDFLAGS = -lOpenCL
OUTPUT_DIR = build

TARGETS = $(OUTPUT_DIR)/deviceQuery $(OUTPUT_DIR)/vectorAdd $(OUTPUT_DIR)/matrixMulCPU $(OUTPUT_DIR)/matrixMulGPU

.PHONY: all clean deviceQuery vectorAdd matrixMulCPU matrixMulGPU

all: $(TARGETS)

# short targets so its easier from the terminal :)))
deviceQuery: $(OUTPUT_DIR)/deviceQuery
vectorAdd: $(OUTPUT_DIR)/vectorAdd
matrixMulCPU: $(OUTPUT_DIR)/matrixMulCPU
matrixMulGPU: $(OUTPUT_DIR)/matrixMulGPU

$(OUTPUT_DIR):
	mkdir -p $(OUTPUT_DIR)

$(OUTPUT_DIR)/deviceQuery: clDeviceQuery.cpp | $(OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@ $(LDFLAGS)

$(OUTPUT_DIR)/vectorAdd: vectorAdd.c | $(OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@ -I/opt/intel/opencl/include $(LDFLAGS)

$(OUTPUT_DIR)/matrixMulCPU: matrixMul.c | $(OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@

$(OUTPUT_DIR)/matrixMulGPU: matrixmul_host.c | $(OUTPUT_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@ -I/opt/intel/opencl/include $(LDFLAGS)

clean:
	rm -rf $(OUTPUT_DIR)
