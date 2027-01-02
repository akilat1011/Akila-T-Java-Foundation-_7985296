package com.hexaware;
import java.util.Arrays;

class BankTransaction {

    String transactionId;
    String postingDate;
    double amount;

    public BankTransaction(String transactionId, String postingDate, double amount) {
        this.transactionId = transactionId;
        this.postingDate = postingDate;
        this.amount = amount;
    }

    public String toString() {
        return transactionId + " | " + postingDate + " | " + amount;
    }
}

public class BankStatementSorting {

    public static void insertionSort(BankTransaction[] transactions) {

        for (int i = 1; i < transactions.length; i++) {

            BankTransaction key = transactions[i];
            int j = i - 1;

            while (j >= 0 &&
                    transactions[j].postingDate.compareTo(key.postingDate) > 0) {

                transactions[j + 1] = transactions[j];
                j--;
            }

            transactions[j + 1] = key;
        }
    }

    public static void mergeSort(BankTransaction[] transactions, int left, int right) {

        if (left < right) {

            int mid = (left + right) / 2;

            mergeSort(transactions, left, mid);
            mergeSort(transactions, mid + 1, right);

            merge(transactions, left, mid, right);
        }
    }

    public static void merge(BankTransaction[] transactions, int left, int mid, int right) {

        int n1 = mid - left + 1;
        int n2 = right - mid;

        BankTransaction[] L = new BankTransaction[n1];
        BankTransaction[] R = new BankTransaction[n2];

        for (int i = 0; i < n1; i++) {
            L[i] = transactions[left + i];
        }

        for (int j = 0; j < n2; j++) {
            R[j] = transactions[mid + 1 + j];
        }

        int i = 0;
        int j = 0;
        int k = left;

        while (i < n1 && j < n2) {

            if (L[i].postingDate.compareTo(R[j].postingDate) <= 0) {
                transactions[k] = L[i];
                i++;
            } else {
                transactions[k] = R[j];
                j++;
            }

            k++;
        }

        while (i < n1) {
            transactions[k] = L[i];
            i++;
            k++;
        }

        while (j < n2) {
            transactions[k] = R[j];
            j++;
            k++;
        }
    }

    public static void display(BankTransaction[] transactions) {

        for (BankTransaction t : transactions) {
            System.out.println(t);
        }
    }

    public static void main(String[] args) {

        BankTransaction[] original = {
            new BankTransaction("TXN101", "2026-12-16 10:30:00", 5000),
            new BankTransaction("TXN102", "2026-12-15 09:15:00", 2500),
            new BankTransaction("TXN103", "2026-12-16 10:30:00", 1500),
            new BankTransaction("TXN104", "2026-12-14 11:45:00", 7000),
            new BankTransaction("TXN105", "2026-12-15 09:15:00", 3000),
            new BankTransaction("TXN106", "2026-12-16 12:00:00", 4500)
        };

        BankTransaction[] insertionData = Arrays.copyOf(original, original.length);
        BankTransaction[] mergeData = Arrays.copyOf(original, original.length);

        System.out.println("===== ORIGINAL BANK STATEMENT =====");
        display(original);

        System.out.println("\n===== INSERTION SORT =====");

        long start = System.nanoTime();

        insertionSort(insertionData);

        long end = System.nanoTime();

        display(insertionData);

        System.out.println("Execution Time: " + (end - start) + " ns");

        System.out.println("\n===== MERGE SORT =====");

        start = System.nanoTime();

        mergeSort(mergeData, 0, mergeData.length - 1);

        end = System.nanoTime();

        display(mergeData);

        System.out.println("Execution Time: " + (end - start) + " ns");

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Insertion Sort:");
        System.out.println("Best Case: O(n)");
        System.out.println("Average Case: O(n^2)");
        System.out.println("Worst Case: O(n^2)");
        System.out.println("Space Complexity: O(1)");

        System.out.println("\nMerge Sort:");
        System.out.println("Best Case: O(n log n)");
        System.out.println("Average Case: O(n log n)");
        System.out.println("Worst Case: O(n log n)");
        System.out.println("Space Complexity: O(n)");

        System.out.println("\nBoth algorithms are stable.");
    }
}
OUTPUT:
===== ORIGINAL BANK STATEMENT =====
TXN101 | 2026-12-16 10:30:00 | 5000.0
TXN102 | 2026-12-15 09:15:00 | 2500.0
TXN103 | 2026-12-16 10:30:00 | 1500.0
TXN104 | 2026-12-14 11:45:00 | 7000.0
TXN105 | 2026-12-15 09:15:00 | 3000.0
TXN106 | 2026-12-16 12:00:00 | 4500.0

===== INSERTION SORT =====
TXN104 | 2026-12-14 11:45:00 | 7000.0
TXN102 | 2026-12-15 09:15:00 | 2500.0
TXN105 | 2026-12-15 09:15:00 | 3000.0
TXN101 | 2026-12-16 10:30:00 | 5000.0
TXN103 | 2026-12-16 10:30:00 | 1500.0
TXN106 | 2026-12-16 12:00:00 | 4500.0
Execution Time: 109700 ns

===== MERGE SORT =====
TXN104 | 2026-12-14 11:45:00 | 7000.0
TXN102 | 2026-12-15 09:15:00 | 2500.0
TXN105 | 2026-12-15 09:15:00 | 3000.0
TXN101 | 2026-12-16 10:30:00 | 5000.0
TXN103 | 2026-12-16 10:30:00 | 1500.0
TXN106 | 2026-12-16 12:00:00 | 4500.0
Execution Time: 16900 ns

===== COMPLEXITY ANALYSIS =====
Insertion Sort:
Best Case: O(n)
Average Case: O(n^2)
Worst Case: O(n^2)
Space Complexity: O(1)

Merge Sort:
Best Case: O(n log n)
Average Case: O(n log n)
Worst Case: O(n log n)
Space Complexity: O(n)

Both algorithms are stable.
    
EXPLANATION:
Based on the comparison results, Merge Sort performed better than Insertion Sort. Insertion Sort took 109700 ns, while Merge Sort took only 16900 ns to sort the bank transactions by posting date in ascending order. Both algorithms produced the same sorted output, maintaining the original order of transactions with identical posting dates.
Merge Sort is more efficient for larger datasets because it divides the data into smaller parts, sorts them, and merges them, whereas Insertion Sort shifts elements one by one to place them in the correct position. Therefore, Merge Sort is more suitable for sorting large bank transaction records.
