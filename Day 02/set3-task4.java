package com.hexaware;
import java.util.Scanner;
public class DeliveryWindow {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of hours: ");
        int n = sc.nextInt();

        int[] parcels = new int[n];

        System.out.println("Enter parcel counts for each hour:");

        for (int i = 0; i < n; i++) {
            parcels[i] = sc.nextInt();
        }
        if (n < 4) {
            System.out.println("At least 4 hours of data is required.");
            sc.close();
            return;
        }

        int windowSum = 0;

        for (int i = 0; i < 4; i++) {
            windowSum += parcels[i];
        }

        int maxSum = windowSum;
        int startIndex = 0;

        for (int i = 4; i < n; i++) {

            windowSum = windowSum + parcels[i] - parcels[i - 4];

            if (windowSum > maxSum) {
                maxSum = windowSum;
                startIndex = i - 3;
            }
        }

        double average = maxSum / 4.0;

        System.out.println("Highest 4-hour window: Hour "
                + (startIndex + 1) + " to Hour " + (startIndex + 4));

        System.out.println("Total parcels: " + maxSum);

        System.out.printf("Highest average: %.2f%n", average);

        sc.close();
    }
}
OUTPUT:
Enter number of hours: 8
Enter parcel counts for each hour:
20 30 40 50 60 70 80 90

Highest 4-hour window: Hour 5 to Hour 8
Total parcels: 300
Highest average: 75.00

EXPLANATION:

Based on the execution results, the program successfully identifies the highest parcel delivery volume over a consecutive 4-hour period. Out of 8 hours, the busiest window is Hour 5 to Hour 8, with a total of 300 parcels (60 + 70 + 80 + 90). The highest average delivery volume is 75 parcels per hour.
The program uses the Sliding Window technique with a fixed window size of 4. It calculates the initial 4-hour total and then slides the window by adding the next hour's parcel count and removing the previous hour's count. This avoids repeated calculations and improves efficiency. The time complexity is O(n) and space complexity is O(n) for storing the parcel data.
