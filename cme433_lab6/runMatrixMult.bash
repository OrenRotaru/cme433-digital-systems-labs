#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Usage: $0 <input_file> <CPU|GPU>"
    exit 1
fi

INPUT_FILE=$1
TYPE=$2
BINARY="build/matrixMul${TYPE}"

if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: File '$INPUT_FILE' not found"
    exit 1
fi

if [ "$TYPE" != "CPU" ] && [ "$TYPE" != "GPU" ]; then
    echo "Error: Second argument must be 'CPU' or 'GPU'"
    exit 1
fi

if [ ! -x "$BINARY" ]; then
    echo "Error: Binary '$BINARY' not found or not executable"
    exit 1
fi

while IFS= read -r size || [ -n "$size" ]; do
    if [ -n "$size" ]; then
        echo "----------------------------------------"
        echo "Running $BINARY with size $size"
        $BINARY "$size"
        echo "----------------------------------------"
        echo ""
    fi
done < "$INPUT_FILE"

