#!/usr/bin/env zsh
#SBATCH --job-name=task2_job
#SBATCH --output=task2_output.log
#SBATCH --error=task2_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --gres=gpu:1
#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program
nvcc task2.cu count.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std c++17 -o task2

# Define the range of n values (2^10 to 2^20)
for exp in {5..20}; do
    n=$((2 ** exp))

    # Run task2
    ./task2 $n >> task2_output.txt
    
done