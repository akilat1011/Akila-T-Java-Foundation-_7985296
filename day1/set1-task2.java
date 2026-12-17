package com.hexaware;
import java.io.*;
import java.util.*;

public class OrdersSorting {
    static ArrayList<Order> loadOrders(String filename) {

        ArrayList<Order> orders = new ArrayList<>();

        try (BufferedReader br =
             new BufferedReader(new FileReader(filename))) {

            String line;


            br.readLine();

            while ((line = br.readLine()) != null) {

                if (line.trim().isEmpty())
                    continue;

                String[] data = line.split(",", -1);

                if (data.length != 4)
                    continue;

                try {
                    String orderId = data[0].trim();
                    String customerId = data[1].trim();
                    double amount = Double.parseDouble(data[2].trim());
                    String createdAt = data[3].trim();

                    orders.add(new Order(
                        orderId, customerId, amount, createdAt
                    ));

                } catch (NumberFormatException e) {
                    System.out.println("Invalid CSV row skipped.");
                }
            }

        } catch (IOException e) {
            System.out.println("Error: " + e.getMessage());
        }

        return orders;
    }


   
    static void bubbleSort(ArrayList<Order> list,
                           boolean showPasses) {

        int n = list.size();

        for (int i = 0; i < n - 1; i++) {

            for (int j = 0; j < n - i - 1; j++) {

              
                if (list.get(j).amount < list.get(j + 1).amount) {

                    Order temp = list.get(j);

                    list.set(j, list.get(j + 1));

                    list.set(j + 1, temp);
                }
            }

           
            if (showPasses && i < 3) {

                System.out.println("\nPass " + (i + 1));

                for (int k = 0; k < Math.min(10, n); k++) {
                    System.out.print(
                        list.get(k).amount + " "
                    );
                }

                System.out.println();
            }
        }
    }


   

