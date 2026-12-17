package com.hexaware;
import java.util.Scanner;

public class Transaction{

    static int binaryComparisons = 0;
    static int linearComparisons = 0;

    public static int binarySearch(int[] transactions, int target) {

        int low = 0;
        int high = transactions.length - 1;

        binaryComparisons = 0;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            binaryComparisons++;

            if (transactions[mid] == target) {
                return mid;
            }

            if (transactions[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static int linearSearch(int[] transactions, int target) {

        linearComparisons = 0;

        for (int i = 0; i < transactions.length; i++) {

            linearComparisons++;

            if (transactions[i] == target) {
                return i;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[] transactions = new int[100000];

        for (int i = 0; i < transactions.length; i++) {
            transactions[i] = 100001 + i;
        }

        System.out.println("Total Transactions: " + transactions.length);

        System.out.println("Transaction IDs: "
                + transactions[0] + " to "
                + transactions[transactions.length - 1]);

        System.out.print("\nEnter Transaction ID to search: ");
        int target = sc.nextInt();

        int binaryResult = binarySearch(transactions, target);

        System.out.println("\n===== BINARY SEARCH =====");

        if (binaryResult != -1) {
            System.out.println("Transaction Found at Index: " + binaryResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        System.out.println("Number of Comparisons: " + binaryComparisons);

        int linearResult = linearSearch(transactions, target);

        System.out.println("\n===== LINEAR SEARCH =====");

        if (linearResult != -1) {
            System.out.println("Transaction Found at Index: " + linearResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        System.out.println("Number of Comparisons: " + linearComparisons);

        System.out.println("\n===== COMPARISON ANALYSIS =====");

        System.out.println("Binary Search:");
        System.out.println("Best Case: O(1)");
        System.out.println("Average Case: O(log n)");
        System.out.println("Worst Case: O(log n)");

        System.out.println("\nLinear Search:");
        System.out.println("Best Case: O(1)");
        System.out.println("Average Case: O(n)");
        System.out.println("Worst Case: O(n)");

        sc.close();
    }
}
OUTPUT:
Total Transactions: 100000
Transaction IDs: 100001 to 200000

Enter Transaction ID to search: 15000

===== BINARY SEARCH =====
Transaction Not Found
Number of Comparisons: 16

===== LINEAR SEARCH =====
Transaction Not Found
Number of Comparisons: 100000

===== COMPARISON ANALYSIS =====
Binary Search:
Best Case: O(1)
Average Case: O(log n)
Worst Case: O(log n)

Linear Search:
Best Case: O(1)
Average Case: O(n)
Worst Case: O(n)

EXPLANATION:
Based on the comparison results, Binary Search performed better than Linear Search. Binary Search required only 16 comparisons, whereas Linear Search required 100,000 comparisons to confirm that Transaction ID 15000 was not present in the dataset.
Binary Search is more efficient for large, sorted datasets because it eliminates half of the remaining elements in each iteration, whereas Linear Search checks each element one by one. Therefore, Binary Search is more suitable for searching large transaction records.
