package com.hexaware;
class CustomReviewQueue {

    String[] queue;
    int front;
    int rear;
    int size;
    int capacity;
    public CustomReviewQueue(int capacity) {
        this.capacity = capacity;
        queue = new String[capacity];
        front = 0;
        rear = -1;
        size = 0;
    }

    public void enqueue(String transaction) {

        if (size == capacity) {
            System.out.println("Review Queue is Full");
            return;
        }

        rear = (rear + 1) % capacity;
        queue[rear] = transaction;
        size++;

        System.out.println("Added for Review: " + transaction);
    }

    public String dequeue() {

        if (size == 0) {
            return null;
        }

        String transaction = queue[front];
        front = (front + 1) % capacity;
        size--;

        return transaction;
    }

    public boolean isEmpty() {
        return size == 0;
    }
}

class CustomAdjustmentStack {

    String[] stack;
    int top;
    int capacity;

    public CustomAdjustmentStack(int capacity) {
        this.capacity = capacity;
        stack = new String[capacity];
        top = -1;
    }

    public void push(String adjustment) {

        if (top == capacity - 1) {
            System.out.println("Adjustment Stack is Full");
            return;
        }

        stack[++top] = adjustment;

        System.out.println("Adjustment Recorded: " + adjustment);
    }

    public String pop() {

        if (top == -1) {
            return null;
        }

        return stack[top--];
    }

    public boolean isEmpty() {
        return top == -1;
    }
}

public class ManualReview {

    public static void main(String[] args) {

        System.out.println("===== MANUAL REVIEW QUEUE =====");

        CustomReviewQueue reviewQueue = new CustomReviewQueue(10);

        reviewQueue.enqueue("TXN101 - Suspicious Payment");
        reviewQueue.enqueue("TXN102 - Large Transaction");
        reviewQueue.enqueue("TXN103 - Duplicate Payment");

        System.out.println("\nProcessing Manual Reviews:");

        while (!reviewQueue.isEmpty()) {
            System.out.println("Reviewed: " + reviewQueue.dequeue());
        }

        System.out.println("\n===== ADJUSTMENT STACK =====");

        CustomAdjustmentStack adjustmentStack =
                new CustomAdjustmentStack(10);

        adjustmentStack.push("TXN201 - Amount changed to 500");
        adjustmentStack.push("TXN202 - Amount changed to 800");
        adjustmentStack.push("TXN203 - Amount changed to 1200");

        System.out.println("\nReversing Last Adjustments:");

        while (!adjustmentStack.isEmpty()) {
            System.out.println("Reversed: " + adjustmentStack.pop());
        }

        System.out.println("\n===== COMPLEXITY ANALYSIS =====");

        System.out.println("Queue Enqueue: O(1)");
        System.out.println("Queue Dequeue: O(1)");
        System.out.println("Stack Push: O(1)");
        System.out.println("Stack Pop: O(1)");
        System.out.println("Space Complexity: O(n)");
    }
}

OUTPUT:
===== MANUAL REVIEW QUEUE =====
Added for Review: TXN101 - Suspicious Payment
Added for Review: TXN102 - Large Transaction
Added for Review: TXN103 - Duplicate Payment

Processing Manual Reviews:
Reviewed: TXN101 - Suspicious Payment
Reviewed: TXN102 - Large Transaction
Reviewed: TXN103 - Duplicate Payment

===== ADJUSTMENT STACK =====
Adjustment Recorded: TXN201 - Amount changed to 500
Adjustment Recorded: TXN202 - Amount changed to 800
Adjustment Recorded: TXN203 - Amount changed to 1200

Reversing Last Adjustments:
Reversed: TXN203 - Amount changed to 1200
Reversed: TXN202 - Amount changed to 800
Reversed: TXN201 - Amount changed to 500

===== COMPLEXITY ANALYSIS =====
Queue Enqueue: O(1)
Queue Dequeue: O(1)
Stack Push: O(1)
Stack Pop: O(1)
Space Complexity: O(n)

EXPLANATION:
Based on the execution results, the program successfully added and processed three transactions in the Manual Review Queue. The transactions were reviewed in the same order they were added (TXN101, TXN102, TXN103), following the FIFO (First In, First Out) principle. The Adjustment Stack recorded three adjustments and reversed them in the opposite order (TXN203, TXN202, TXN201), following the LIFO (Last In, First Out) principle.
The program uses a custom circular queue for manual reviews and an array-based stack for reversing adjustments. Both operations — enqueue, dequeue, push, and pop — have O(1) time complexity, with O(n) space complexity.

