package com.hexaware;
import java.util.PriorityQueue;
import java.util.Comparator;
import java.util.Scanner;

class ProductSale {
    String productName;
    int sales;

    ProductSale(String productName, int sales) {
        this.productName = productName;
        this.sales = sales;
    }
}

public class ProductSalesAnalysis {
    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        PriorityQueue<ProductSale> minHeap =
            new PriorityQueue<>(Comparator.comparingInt(p -> p.sales));

        System.out.print("Enter number of products: ");
        int n = sc.nextInt();
        sc.nextLine();

        for (int i = 0; i < n; i++) {

            System.out.println("\nEnter Product " + (i + 1) + " Details:");

            System.out.print("Product Name: ");
            String name = sc.nextLine();

            System.out.print("Sales: ");
            int sales = sc.nextInt();
            sc.nextLine();

            ProductSale product = new ProductSale(name, sales);

            minHeap.add(product);

            if (minHeap.size() > 10) {
                minHeap.poll();
            }
        }

        ProductSale[] result = new ProductSale[minHeap.size()];

        int index = result.length - 1;

        while (!minHeap.isEmpty()) {
            result[index--] = minHeap.poll();
        }

        System.out.println("\nTOP 10 PRODUCTS BY SALES");

        for (ProductSale product : result) {
            System.out.println(product.productName +
                    " - Sales: " + product.sales);
        }

        System.out.println("\nTime Complexity: O(n log 10)");
        System.out.println("Space Complexity: O(10)");

        sc.close();
    }
}
OUTPUT:
Enter number of products: 12

Enter Product 1 Details:
Product Name: Laptop
Sales: 500

Enter Product 2 Details:
Product Name: Mobile
Sales: 900

Enter Product 3 Details:
Product Name: Tablet
Sales: 450

Enter Product 4 Details:
Product Name: Headphones
Sales: 600

Enter Product 5 Details:
Product Name: Keyboard
Sales: 200

Enter Product 6 Details:
Product Name: Monitor
Sales: 700

Enter Product 7 Details:
Product Name: Printer
Sales: 350

Enter Product 8 Details:
Product Name: Smartwatch
Sales: 1000

Enter Product 9 Details:
Product Name: Speaker
Sales: 400

Enter Product 10 Details:
Product Name: Camera
Sales: 800

Enter Product 11 Details:
Product Name: Router
Sales: 550

Enter Product 12 Details:
Product Name: Mouse
Sales: 150

TOP 10 PRODUCTS BY SALES
Smartwatch - Sales: 1000
Mobile - Sales: 900
Camera - Sales: 800
Monitor - Sales: 700
Headphones - Sales: 600
Router - Sales: 550
Laptop - Sales: 500
Tablet - Sales: 450
Speaker - Sales: 400
Printer - Sales: 350

EXPLANATION:
Based on the execution results, the program successfully identified the top 10 products based on sales from the 12 products entered. Smartwatch achieved the highest sales of 1000, followed by Mobile (900) and Camera (800). Keyboard and Mouse were excluded because they had the lowest sales.
The program uses a Min Heap (PriorityQueue) to maintain the top 10 products. Whenever more than 10 products are added, the product with the lowest sales is removed. Finally, the remaining products are displayed in descending order of sales. The time complexity is O(n log 10) and space complexity is O(10).

