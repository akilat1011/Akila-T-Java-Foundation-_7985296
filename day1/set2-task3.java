package com.hexaware;
import java.time.LocalDateTime;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
class Posting {

    String transactionId;
    String accountNumber;
    double amount;
    String merchant;
    LocalDateTime timestamp;

    public Posting(String transactionId, String accountNumber,
                   double amount, String merchant, String timestamp) {

        this.transactionId = transactionId;
        this.accountNumber = accountNumber;
        this.amount = amount;
        this.merchant = merchant;
        this.timestamp = LocalDateTime.parse(timestamp);
    }

    public String toString() {
        return transactionId + " | " + accountNumber + " | "
                + amount + " | " + merchant + " | " + timestamp;
    }
}

public class DuplicatePost {

    public static void detectDuplicates(ArrayList<Posting> postings) {

        Map<String, ArrayList<Posting>> map = new HashMap<>();

        boolean duplicateFound = false;

        for (Posting p : postings) {

            String key = p.accountNumber + "|" + p.amount + "|" + p.merchant;

            map.putIfAbsent(key, new ArrayList<>());

            ArrayList<Posting> previousPostings = map.get(key);

            for (Posting old : previousPostings) {

                long seconds = Math.abs(
                        Duration.between(old.timestamp, p.timestamp).getSeconds()
                );

                if (seconds <= 60) {

                    System.out.println("Duplicate Posting Found:");
                    System.out.println("Original: " + old);
                    System.out.println("Duplicate: " + p);
                    System.out.println("Time Difference: " + seconds + " seconds");
                    System.out.println();

                    duplicateFound = true;
                }
            }

            previousPostings.add(p);
        }

        if (!duplicateFound) {
            System.out.println("No duplicate postings found.");
        }
    }

    public static void main(String[] args) {

        ArrayList<Posting> postings = new ArrayList<>();

        postings.add(new Posting("TXN101", "ACC1001", 500,
                "Amazon", "2026-12-16T10:30:00"));

        postings.add(new Posting("TXN102", "ACC1002", 800,
                "Flipkart", "2026-12-16T10:31:00"));

        postings.add(new Posting("TXN103", "ACC1001", 500,
                "Amazon", "2026-12-16T10:30:45"));

        postings.add(new Posting("TXN104", "ACC1003", 1200,
                "Myntra", "2026-12-16T10:35:00"));

        postings.add(new Posting("TXN105", "ACC1001", 500,
                "Amazon", "2026-12-16T10:32:00"));

        postings.add(new Posting("TXN106", "ACC1002", 800,
                "Flipkart", "2026-12-16T10:40:00"));

        System.out.println("===== ALL BANK POSTINGS =====");

        for (Posting p : postings) {
            System.out.println(p);
        }

        System.out.println("\n===== DUPLICATE POSTINGS =====");

        long start = System.nanoTime();

        detectDuplicates(postings);

        long end = System.nanoTime();

        System.out.println("Execution Time: " + (end - start) + " ns");

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("HashMap grouping: Average O(1) lookup");
        System.out.println("Overall time: O(n^2) worst case within a matching group");
        System.out.println("Space Complexity: O(n)");
    }
}
OUTPUT:
===== ALL BANK POSTINGS =====
TXN101 | ACC1001 | 500.0 | Amazon | 2026-12-16T10:30
TXN102 | ACC1002 | 800.0 | Flipkart | 2026-12-16T10:31
TXN103 | ACC1001 | 500.0 | Amazon | 2026-12-16T10:30:45
TXN104 | ACC1003 | 1200.0 | Myntra | 2026-12-16T10:35
TXN105 | ACC1001 | 500.0 | Amazon | 2026-12-16T10:32
TXN106 | ACC1002 | 800.0 | Flipkart | 2026-12-16T10:40

===== DUPLICATE POSTINGS =====
Duplicate Posting Found:
Original: TXN101 | ACC1001 | 500.0 | Amazon | 2026-12-16T10:30
Duplicate: TXN103 | ACC1001 | 500.0 | Amazon | 2026-12-16T10:30:45
Time Difference: 45 seconds

Execution Time: 9597600 ns

===== COMPLEXITY ANALYSIS =====
HashMap grouping: Average O(1) lookup
Overall time: O(n^2) worst case within a matching group
Space Complexity: O(n)

EXPLANATION:
Based on the execution results, the program identified one duplicate bank posting between TXN101 and TXN103. Both transactions have the same Account Number (ACC1001), Amount (500), and Merchant (Amazon), with a time difference of only 45 seconds, which is within the 60-second limit.
The program uses a HashMap to group transactions based on Account Number, Amount, and Merchant, then compares their timestamps to detect duplicates within 60 seconds. This approach efficiently groups matching transactions, with an overall worst-case time complexity of O(n²) and space complexity of O(n)
