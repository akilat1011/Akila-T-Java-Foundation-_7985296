package com.hexaware;
import java.util.Scanner;

class Node {
    int hubCode;
    Node left, right;

    Node(int hubCode) {
        this.hubCode = hubCode;
        left = right = null;
    }
}
public class LogisticsBST {

    Node root;

    Node insert(Node root, int hubCode) {
        if (root == null) {
            return new Node(hubCode);
        }

        if (hubCode < root.hubCode) {
            root.left = insert(root.left, hubCode);
        } else if (hubCode > root.hubCode) {
            root.right = insert(root.right, hubCode);
        }

        return root;
    }

    boolean search(Node root, int hubCode) {
        if (root == null) {
            return false;
        }

        if (root.hubCode == hubCode) {
            return true;
        }

        if (hubCode < root.hubCode) {
            return search(root.left, hubCode);
        }

        return search(root.right, hubCode);
    }

    int height(Node root) {
        if (root == null) {
            return 0;
        }

        int leftHeight = height(root.left);
        int rightHeight = height(root.right);

        return 1 + Math.max(leftHeight, rightHeight);
    }

    void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.hubCode + " ");
            inorder(root.right);
        }
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);
        LogisticsBST bst = new LogisticsBST();

        System.out.print("Enter number of hubs: ");
        int n = sc.nextInt();

        System.out.println("Enter hub codes:");

        for (int i = 0; i < n; i++) {
            int code = sc.nextInt();
            bst.root = bst.insert(bst.root, code);
        }

        System.out.println("Inorder Traversal:");
        bst.inorder(bst.root);

        System.out.println("\nHeight of BST: " + bst.height(bst.root));

        System.out.print("Enter hub code to search: ");
        int key = sc.nextInt();

        if (bst.search(bst.root, key)) {
            System.out.println("Hub code " + key + " found.");
        } else {
            System.out.println("Hub code " + key + " not found.");
        }

        sc.close();
    }
}
OUTPUT:
Enter number of hubs: 6
Enter hub codes:
50 30 70 20 40 60

Inorder Traversal:
20 30 40 50 60 70

Height of BST: 3

Enter hub code to search: 40
Hub code 40 found.

EXPLANATION:

Based on the execution results, the program successfully inserts six logistics hub codes into a Binary Search Tree (BST). The Inorder Traversal displays the hub codes in ascending order (20, 30, 40, 50, 60, 70). The height of the BST is calculated as 3, indicating the maximum number of levels in the tree. The search operation also successfully finds hub code 40.
The program uses a Binary Search Tree to organize logistics hub codes, perform searching, and calculate tree height. Smaller hub codes are stored in the left subtree, while larger codes are stored in the right subtree. The average time complexity for insertion and searching is O(log n), with a worst-case complexity of O(n). Height calculation takes O(n) time.
