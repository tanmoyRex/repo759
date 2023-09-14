#include <iostream>
#include <cstdio>

int main(int argc, char *argv[]) {
    if (argc != 2) {
        std::cerr << "Usage: " << argv[0] << " <N>" << std::endl;
        return 1;
    }

    int N;
    if (sscanf(argv[1], "%d", &N) != 1) {
        std::cerr << "Invalid input. Please enter a valid integer N." << std::endl;
        return 1;
    }

    // Print integers from 0 to N in ascending order using printf
    for (int i = 0; i <= N; ++i) {
        printf("%d ", i);
    }
    printf("\n");

    // Print integers from N to 0 in descending order using std::cout
    for (int i = N; i >= 0; --i) {
        std::cout << i;
        if (i > 0) {
            std::cout << " ";
        }
    }
    std::cout << std::endl;

    return 0;
}
