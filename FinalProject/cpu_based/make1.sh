#!/usr/bin/env zsh

#SBATCH --job-name=make_cpu
#SBATCH --output=make_cpu.out
#SBATCH --error=make_cpu.err
#SBATCH --partition=instruction
#SBATCH --gres=gpu:2 -c 1
#SBATCH --mem=12G
#SBATCH --time=00:58:00
# module load cuda
rm md5_gpu
make

./md5craker 2a21e2561359ebf2fb2d634ee7837a8e # Nvidia
./md5craker 4ca4f434da0ea97ebff27833d69728d3 # weekend 224 using 512 thread, 150 using 768 thread
#./md5craker b49fe33a2152c077d827c0d3db7e68a7 # jaychou
./md5craker 938c2cc0dcc05f2b68c4287040cfcf71 # frog
./md5craker 40687c8206d15373954d8b27c6724f62 # Jack
./md5craker 5501462a4c13dd55a6b236ef4550e3e4 # Erica

