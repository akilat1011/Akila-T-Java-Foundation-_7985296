package com.hexaware;
import java.util.Scanner;
public class InsuranceClaimSlidingWindow {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of days: ");
        int n = sc.nextInt();

        int[] claims = new int[n];
        System.out.println("Enter number of claims for each day:");

        for (int i = 0; i < n; i++) {
            claims[i] = sc.nextInt();
        }

        int maxLength = 0;
        int currentLength = 0;
        int start = -1;
        int maxStart = -1;

        for (int i = 0; i < n; i++) {

            if (claims[i] > 100) {

                if (currentLength == 0) {
                    start = i;
                }

                currentLength++;

                if (currentLength > maxLength) {
                    maxLength = currentLength;
                    maxStart = start;
                }

            } else {
                currentLength = 0;
            }
        }

        System.out.println("Longest consecutive days: " + maxLength);

        if (maxLength > 0) {
            System.out.println("Starting day: " + (maxStart + 1));
            System.out.println("Ending day: " + (maxStart + maxLength));
        } else {
            System.out.println("No consecutive days with claims exceeding 100.");
        }

        sc.close();
    }
}
OUTPUT:
Enter number of days: 8
Enter number of claims for each day:
80 120 150 130 90 110 140 160

Longest consecutive days: 3
Starting day: 2
Ending day: 4

EXPLANATION:
Based on the execution results, the program successfully identifies the longest consecutive period with more than 100 insurance claims per day. Out of 8 days, the longest consecutive period is 3 days, starting from Day 2 and ending on Day 4, with claim counts of 120, 150, and 130.
The program uses the Sliding Window technique to track consecutive days where claims exceed 100. It increases the current count when the condition is satisfied and resets it when the claim count is 100 or below. The time complexity is O(n) and space complexity is O(n) for storing the daily claim records.
