#!/usr/bin/env zsh
#SBATCH --job-name=task1_job
#SBATCH --output=task1_output.log
#SBATCH --error=task1_error.txt
#SBATCH --partition=instruction

#SBATCH --cpus-per-task=20

#SBATCH --mem=20G
#SBATCH --time=00:30:00

# Load the CUDA modules
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Compile the CUDA program
g++ task1.cpp matmul.cpp -Wall -O3 -std=c++17 -o task1 -fopenmp

# Run Task1

for exp in {1..20}; do
    t=$exp
    n=(1024)
    
    echo $n
    echo $t

    # Run task1
    ./task1 $n $t >> task1_output.txt
    
done