#!/usr/bin/env zsh
#SBATCH --job-name=task3_job
#SBATCH --output=task3_output.log
#SBATCH --error=task3_error.txt
#SBATCH --partition=instruction

#SBATCH --nodes=1 --cpus-per-task=4
#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program
g++ task3.cpp -Wall -O3 -std=c++17 -o task3 -fopenmp

# Run Task3
./task3 >> task3_output.txt