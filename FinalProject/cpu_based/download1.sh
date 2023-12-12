#!/usr/bin/env zsh

#SBATCH --job-name=Download1_cpu
#SBATCH --output=Download1_cpu.out
#SBATCH --error=Download1_cpu.err
#SBATCH --partition=instruction
#SBATCH --cpus-per-task=10
#SBATCH --mem=2G
#SBATCH --time=00:08:00

set -e

# Check if wget and gzip are installed
command -v wget >/dev/null 2>&1 || { echo >&2 "wget not installed. Aborting."; exit 1; }
command -v gzip >/dev/null 2>&1 || { echo >&2 "gzip not installed. Aborting."; exit 1; }



wget https://github.com/praetorian-code/Hob0Rules/raw/master/wordlists/rockyou.txt.gz
gzip -d rockyou.txt.gz
