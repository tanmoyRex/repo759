#!/usr/bin/env zsh
#SBATCH --job-name=task2_memcheck
#SBATCH --output=task2_memcheck.txt
#SBATCH --error=task2_error.txt
#SBATCH --partition=instruction
#SBATCH --ntasks=1 --cpus-per-task=2
#SBATCH --gres=gpu:1
#SBATCH --mem=20G
#SBATCH --time=00:10:00

# Load the CUDA module
module load nvidia/cuda/11.8.0

# Compile the CUDA program
nvcc task2.cu scan.cu -Xcompiler -O3 -Xcompiler -Wall -Xptxas -O3 -std c++17 -o task2


n=$((2 ** 10))
threads_per_block=1024

#cudaMemcheck
cuda-memcheck ./task2 $n $threads_per_block >> task2_memcheck_${threads_per_block}.txt

#compute-sanitizer
compute-sanitizer ./task2 $n $threads_per_block >> task2_sanitizer_${threads_per_block}.txt
