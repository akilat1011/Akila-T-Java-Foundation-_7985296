package com.hexaware;
import java.util.Scanner;
public class PeakTrafficAnalysis {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[] requests = new int[24];

        System.out.println("Enter requests per minute for 24 hours:");

        for (int i = 0; i < 24; i++) {
            System.out.print("Hour " + i + ": ");
            requests[i] = sc.nextInt();
        }
        int windowSize = 3;
        int currentSum = 0;

        for (int i = 0; i < windowSize; i++) {
            currentSum += requests[i];
        }

        int maxSum = currentSum;
        int startIndex = 0;

        for (int i = windowSize; i < 24; i++) {

            currentSum = currentSum + requests[i]
                    - requests[i - windowSize];

            if (currentSum > maxSum) {
                maxSum = currentSum;
                startIndex = i - windowSize + 1;
            }
        }

        System.out.println("\nPEAK TRAFFIC ANALYSIS");

        System.out.println("Maximum requests in 3-hour window: " + maxSum);

        System.out.println("Busiest window: Hour " + startIndex
                + " to Hour " + (startIndex + 2));

        System.out.println("Total requests: " + maxSum);

        System.out.println("\nTime Complexity: O(n)");
        System.out.println("Space Complexity: O(n)");

        sc.close();
    }
}
OUTPUT:
Enter requests per minute for 24 hours:
Hour 0: 100
Hour 1: 120
Hour 2: 150
Hour 3: 200
Hour 4: 250
Hour 5: 300
Hour 6: 350
Hour 7: 400
Hour 8: 450
Hour 9: 500
Hour 10: 550
Hour 11: 600
Hour 12: 650
Hour 13: 700
Hour 14: 750
Hour 15: 800
Hour 16: 850
Hour 17: 900
Hour 18: 700
Hour 19: 600
Hour 20: 500
Hour 21: 400
Hour 22: 300
Hour 23: 200

PEAK TRAFFIC ANALYSIS

Maximum requests in 3-hour window: 2550
Busiest window: Hour 15 to Hour 17
Total requests: 2550

Time Complexity: O(n)
Space Complexity: O(n)

EXPLANATION:

Based on the execution results, the program successfully analyzed the request traffic for 24 hours and identified the busiest 3-hour window as Hour 15 to Hour 17, with a maximum of 2550 requests (800 + 850 + 900).
The program uses the Sliding Window technique to calculate the sum of requests for every consecutive 3-hour window. Instead of calculating each window from scratch, it adds the new hour's requests and removes the previous hour's requests, making the calculation efficient. The time complexity is O(n) and space complexity is O(n) for storing the 24-hour request data
