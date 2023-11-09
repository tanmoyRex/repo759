#!/usr/bin/env zsh
#SBATCH --job-name=task4_job
#SBATCH --output=task4_output.log
#SBATCH --error=task4_error.txt
#SBATCH --partition=instruction

#SBATCH --cpus-per-task=10
#SBATCH --gres=gpu:1

#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program
clang++ -O3 -fopenmp -fopenmp-targets=nvptx64-nvidia-cuda -Xopenmp-target=nvptx64-nvidia-cuda --offload-arch=sm 61 -march=native -o task4 convolve.cpp task4.cpp

# Run Task1
# Run task4 for different values of n
for n in 512 1024 2048 4096
do
    echo "Running task4 for n = $n"
    ./task4 $n >> task4_output.txt
done

