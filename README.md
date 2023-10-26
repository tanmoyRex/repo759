# repo759

# Intro

This repo is the project for ME 759 Homeworks and Projects

## Euler
Euler Commands and notations

### Access Token-Gitlab:
>> glpat-psansBz1AhBTWoWsKqWv

### Connecting to Euler:

>> ssh mhassan22@euler.engr.wisc.edu

### @euler-login means on login node, never do anything here

### Run Code in Euler using:

>> sbatch task4.sh

### View All Running Jobs:
>> squeue 

### Fecth Specific Job status
>> sacct -j 420310

### Cancel Jobs: scancel <job_id> command cancels job
>> scancel 406049

### Transfer file to Euler: 

>> scp /path/to/src username@euler.wacc.wisc.edu:~/path/to/dest

### Tranfer form Euler [ in the host computer, not remote ]:

file:
>> scp mhassan22@euler.wacc.wisc.edu:~/path/to/src path/to/dest

>>example:  scp mhassan22@euler.wacc.wisc.edu:~/repo759/HW03/output_512_threads.txt C:\Users\tanmo\Downloads

folder/directory:
>> scp -r mhassan22@euler.wacc.wisc.edu:~/path/to/src path/to/dest
>>example:  scp -r mhassan22@euler.wacc.wisc.edu:~/repo759/HW05 I:\

### Git Clone to Euler
>> git clone https://git.doit.wisc.edu/MHASSAN22/repo759.git

## Git Force pull
 >> git reset --hard
 >> git clean -fd
 >> git pull

## License
Probably will end up in MIT lisence.

## Project status
Ongoing
