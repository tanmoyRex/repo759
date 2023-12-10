#!/usr/bin/env zsh
#SBATCH --job-name=Download1_cpu
#SBATCH --output=Download1_cpu.out
#SBATCH --error=Download1_cpu.err
#SBATCH --partition=instruction
#SBATCH --cpus-per-task=10
#SBATCH --mem=2G
#SBATCH --time=00:08:00

wget https://github.com/praetorian-code/Hob0Rules/raw/master/wordlists/rockyou.txt.gz
gzip -d rockyou.txt.gz