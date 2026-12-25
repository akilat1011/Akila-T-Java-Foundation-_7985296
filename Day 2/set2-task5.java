package com.hexaware;
import java.util.Scanner;
public class InsuranceClaimMerge {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of claims in Region 1: ");
        int n1 = sc.nextInt();

        int[] arr1 = new int[n1];

        System.out.println("Enter sorted claim IDs for Region 1:");
        for (int i = 0; i < n1; i++) {
            arr1[i] = sc.nextInt();
        }

        System.out.print("Enter number of claims in Region 2: ");
        int n2 = sc.nextInt();

        int[] arr2 = new int[n2];

        System.out.println("Enter sorted claim IDs for Region 2:");
        for (int i = 0; i < n2; i++) {
            arr2[i] = sc.nextInt();
        }

        int[] merged = new int[n1 + n2];

        int i = 0, j = 0, k = 0;

        while (i < n1 && j < n2) {

            if (arr1[i] <= arr2[j]) {
                merged[k++] = arr1[i++];
            } else {
                merged[k++] = arr2[j++];
            }
        }

        while (i < n1) {
            merged[k++] = arr1[i++];
        }

        while (j < n2) {
            merged[k++] = arr2[j++];
        }

        System.out.println("Merged Sorted Claim IDs:");

        for (int id : merged) {
            System.out.print(id + " ");
        }

        sc.close();
    }
}
OUTPUT:
Enter number of claims in Region 1: 5
Enter sorted claim IDs for Region 1:
101 103 105 107 109

Enter number of claims in Region 2: 4
Enter sorted claim IDs for Region 2:
102 104 106 108

Merged Sorted Claim IDs:
101 102 103 104 105 106 107 108 109

EXPLANATION:
Based on the execution results, the program successfully merges two sorted arrays of insurance claim IDs from Region 1 and Region 2 into a single sorted array. Region 1 contains five claims and Region 2 contains four claims. The final merged array contains all nine claim IDs in ascending order, from 101 to 109.
The program uses the Two-Pointer technique to compare elements from both arrays and insert the smaller value into the merged array. Once one array is completely processed, the remaining elements of the other array are copied. The time complexity is O(n1 + n2) and space complexity is O(n1 + n2).
