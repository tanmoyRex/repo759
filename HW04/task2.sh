#!/bin/bash
#SBATCH --job-name=task2_job
#SBATCH --output=task2_output.log
#SBATCH --partition=your_partition_name
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --gres=gpu:1
#SBATCH --time=your_time_limit

# Load the CUDA module
module load cuda

# Define the range of n values (2^10 to 2^29)
for exp in {10..29}; do
    n=$((2 ** exp))
    R=128

    # Run task2 for threads_per_block = 1024
    threads_per_block=1024
    ./task2 $n $R $threads_per_block >> output_${n}_1024.txt

    # Run task2 for double the number of threads_per_block
    threads_per_block=$((2 * 1024))
    ./task2 $n $R $threads_per_block >> output_${n}_2048.txt
done

# Unload the CUDA module (if necessary)
# module unload cuda
