
#include <stdio.h>
#include <stdlib.h>
#include <windows.h>
#include <errno.h>
#include <limits.h>
#include <stdint.h>

// Store transactions in a contiguous array to improve
// spatial locality and reduce memory allocation overhead.
// Removing the next pointer also reduces memory usage.
struct Transaction {
    int transactionID;
    int customerID;
    double amount;
    int suspicious;
};

int main(int argc, char *argv[]) {
    int numberOfTransactions = 1000;

    // Validate the number of command-line arguments
    if (argc > 2) {
        printf("Usage: %s [number of transactions]\n", argv[0]);
        return 1;
    }

    // Validate the dataset size
    if (argc > 1) {
        char *endptr;
        errno = 0;

        long value = strtol(argv[1], &endptr, 10);

        if (errno == ERANGE || endptr == argv[1] ||
            *endptr != '\0' || value <= 0 ||
            value > INT_MAX) {
            printf("Please enter a valid positive number.\n");
            return 1;
        }

        numberOfTransactions = (int)value;
    }

    // Prevent overflow when calculating allocation size
    if ((size_t)numberOfTransactions >
        SIZE_MAX / sizeof(struct Transaction)) {
        printf("Dataset size is too large.\n");
        return 1;
    }

    int suspiciousCount = 0;

    // Set up the high-resolution timer
    LARGE_INTEGER frequency, start, end;

    if (!QueryPerformanceFrequency(&frequency) ||
        frequency.QuadPart <= 0) {
        printf("High-resolution timer is unavailable.\n");
        return 1;
    }

    // Start timing
    if (!QueryPerformanceCounter(&start)) {
        printf("Timer failed to start.\n");
        return 1;
    }

    // Allocate all transactions in one contiguous block.
    // This avoids repeated individual memory allocations.
    struct Transaction *transactions =
        malloc((size_t)numberOfTransactions *
               sizeof(struct Transaction));

    if (transactions == NULL) {
        printf("Memory allocation failed.\n");
        return 1;
    }

    // Generate transactions sequentially in the array
    for (int i = 0; i < numberOfTransactions; i++) {
        transactions[i].transactionID = i + 1;
        transactions[i].customerID = 100 + (i % 1000);
        transactions[i].amount =
            (double)((i * 37LL) % 10000);
        transactions[i].suspicious = 0;
    }

    // Sequential memory access improves spatial locality
    // and creates predictable patterns for CPU prefetching.
    for (int i = 0; i < numberOfTransactions; i++) {
        if (transactions[i].amount > 5000.00) {
            transactions[i].suspicious = 1;
            suspiciousCount++;
        }
    }

    // Stop timing
    if (!QueryPerformanceCounter(&end)) {
        printf("Timer failed to stop.\n");
        free(transactions);
        return 1;
    }

    // Calculate execution time in seconds
    double executionTime =
        (double)(end.QuadPart - start.QuadPart) /
        (double)frequency.QuadPart;

    printf("Total Transactions: %d\n",
           numberOfTransactions);

    printf("Suspicious Transactions: %d\n",
           suspiciousCount);

    printf("Execution Time: %.9f seconds\n",
           executionTime);

    printf("Transaction Structure Size: %zu bytes\n",
           sizeof(struct Transaction));

    // Release the entire array with one free call
    free(transactions);

    return 0;
}
