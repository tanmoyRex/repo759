#include <iostream>
#include <cstdlib>
#include <ctime>
#include <mpi.h>

int main(int argc, char* argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <n>" << std::endl;
        return 1;
    }

    int n = atoi(argv[1]);

    MPI_Init(&argc, &argv);

    int rank, size;
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    if (size != 2) {
        std::cerr << "This program should be run with exactly 2 processes." << std::endl;
        MPI_Finalize();
        return 1;
    }

    float* send_buffer = new float[n];
    float* recv_buffer = new float[n];

    // Initialize send_buffer with data
    for (int i = 0; i < n; i++) {
        send_buffer[i] = static_cast<float>(i);
    }

    double start_time, end_time;

    if (rank == 0) {
        start_time = MPI_Wtime();
        MPI_Send(send_buffer, n, MPI_FLOAT, 1, 0, MPI_COMM_WORLD);
        MPI_Recv(recv_buffer, n, MPI_FLOAT, 1, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        end_time = MPI_Wtime();
    } else if (rank == 1) {
        MPI_Recv(recv_buffer, n, MPI_FLOAT, 0, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        MPI_Send(send_buffer, n, MPI_FLOAT, 0, 0, MPI_COMM_WORLD);
    }

    double elapsed_time = (end_time - start_time) * 1000.0; // Convert to milliseconds

    if (rank == 0) {
        // Communicate the timing result from rank 0 to rank 1
        MPI_Send(&elapsed_time, 1, MPI_DOUBLE, 1, 1, MPI_COMM_WORLD);
    } else if (rank == 1) {
        double total_time;
        MPI_Recv(&total_time, 1, MPI_DOUBLE, 0, 1, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        std::cout << total_time << std::endl;
    }

    delete[] send_buffer;
    delete[] recv_buffer;

    MPI_Finalize();

    return 0;
}
