#!/usr/bin/env zsh
#SBATCH --job-name=Task6
#SBATCH --partition=instruction

#SBATCH --ntasks=1 --cpus-per-task=2

#SBATCH --output=task6.out
#SBATCH --error=task6.err
#SBATCH --time=0-00:00:50

# Print the hostname of the machine (compute node) running the job.
hostname

g++ convolution.cpp task2.cpp -Wall -O3 -std=c++17 -o task2

./task2 1200 401