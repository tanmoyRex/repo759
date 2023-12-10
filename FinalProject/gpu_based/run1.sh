#!/usr/bin/env zsh
#SBATCH --job-name=run1_gpu
#SBATCH --output=run1_gpu.out
#SBATCH --error=run1_gpu.err
#SBATCH --partition=instruction
#SBATCH --gres=gpu:4 -c 1
#SBATCH --cpus-per-task=10
#SBATCH --mem=12G
#SBATCH --time=00:58:00

# The hash to crack
HASH_TO_CRACK=40687c8206d15373954d8b27c6724f62 # Jack

# Load the CUDA module
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# Build the program
make

# Run the program with the hash to crack
./md51_gpu $HASH_TO_CRACK