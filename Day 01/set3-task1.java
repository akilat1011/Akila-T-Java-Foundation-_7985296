package com.hexaware;
import java.util.Random;
import java.util.Scanner;

public class PatientSearch {

    static int linearSearch(int[] patientIds, int target) {
        for (int i = 0; i < patientIds.length; i++) {
            if (patientIds[i] == target) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(int[] patientIds, int target) {
        int low = 0;
        int high = patientIds.length - 1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (patientIds[mid] == target) {
                return mid;
            } else if (patientIds[mid] < target) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        int[] patientIds = new int[20000];

        for (int i = 0; i < patientIds.length; i++) {
            patientIds[i] = 100001 + i;
        }

        int[] lookupIds = new int[1000];
        Random random = new Random(42);

        for (int i = 0; i < lookupIds.length; i++) {
            lookupIds[i] = patientIds[random.nextInt(patientIds.length)];
        }

        long linearStart = System.nanoTime();

        for (int id : lookupIds) {
            linearSearch(patientIds, id);
        }

        long linearEnd = System.nanoTime();

        long binaryStart = System.nanoTime();

        for (int id : lookupIds) {
            binarySearch(patientIds, id);
        }

        long binaryEnd = System.nanoTime();

        long linearTime = linearEnd - linearStart;
        long binaryTime = binaryEnd - binaryStart;

        System.out.println("HOSPITAL APPOINTMENT DESK");
        System.out.println("Total Patient Records: " + patientIds.length);
        System.out.println("Total Lookups: " + lookupIds.length);

        System.out.println("\nLinear Search");
        System.out.println("Time Taken: " + linearTime + " nanoseconds");
        System.out.println("Time Complexity: O(n)");

        System.out.println("\nBinary Search");
        System.out.println("Time Taken: " + binaryTime + " nanoseconds");
        System.out.println("Time Complexity: O(log n)");

        System.out.println("\nComparison");
        if (binaryTime < linearTime) {
            System.out.println("Binary Search is faster than Linear Search.");
        } else {
            System.out.println("Linear Search was faster in this run.");
        }

        System.out.println("\nReason:");
        System.out.println("Linear Search checks records one by one.");
        System.out.println("Binary Search repeatedly divides the search range into half.");
        System.out.println("Binary Search is efficient for sorted patient records.");

        sc.close();
    }
}
OUTPUT:
HOSPITAL APPOINTMENT DESK
Total Patient Records: 20000
Total Lookups: 1000

Linear Search
Time Taken: 5707300 nanoseconds
Time Complexity: O(n)

Binary Search
Time Taken: 313600 nanoseconds
Time Complexity: O(log n)

Comparison
Binary Search is faster than Linear Search.

Reason:
Linear Search checks records one by one.
Binary Search repeatedly divides the search range into half.
Binary Search is efficient for sorted patient records.

EXPLANATION:
Based on the execution results, the program searched 1,000 patient IDs among 20,000 sorted patient records. Linear Search took 5,707,300 nanoseconds, whereas Binary Search took only 313,600 nanoseconds. Therefore, Binary Search was significantly faster.
Linear Search checks patient records one by one, while Binary Search repeatedly divides the search range into half to find the target. Since the patient IDs are already sorted, Binary Search is more efficient, with O(log n) time complexity compared to Linear Search's O(n).


