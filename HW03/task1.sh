#!/bin/bash
#SBATCH --job-name=task1_cuda
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2

#SBATCH --gres=gpu:1

#SBATCH --output=task1_cuda.out
#SBATCH --error=task1_cuda.err
#SBATCH --time=00:10:00

# Load the CUDA module (modify this according to your system)
#module load cuda
module load nvidia/cuda/11.8.0

# Compilation
nvcc task1.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std=c++17 -o task1

# Run the compiled CUDA program
./task1
