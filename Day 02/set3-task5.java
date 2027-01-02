package com.hexaware;
import java.util.Scanner;
public class HubCodePalindrome {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter route description: ");
        String route = sc.nextLine();

        String cleaned = route.replaceAll("[^a-zA-Z0-9]", "")
                              .toLowerCase();

        int left = 0;
        int right = cleaned.length() - 1;
        boolean isPalindrome = true;

        while (left < right) {

            if (cleaned.charAt(left) != cleaned.charAt(right)) {
                isPalindrome = false;
                break;
            }

            left++;
            right--;
        }

        if (isPalindrome) {
            System.out.println("Route description is a palindrome.");
        } else {
            System.out.println("Route description is not a palindrome.");
        }

        sc.close();
    }
}
OUTPUT:
Enter route description: HUB01-ABC-10BUH
Route description is a palindrome.

EXPLANATION:

Based on the execution results, the program successfully verifies whether the given route description HUB01-ABC-10BUH is a palindrome. It removes special characters, converts the remaining text to lowercase, and compares characters from both ends. Since the characters match in reverse order, the program confirms that the route description is a palindrome.
The program uses the Two-Pointer technique, where one pointer starts from the beginning and the other from the end of the cleaned string. The time complexity is O(n) and space complexity is O(n) for storing the cleaned string.
