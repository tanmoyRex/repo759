#!/usr/bin/env zsh
#SBATCH --job-name=run_cpu
#SBATCH --output=run_cpu.out
#SBATCH --error=run_cpu.err
#SBATCH --partition=instruction
#SBATCH --nodes=2 --cpus-per-task=20 --ntasks-per-node=1
#SBATCH --mem=12G
#SBATCH --time=00:58:00


module load mpi/openmpi
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# make clean
make

if [ $? -ne 0 ]; then
    echo "Build failed."
    exit 1
fi

HASH_TO_CRACK=e2fc714c4727ee9395f324cd2e7f331f # abcd

echo -e "\n===SERIAL==="
./md5craker1 md5 $HASH_TO_CRACK   # test abcd using openmp
echo -e "\n===PURE OPENMP==="
./md5craker_omp1 md5 $HASH_TO_CRACK   # test abcd using openmp
echo -e "\n===PURE MPI==="
mpirun -np 2 ./md5craker_mpi1 md5 $HASH_TO_CRACK # abcd using mpi
echo -e "\n===MPI + OPENMP==="
mpirun -np 2 ./md5craker_hybrid1 md5 $HASH_TO_CRACK # test abcd using mpi + openmp

# 5501462a4c13dd55a6b236ef4550e3e4 Erica
# e2fc714c4727ee9395f324cd2e7f331f abcd 
# 938c2cc0dcc05f2b68c4287040cfcf71 frog
# fa246d0262c3925617b0c72bb20eeb1d 9999