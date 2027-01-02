package com.hexaware;
import java.util.Scanner;

class Node {
    int claimId;
    Node left, right;

    Node(int claimId) {
        this.claimId = claimId;
        left = right = null;
    }
}
public class InsuranceClaimsBST {

    Node root;

    Node insert(Node root, int claimId) {
        if (root == null) {
            return new Node(claimId);
        }

        if (claimId < root.claimId) {
            root.left = insert(root.left, claimId);
        } 
        else if (claimId > root.claimId) {
            root.right = insert(root.right, claimId);
        }

        return root;
    }

    boolean search(Node root, int claimId) {
        if (root == null) {
            return false;
        }

        if (root.claimId == claimId) {
            return true;
        }

        if (claimId < root.claimId) {
            return search(root.left, claimId);
        }

        return search(root.right, claimId);
    }

    void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.claimId + " ");
            inorder(root.right);
        }
    }

    void preorder(Node root) {
        if (root != null) {
            System.out.print(root.claimId + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }

    void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.claimId + " ");
        }
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        InsuranceClaimsBST bst = new InsuranceClaimsBST();

        System.out.print("Enter number of claims: ");
        int n = sc.nextInt();

        System.out.println("Enter claim IDs:");

        for (int i = 0; i < n; i++) {
            int id = sc.nextInt();
            bst.root = bst.insert(bst.root, id);
        }

        System.out.println("\nInorder Traversal:");
        bst.inorder(bst.root);

        System.out.println("\nPreorder Traversal:");
        bst.preorder(bst.root);

        System.out.println("\nPostorder Traversal:");
        bst.postorder(bst.root);

        System.out.print("\n\nEnter claim ID to search: ");
        int key = sc.nextInt();

        if (bst.search(bst.root, key)) {
            System.out.println("Claim ID " + key + " found.");
        } else {
            System.out.println("Claim ID " + key + " not found.");
        }

        sc.close();
    }
}
OUTPUT:
Enter number of claims: 6
Enter claim IDs:
50 30 70 20 40 60

Inorder Traversal:
20 30 40 50 60 70

Preorder Traversal:
50 30 20 40 70 60

Postorder Traversal:
20 40 30 60 70 50

Enter claim ID to search: 40
Claim ID 40 found.

EXPLANATION:

Based on the execution results, the program successfully inserted six insurance claim IDs (50, 30, 70, 20, 40, 60) into a Binary Search Tree (BST). The Inorder Traversal displays the claim IDs in ascending order, while Preorder and Postorder display them in different traversal sequences. The search operation successfully finds Claim ID 40.
The program uses a Binary Search Tree to organize insurance claim IDs and perform efficient searching. Smaller claim IDs are stored in the left subtree, and larger claim IDs are stored in the right subtree. The average time complexity for insertion and searching is O(log n), with a worst-case complexity of O(n).
