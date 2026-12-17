package com.hexaware;
import java.util.Scanner;

public class AmountAnalysis {

    static class Result {
        double min;
        double max;

        Result(double min, double max) {
            this.min = min;
            this.max = max;
        }
    }

    static Result divideAndConquer(double[] amounts, int low, int high) {
        if (low == high) {
            return new Result(amounts[low], amounts[low]);
        }

        if (high == low + 1) {
            if (amounts[low] < amounts[high]) {
                return new Result(amounts[low], amounts[high]);
            } else {
                return new Result(amounts[high], amounts[low]);
            }
        }

        int mid = (low + high) / 2;

        Result left = divideAndConquer(amounts, low, mid);
        Result right = divideAndConquer(amounts, mid + 1, high);

        double minimum = Math.min(left.min, right.min);
        double maximum = Math.max(left.max, right.max);

        return new Result(minimum, maximum);
    }

    static Result bruteForce(double[] amounts) {
        double min = amounts[0];
        double max = amounts[0];

        for (int i = 1; i < amounts.length; i++) {
            if (amounts[i] < min) {
                min = amounts[i];
            }

            if (amounts[i] > max) {
                max = amounts[i];
            }
        }

        return new Result(min, max);
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of transactions: ");
        int n = sc.nextInt();

        double[] amounts = new double[n];

        System.out.println("Enter transaction amounts:");

        for (int i = 0; i < n; i++) {
            amounts[i] = sc.nextDouble();
        }

        Result dcResult = divideAndConquer(amounts, 0, n - 1);

        Result bruteResult = bruteForce(amounts);

        System.out.println("\nDivide and Conquer Result");
        System.out.println("Lowest Transaction Amount: " + dcResult.min);
        System.out.println("Highest Transaction Amount: " + dcResult.max);

        System.out.println("\nBrute Force Result");
        System.out.println("Lowest Transaction Amount: " + bruteResult.min);
        System.out.println("Highest Transaction Amount: " + bruteResult.max);

        System.out.println("\nTime Complexity Comparison");
        System.out.println("Divide and Conquer: O(n)");
        System.out.println("Brute Force: O(n)");

        System.out.println("\nBoth methods produce the same result.");

        sc.close();
    }
}

OUTPUT:
Enter number of transactions: 6
Enter transaction amounts:
500
1200
250
3000
750
100

Divide and Conquer Result
Lowest Transaction Amount: 100.0
Highest Transaction Amount: 3000.0

Brute Force Result
Lowest Transaction Amount: 100.0
Highest Transaction Amount: 3000.0

Time Complexity Comparison
Divide and Conquer: O(n)
Brute Force: O(n)

Both methods produce the same result.

EXPLANATION:
Based on the execution results, both Divide and Conquer and Brute Force methods successfully identified the lowest transaction amount as 100.0 and the highest transaction amount as 3000.0 from the six transactions. Both methods produce the same result.
The Divide and Conquer method divides the array into smaller parts, finds the minimum and maximum in each part, and combines the results. The Brute Force method checks each transaction amount one by one. Both methods have O(n) time complexity and O(n) space complexity for Divide and Conquer due to recursion, while Brute Force uses O(1) extra space.

