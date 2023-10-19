#!/usr/bin/env zsh
#SBATCH --job-name=task1_job
#SBATCH --output=task1_output.log
#SBATCH --error=task1_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --gres=gpu:1
#SBATCH --mem=20G
#SBATCH --time=00:40:00

# Load the CUDA module
module load nvidia/cuda/11.8.0

# Compile the CUDA program
nvcc task1.cu mmul.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -lcublas -std c++17 -o task1

# Define the range of n values (2^10 to 2^25)
for exp in {5..11}; do
    n=$((2 ** exp))

    # Run task1 for threads_per_block = 16
    n_tests=50
    ./task1 $n $n_tests >> task1_output_${n_tests}.txt

    # Run task1 for double the number of threads_per_block
    #block_dim=$((2 * 16))
    #./task1 $n $block_dim >> task1_output_${block_dim}.txt
done