#!/usr/bin/env zsh
#SBATCH --job-name=Task1_HW02
#SBATCH --partition=instruction

#SBATCH --ntasks=1 --cpus-per-task=2

#SBATCH --output=task1.txt
#SBATCH --error=task1.err
#SBATCH --time=00:59:00

# Define a range of n values (2^10 to 2^30)
for exponent in {10..30}; do
    n=$((2**exponent))

    # Run the task1 program with the current value of n
    ./task1 $n
done