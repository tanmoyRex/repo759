#!/usr/bin/env zsh
#SBATCH --job-name=FirstSlurm
#SBATCH --partition=instruction

#SBATCH --ntasks=1 --cpus-per-task=2

#SBATCH --output=FirstSlurm.out
#SBATCH --error=FirstSlurm.err
#SBATCH --time=0-00:00:10

# Print the hostname of the machine (compute node) running the job.
hostname
