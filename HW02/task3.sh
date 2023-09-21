#!/usr/bin/env zsh
#SBATCH --job-name=Task3
#SBATCH --partition=instruction

#SBATCH --ntasks=1 --cpus-per-task=2

#SBATCH --output=task3.out
#SBATCH --error=task3.err
#SBATCH --time=0-00:10:50

# Print the hostname of the machine (compute node) running the job.
hostname

g++ task3.cpp matmul.cpp -Wall -O3 -std=c++17 -o task3

 ./task3