    static void mergeSort(Order[] arr, int left, int right) {

        if (left < right) {

            int mid = left + (right - left) / 2;

            mergeSort(arr, left, mid);

            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }


    static void merge(Order[] arr,
                      int left, int mid, int right) {

        int n1 = mid - left + 1;

        int n2 = right - mid;

        Order[] L = new Order[n1];

        Order[] R = new Order[n2];

        for (int i = 0; i < n1; i++)
            L[i] = arr[left + i];

        for (int j = 0; j < n2; j++)
            R[j] = arr[mid + 1 + j];

        int i = 0;
        int j = 0;
        int k = left;

       
        while (i < n1 && j < n2) {

            if (L[i].amount >= R[j].amount) {

                arr[k] = L[i];
                i++;

            } else {

                arr[k] = R[j];
                j++;
            }

            k++;
        }

        while (i < n1) {
            arr[k] = L[i];
            i++;
            k++;
        }

        while (j < n2) {
            arr[k] = R[j];
            j++;
            k++;
        }
    }


  

    static void displayOrders(ArrayList<Order> list) {

        System.out.println("\nTop 10 Orders:");

        for (int i = 0; i < Math.min(10, list.size()); i++) {

            Order o = list.get(i);

            System.out.println(
                o.orderId + " | " +
                o.customerId + " | " +
                o.amount
            );
        }
    }


 

    public static void main(String[] args) {


        ArrayList<Order> orders =
            loadOrders("src/com/hexaware/orders.csv");

        System.out.println(
            "Total Orders Loaded: " + orders.size()
        );

        if (orders.isEmpty()) {
            System.out.println("No orders found!");
            return;
        }

   
        int count = Math.min(10000, orders.size());

        ArrayList<Order> original =
            new ArrayList<>(orders.subList(0, count));

        System.out.println(
            "\nRecords used for sorting: " + count
        );




        System.out.println("\n--- BUBBLE SORT PASS TRACE ---");

        ArrayList<Order> traceList =
            new ArrayList<>(original);

        bubbleSort(traceList, true);


     

        ArrayList<Order> bubbleList =
            new ArrayList<>(original);

        long start = System.nanoTime();

        bubbleSort(bubbleList, false);

        long bubbleTime =
            System.nanoTime() - start;




        Order[] mergeArray =
            original.toArray(new Order[0]);

        long mergeStart = System.nanoTime();

        mergeSort(mergeArray, 0, mergeArray.length - 1);

        long mergeTime =
            System.nanoTime() - mergeStart;




        ArrayList<Order> builtInList =
            new ArrayList<>(original);

        long builtInStart = System.nanoTime();

        builtInList.sort(
            Comparator.comparingDouble(
                (Order o) -> o.amount
            ).reversed()
        );

        long builtInTime =
            System.nanoTime() - builtInStart;



        System.out.println("\n--- SORTING TIME COMPARISON ---");

        System.out.println(
            "Bubble Sort: " + bubbleTime + " ns"
        );

        System.out.println(
            "Merge Sort: " + mergeTime + " ns"
        );

        System.out.println(
            "Built-in Sort: " + builtInTime + " ns"
        );




        System.out.println("\n--- BUBBLE SORT RESULT ---");
        displayOrders(bubbleList);

        System.out.println("\n--- MERGE SORT RESULT ---");

        ArrayList<Order> mergeList =
            new ArrayList<>(Arrays.asList(mergeArray));

        displayOrders(mergeList);

        System.out.println("\n--- BUILT-IN SORT RESULT ---");
        displayOrders(builtInList);


        System.out.println("\n--- TIME COMPLEXITY ---");

        System.out.println("Bubble Sort: O(n^2)");

        System.out.println("Merge Sort: O(n log n)");

        System.out.println("Built-in Sort: O(n log n) worst case");

    }
}
Output:
Invalid CSV row skipped.
Total Orders Loaded: 5

Records used for sorting: 5

--- BUBBLE SORT PASS TRACE ---

Pass 1
1200.0 800.0 1500.0 2000.0 500.0 

Pass 2
1200.0 1500.0 2000.0 800.0 500.0 

Pass 3
1500.0 2000.0 1200.0 800.0 500.0 

--- SORTING TIME COMPARISON ---
Bubble Sort: 6400 ns
Merge Sort: 5100 ns
Built-in Sort: 2415500 ns

--- BUBBLE SORT RESULT ---

Top 10 Orders:
ORD1005 | CUST05 | 2000.0
ORD1004 | CUST04 | 1500.0
ORD1002 | CUST02 | 1200.0
ORD1003 | CUST03 | 800.0
ORD1001 | CUST01 | 500.0

--- MERGE SORT RESULT ---

Top 10 Orders:
ORD1005 | CUST05 | 2000.0
ORD1004 | CUST04 | 1500.0
ORD1002 | CUST02 | 1200.0
ORD1003 | CUST03 | 800.0
ORD1001 | CUST01 | 500.0

--- BUILT-IN SORT RESULT ---

Top 10 Orders:
ORD1005 | CUST05 | 2000.0
ORD1004 | CUST04 | 1500.0
ORD1002 | CUST02 | 1200.0
ORD1003 | CUST03 | 800.0
ORD1001 | CUST01 | 500.0

--- TIME COMPLEXITY ---
Bubble Sort: O(n^2)
Merge Sort: O(n log n)
Built-in Sort: O(n log n) worst case

EXPLANATION:
Based on the comparison results, Merge Sort performed better than Bubble Sort. Bubble Sort took 6400 ns, while Merge Sort took only 5100 ns. Both algorithms produced the same sorted output, arranging orders in descending order based on the amount.
Merge Sort is more efficient for large datasets because it divides the data into smaller parts, sorts them, and merges them, whereas Bubble Sort repeatedly compares and swaps adjacent elements. Built-in Sort also produced the same result but took 2415500 ns in this particular execution

