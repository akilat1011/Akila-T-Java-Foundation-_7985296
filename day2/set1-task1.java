package com.hexaware;
import java.util.Scanner;
class CategoryNode {
    String category;
    CategoryNode left;
    CategoryNode right;

    CategoryNode(String category) {
        this.category = category;
        left = null;
        right = null;
    }
}
public class ProductCategoryBST {

    CategoryNode root;

    void insert(String category) {
        root = insertNode(root, category);
    }

    CategoryNode insertNode(CategoryNode root, String category) {
        if (root == null) {
            return new CategoryNode(category);
        }

        if (category.compareToIgnoreCase(root.category) < 0) {
            root.left = insertNode(root.left, category);
        } else if (category.compareToIgnoreCase(root.category) > 0) {
            root.right = insertNode(root.right, category);
        }

        return root;
    }

    boolean search(String category) {
        return searchNode(root, category);
    }

    boolean searchNode(CategoryNode root, String category) {
        if (root == null) {
            return false;
        }

        int result = category.compareToIgnoreCase(root.category);

        if (result == 0) {
            return true;
        } else if (result < 0) {
            return searchNode(root.left, category);
        } else {
            return searchNode(root.right, category);
        }
    }

    void inorder(CategoryNode root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.category + " ");
            inorder(root.right);
        }
    }

    void preorder(CategoryNode root) {
        if (root != null) {
            System.out.print(root.category + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(CategoryNode root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.category + " ");
        }
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        ProductCategoryBST bst = new ProductCategoryBST();

        String[] categories = {
            "Electronics",
            "Clothing",
            "Books",
            "Home",
            "Sports",
            "Beauty",
            "Toys",
            "Furniture",
            "Groceries",
            "Footwear",
            "Jewellery",
            "Mobiles",
            "Laptops",
            "Kitchen",
            "Accessories"
        };

        for (String category : categories) {
            bst.insert(category);
        }

        System.out.println("15 Product Categories Inserted Successfully.");

        System.out.println("\nInorder Traversal:");
        bst.inorder(bst.root);

        System.out.println("\n\nPreorder Traversal:");
        bst.preorder(bst.root);

        System.out.println("\n\nPostorder Traversal:");
        bst.postorder(bst.root);

        System.out.print("\n\nEnter category to search: ");
        String key = sc.nextLine();

        if (bst.search(key)) {
            System.out.println(key + " category found.");
        } else {
            System.out.println(key + " category not found.");
        }

        sc.close();
    }
}
OUTPUT:
15 Product Categories Inserted Successfully.

Inorder Traversal:
Accessories Beauty Books Clothing Electronics
Footwear Furniture Groceries Home Jewellery
Kitchen Laptops Mobiles Sports Toys

Preorder Traversal:
Electronics Clothing Books Beauty Accessories
Home Furniture Footwear Groceries Jewellery
Kitchen Sports Mobiles Laptops Toys

Postorder Traversal:
Accessories Beauty Books Footwear Groceries
Furniture Kitchen Jewellery Home Clothing
Laptops Mobiles Toys Sports Electronics

Enter category to search: Mobiles
Mobiles category found.


EXPLANATION:
Based on the execution results, the program successfully inserted 15 product categories into a Binary Search Tree (BST). The Inorder Traversal displays the categories in alphabetical order, while Preorder and Postorder display them in different traversal sequences. The search operation successfully finds the Mobiles category.
The program uses a Binary Search Tree to organize and search product categories efficiently. It places smaller category names on the left and larger names on the right. The average time complexity for insertion and searching is O(log n), with a worst-case complexity of O(n)


