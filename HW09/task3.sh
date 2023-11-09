#!/usr/bin/env zsh
#SBATCH --job-name=task3_job
#SBATCH --output=task3_output.log
#SBATCH --error=task3_error.txt
#SBATCH --partition=instruction

#SBATCH --ntasks-per-node=2

#SBATCH --mem=20G
#SBATCH --time=00:30:00

module load mpi/mpich/4.0.2



# Compile the CUDA program
mpicxx task3.cpp -Wall -O3 -o task3

# Run Task3

for exp in {1..25}; do
    n=$((2 ** exp))
    # Run task3
    srun -n 2 task3 $n >> task3_output.txt
done

