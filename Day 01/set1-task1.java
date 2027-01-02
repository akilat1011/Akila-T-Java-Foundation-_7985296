package com.hexaware;
import java.io.*;
import java.util.*;
class Order {

    String orderId;
    String customerId;
    double amount;
    String createdAt;

    Order(String orderId, String customerId,
          double amount, String createdAt) {

        this.orderId = orderId;
        this.customerId = customerId;
        this.amount = amount;
        this.createdAt = createdAt;
    }

    public String toString() {
        return "Order ID: " + orderId +
               "\nCustomer ID: " + customerId +
               "\nAmount: " + amount +
               "\nCreated At: " + createdAt;
    }
}

public class OrderSearch {
    static ArrayList<Order> loadOrders(String filename) {

        ArrayList<Order> orders = new ArrayList<>();

        try (BufferedReader br =
             new BufferedReader(new FileReader(filename))) {

            String line;
            int lineNumber = 0;

            while ((line = br.readLine()) != null) {

                lineNumber++;

                if (line.trim().isEmpty())
                    continue;

                String[] data = line.split(",", -1);

                if (data.length != 4)
                    continue;

                String orderId = data[0].trim()
                                      .replace("\uFEFF", "");

                String customerId = data[1].trim();

               
                if (orderId.equalsIgnoreCase("orderId") ||
                    data[2].trim().equalsIgnoreCase("amount")) {
                    continue;
                }

                try {

                    double amount =
                        Double.parseDouble(data[2].trim());

                    String createdAt = data[3].trim();

                    Order order = new Order(
                        orderId,
                        customerId,
                        amount,
                        createdAt
                    );

                    orders.add(order);

                } catch (NumberFormatException e) {

                    System.out.println(
                        "Skipping invalid row: " + lineNumber
                    );
                }
            }

            System.out.println("CSV file loaded successfully!");

        } catch (IOException e) {

            System.out.println(
                "Error reading CSV: " + e.getMessage()
            );
        }

        return orders;
    }

    static Order linearSearch(ArrayList<Order> orders,
                              String targetId) {

        for (Order order : orders) {

            if (order.orderId.equals(targetId)) {
                return order;
            }
        }

        return null;
    }

    static Order binarySearch(ArrayList<Order> orders,
                              String targetId) {

        int low = 0;
        int high = orders.size() - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            int result =
                orders.get(mid).orderId.compareTo(targetId);

            if (result == 0) {
                return orders.get(mid);
            }

            else if (result < 0) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        return null;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

       
        ArrayList<Order> orders =
            loadOrders("src/com/hexaware/orders.csv");

        System.out.println(
            "Total Orders Loaded: " + orders.size()
        );

        if (orders.isEmpty()) {
            System.out.println("No orders found!");
            sc.close();
            return;
        }

       
        ArrayList<Order> sortedOrders =
            new ArrayList<>(orders);

        sortedOrders.sort(
            Comparator.comparing(o -> o.orderId)
        );

        System.out.print("\nEnter Order ID: ");

        String targetId = sc.nextLine().trim();

        long start = System.nanoTime();

        Order linearResult =
            linearSearch(orders, targetId);

        long linearTime =
            System.nanoTime() - start;

        long binaryStart = System.nanoTime();

        Order binaryResult =
            binarySearch(sortedOrders, targetId);

        long binaryTime =
            System.nanoTime() - binaryStart;

        System.out.println("\n--- LINEAR SEARCH ---");

        if (linearResult != null) {
            System.out.println(linearResult);
        } else {
            System.out.println("Order not found!");
        }

        System.out.println(
            "Execution Time: " + linearTime + " ns"
        );

        System.out.println("\n--- BINARY SEARCH ---");

        if (binaryResult != null) {
            System.out.println(binaryResult);
        } else {
            System.out.println("Order not found!");
        }
        System.out.println(
            "Execution Time: " + binaryTime + " ns"
        );

        System.out.println("\n--- PERFORMANCE COMPARISON ---");

        System.out.println("Linear Search: O(n)");

        System.out.println("Binary Search: O(log n)");

        System.out.println(
            "Linear Search Time: " + linearTime + " ns"
        );

        System.out.println(
            "Binary Search Time: " + binaryTime + " ns"
        );

        if (linearTime > binaryTime) {

            System.out.println(
                "Binary Search is faster in this run."
            );

        } else {

            System.out.println(
                "Linear Search is faster in this run."
            );
        }

        sc.close();
    }
}
Output:
CSV file loaded successfully!
Total Orders Loaded: 5

Enter Order ID:  ORD1025

--- LINEAR SEARCH ---
Order not found!
Execution Time: 66900 ns

--- BINARY SEARCH ---
Order not found!
Execution Time: 9500 ns

--- PERFORMANCE COMPARISON ---
Linear Search: O(n)
Binary Search: O(log n)
Linear Search Time: 66900 ns
Binary Search Time: 9500 ns
Binary Search is faster in this run.

EXPLANATION:
Based on the comparison results, binary search performed better than linear search. Linear search took 66,900 ns, while binary search took only 9,500 ns. Both searches returned "Order not found" because the given Order ID (ORD1025) was not present in the CSV file.
Binary search is faster for large, sorted datasets because it eliminates half of the remaining elements in each iteration, whereas linear search checks elements one by one.


