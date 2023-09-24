#!/bin/bash
#SBATCH --job-name=task3
#SBATCH --output=task3_output.txt
#SBATCH --error=task3_error.txt
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --time=24:00:00
#SBATCH --gres=gpu:1

# Load the CUDA module
module load cuda

# Compile the CUDA program
nvcc task3.cu vscale.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std=c++17 -o task3

# Define the range of n values (2^10 to 2^29)
for exp in {10..29}; do
    n=$((2**exp))

    # Run the CUDA program with 512 threads per block
    echo "Running task3 for n = $n with 512 threads per block"
    ./task3 $n >> output_512_threads.txt

    # Run the CUDA program with 16 threads per block
    echo "Running task3 for n = $n with 16 threads per block"
    ./task3_16_threads $n >> output_16_threads.txt
done

echo "All tasks completed."
