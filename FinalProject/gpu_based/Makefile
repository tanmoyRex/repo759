all: gpu
gpu:
	nvcc -O3 main1.cu -o md51_gpu -use_fast_math
clean:
	rm md51_gpu *.out *.err
