
#include <stdio.h>
#include <stdlib.h>
#include <windows.h>
#include <errno.h>
#include <limits.h>

// Each transaction is stored in a linked list node.
// Each node requires its own allocation and next pointer.
struct Transaction {
    int transactionID;
    int customerID;
    double amount;
    int suspicious;
    struct Transaction *next;
};

// Free all nodes in the linked list
void freeTransactions(struct Transaction *head) {
    while (head != NULL) {
        struct Transaction *temp = head;
        head = head->next;
        free(temp);
    }
}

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

    struct Transaction *head = NULL;
    struct Transaction *tail = NULL;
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

    // Generate transactions using individual memory allocations
    for (int i = 0; i < numberOfTransactions; i++) {
        struct Transaction *newTransaction =
            malloc(sizeof(struct Transaction));

        if (newTransaction == NULL) {
            printf("Memory allocation failed.\n");
            freeTransactions(head);
            return 1;
        }

        newTransaction->transactionID = i + 1;
        newTransaction->customerID = 100 + (i % 1000);
        newTransaction->amount =
            (double)((i * 37LL) % 10000);
        newTransaction->suspicious = 0;
        newTransaction->next = NULL;

        if (head == NULL) {
            head = newTransaction;
        } else {
            tail->next = newTransaction;
        }

        tail = newTransaction;
    }

    // Traverse the linked list using pointers.
    // Nodes are not guaranteed to be contiguous in memory.
    struct Transaction *current = head;

    while (current != NULL) {
        if (current->amount > 5000.00) {
            current->suspicious = 1;
            suspiciousCount++;
        }

        current = current->next;
    }

    // Stop timing
    if (!QueryPerformanceCounter(&end)) {
        printf("Timer failed to stop.\n");
        freeTransactions(head);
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

    // Free all allocated memory
    freeTransactions(head);

    return 0;
}
