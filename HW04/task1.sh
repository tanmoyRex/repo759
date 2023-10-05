#!/usr/bin/env zsh
#SBATCH --job-name=task1_job
#SBATCH --output=task1_output.txt
#SBATCH --error=task1_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --gres=gpu:1
#SBATCH --time=00:30:00

# Load CUDA module
module load nvidia/cuda/11.8.0

# Compile the CUDA program
nvcc task1.cu matmul.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std c++17 -o task1

# Define the range of n values
start_n=5
end_n=14

# Define the threads_per_block value
threads_per_block_1=1024
threads_per_block_2=512

# Loop over n values
for ((n=start_n; n<=end_n; n++))
do
    echo "Running task1 for n = 2^$n with threads_per_block = $threads_per_block_1"
    ./task1 $((2**n)) $threads_per_block_1 >> task1_output_${threads_per_block_1}.txt

    echo "Running task1 for n = 2^$n with threads_per_block = $threads_per_block_2"
    ./task1 $((2**n)) $threads_per_block_2 >> task1_output_${threads_per_block_2}.txt
done

echo "All tasks completed."
