#!/bin/bash
#SBATCH --job-name=task3
#SBATCH --output=task3_output.txt
#SBATCH --error=task3_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --time=00:58:59
#SBATCH --gres=gpu:1

# Load the CUDA module
#module load cuda
module load nvidia/cuda/11.8.0

# Compile the CUDA program
nvcc task3.cu vscale.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std=c++17 -o task3

# Run the program
./task3 10

echo " task 3 precheck completed on: " $(date)
