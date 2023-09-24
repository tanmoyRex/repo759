#!/bin/bash
#SBATCH --job-name=task1_cuda
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=4
#SBATCH --time=00:10:00

# Load the CUDA module (modify this according to your system)
module load cuda

# Compilation
nvcc task1.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std=c++17 -o task1

# Run the compiled CUDA program
./task1
