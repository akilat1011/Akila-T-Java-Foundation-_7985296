package com.hexaware;
import java.util.Arrays;
public class RefundCalculator {
    public static void greedyRefund(int amount, int[] denominations) {

        System.out.println("\n===== GREEDY APPROACH =====");
        int count = 0;
        System.out.println("Refund Amount: " + amount);

        for (int coin : denominations) {

            int number = amount / coin;

            if (number > 0) {
                System.out.println(coin + " x " + number);

                count += number;
                amount = amount % coin;
            }
        }

        if (amount != 0) {
            System.out.println("Exact refund cannot be given using these denominations.");
        } else {
            System.out.println("Minimum notes/coins (Greedy): " + count);
        }
    }

  
    public static void dpRefund(int amount, int[] denominations) {

        System.out.println("\n===== DYNAMIC PROGRAMMING APPROACH =====");

        int[] dp = new int[amount + 1];

        int[] lastCoin = new int[amount + 1];

        Arrays.fill(dp, Integer.MAX_VALUE);

        dp[0] = 0;

        for (int i = 1; i <= amount; i++) {

            for (int coin : denominations) {

                if (coin <= i && dp[i - coin] != Integer.MAX_VALUE) {

                    if (dp[i - coin] + 1 < dp[i]) {

                        dp[i] = dp[i - coin] + 1;

                        lastCoin[i] = coin;
                    }
                }
            }
        }

        if (dp[amount] == Integer.MAX_VALUE) {

            System.out.println("Exact refund cannot be given.");

        } else {

            System.out.println("Refund Amount: " + amount);

            System.out.println("Minimum notes/coins (DP): " + dp[amount]);

            System.out.println("Denominations used:");

            int remaining = amount;

            while (remaining > 0) {

                int coin = lastCoin[remaining];

                System.out.println(coin);

                remaining -= coin;
            }
        }
    }

    public static void main(String[] args) {


        int amount1 = 93;

        int[] denominations1 = {50, 20, 10, 5, 2, 1};

        System.out.println("========== EXAMPLE 1 ==========");

        greedyRefund(amount1, denominations1);

        dpRefund(amount1, denominations1);



        int amount2 = 6;

        int[] denominations2 = {4, 3, 1};

        System.out.println("\n========== EXAMPLE 2: GREEDY FAILURE ==========");

        System.out.println("Denominations: 4, 3, 1");
        System.out.println("Refund Amount: 6");

        greedyRefund(amount2, denominations2);

        dpRefund(amount2, denominations2);
    }
}
OUTPUT:
========== EXAMPLE 1 ==========

===== GREEDY APPROACH =====
Refund Amount: 93
50 x 1
20 x 2
2 x 1
1 x 1
Minimum notes/coins (Greedy): 5

===== DYNAMIC PROGRAMMING APPROACH =====
Refund Amount: 93
Minimum notes/coins (DP): 5
Denominations used:
50
20
20
2
1

========== EXAMPLE 2: GREEDY FAILURE ==========
Denominations: 4, 3, 1
Refund Amount: 6

===== GREEDY APPROACH =====
Refund Amount: 6
4 x 1
1 x 2
Minimum notes/coins (Greedy): 3

===== DYNAMIC PROGRAMMING APPROACH =====
Refund Amount: 6
Minimum notes/coins (DP): 2
Denominations used:
3
3

EXPLANATION:
Based on the comparison results, both Greedy and Dynamic Programming approaches produced the same minimum number of 5 notes/coins for the refund amount of 93. However, for the refund amount of 6 with denominations 4, 3, and 1, Greedy required 3 coins (4+1+1), whereas Dynamic Programming required only 2 coins (3+3).
Dynamic Programming performs better in cases where the Greedy approach fails because it considers different combinations to find the minimum number of coins, whereas Greedy always selects the largest possible denomination first. Therefore, Dynamic Programming provides the optimal solution even when Greedy does not.
