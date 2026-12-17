package com.hexaware;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeFormatterBuilder;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Set;

public class DuplicateOrderDetection {

   
    public static ArrayList<Order> loadOrders(String filename) {

        ArrayList<Order> orders = new ArrayList<>();

        try (BufferedReader br = new BufferedReader(new FileReader(filename))) {

            String line;
            boolean firstLine = true;

            while ((line = br.readLine()) != null) {

                if (firstLine) {
                    firstLine = false;
                    continue;
                }

                String[] data = line.split(",");

                if (data.length != 4) {
                    System.out.println("Invalid row skipped.");
                    continue;
                }

                try {
                    String orderId = data[0].trim();
                    String customerId = data[1].trim();
                    double amount = Double.parseDouble(data[2].trim());
                    String createdAt = data[3].trim();

                    Order order = new Order(
                            orderId,
                            customerId,
                            amount,
                            createdAt
                    );

                    orders.add(order);

                } catch (Exception e) {
                    System.out.println("Invalid row skipped.");
                }
            }

        } catch (IOException e) {
            System.out.println("Error reading CSV file: " + e.getMessage());
        }

        return orders;
    }

  
    public static void detectDuplicates(ArrayList<Order> orders) {

        Set<String> seen = new HashSet<>();

        DateTimeFormatter formatter = new DateTimeFormatterBuilder()
                .appendPattern("yyyy-MM-dd HH:mm")
                .optionalStart()
                .appendPattern(":ss")
                .optionalEnd()
                .toFormatter();

        boolean duplicateFound = false;

        for (Order order : orders) {

            try {
                LocalDateTime dateTime = LocalDateTime.parse(
                        order.createdAt.trim(), formatter
                );

                // Consider only year, month, day, hour and minute
                LocalDateTime minute = dateTime.truncatedTo(ChronoUnit.MINUTES);

                String key = order.customerId + "|"
                        + order.amount + "|"
                        + minute;

                if (!seen.add(key)) {

                    System.out.println("Duplicate Order Found:");
                    System.out.println(order);

                    duplicateFound = true;
                }

            } catch (Exception e) {
                System.out.println("Invalid date format for Order ID: "
                        + order.orderId);
            }
        }

        if (!duplicateFound) {
            System.out.println("No duplicate orders found.");
        }
    }

    public static void main(String[] args) {

        String filename = "src/com/hexaware/orders.csv";

        ArrayList<Order> orders = loadOrders(filename);

        System.out.println("Total Orders Loaded: " + orders.size());

        System.out.println("\n--- DUPLICATE ORDERS ---");

        long startTime = System.nanoTime();

        detectDuplicates(orders);

        long endTime = System.nanoTime();

        System.out.println("\nExecution Time: "
                + (endTime - startTime) + " ns");

        System.out.println("\n--- COMPLEXITY ANALYSIS ---");
        System.out.println("Time Complexity: O(n) average");
        System.out.println("Space Complexity: O(n)");
    }
}
OUTPUT:
Invalid row skipped.
Total Orders Loaded: 5

--- DUPLICATE ORDERS ---
Invalid date format for Order ID: ORD1005
No duplicate orders found.

Execution Time: 16836300 ns

--- COMPLEXITY ANALYSIS ---
Time Complexity: O(n) average
Space Complexity: O(n)

EXPLANATION:
Based on the execution results, the program loaded 5 valid orders from the CSV file. No duplicate orders were found. Order ID ORD1005 had an invalid date format, so it was skipped during duplicate detection.
The program uses a HashSet to identify duplicates by comparing Customer ID, Order Amount, and Order Creation Date and Time up to the minute. HashSet provides efficient duplicate detection with an average time complexity of O(n) and space complexity of O(n).
