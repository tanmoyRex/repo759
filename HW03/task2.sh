#!/bin/bash
#SBATCH --job-name=task2_cuda
#SBATCH --output=task2_output.txt
#SBATCH --error=task2_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --gres=gpu:1
#SBATCH --time=00:10:00

# Load CUDA module
#module load cuda
module load nvidia/cuda/11.8.0

# Compile the CUDA program
nvcc task2.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std=c++17 -o task2

# Run the program
./task2

# Cleanup (if necessary)
# rm task2

# Print job information
echo "Job completed on:" $(date)