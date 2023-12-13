#!/usr/bin/env zsh
#SBATCH --job-name=run_cpu
#SBATCH --output=run_cpu.log
#SBATCH --error=run_cpu.txt
#SBATCH --partition=instruction
#SBATCH --nodes=2 --cpus-per-task=20 --ntasks-per-node=1
#SBATCH --mem=12G
#SBATCH --time=00:58:00

module load mpi/openmpi
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

# make clean
make

TARGET_HASH=fa246d0262c3925617b0c72bb20eeb1d #9999

echo -e "\n===Single Threaded Execution==="
./md5craker md5 $TARGET_HASH   # testing with single threaded version
echo -e "\n===Multithreaded Execution (OpenMP)==="
./md5craker_omp md5 $TARGET_HASH   # testing with OpenMP version

run_test() {
    echo -e "\n===$1==="
    $2 md5 $TARGET_HASH
}

run_test "PURE MPI" "mpirun -np 2 ./md5craker_mpi"
run_test "MPI + OPENMP" "mpirun -np 2 ./md5craker_hybrid"


# 5f4dcc3b5aa765d61d8327deb882cf99 password
# 938c2cc0dcc05f2b68c4287040cfcf71 frog
# fa246d0262c3925617b0c72bb20eeb1d 9999
# 5501462a4c13dd55a6b236ef4550e3e4 Erica
# e2fc714c4727ee9395f324cd2e7f331f abcd #!/usr/bin/env zsh
#SBATCH --job-name=run_cpu
#SBATCH --output=run_cpu.out
#SBATCH --error=run_cpu.err
#SBATCH --partition=instruction
#SBATCH --nodes=2 --cpus-per-task=20 --ntasks-per-node=1
#SBATCH --mem=12G
#SBATCH --time=00:58:00


module load mpi/openmpi
module load nvidia/cuda/11.8.0 gcc/.11.3.0_cuda

TARGET_HASH=fa246d0262c3925617b0c72bb20eeb1d #9999

# make clean
make

echo -e "\n===SERIAL Attack==="
./md5craker md5 $TARGET_HASH   
echo -e "\n===PURE OPENMP Attack==="
./md5craker_omp md5 $TARGET_HASH   
echo -e "\n===PURE MPI Attack==="
mpirun -np 2 ./md5craker_mpi md5 $TARGET_HASH 
echo -e "\n===MPI + OPENMP Attack==="
mpirun -np 2 ./md5craker_hybrid md5 $TARGET_HASH 

# 5f4dcc3b5aa765d61d8327deb882cf99 password
# 938c2cc0dcc05f2b68c4287040cfcf71 frog
# fa246d0262c3925617b0c72bb20eeb1d 9999
# 5501462a4c13dd55a6b236ef4550e3e4 Erica
# e2fc714c4727ee9395f324cd2e7f331f abcd 