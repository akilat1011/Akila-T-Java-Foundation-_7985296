package com.hexaware;
import java.util.Stack;
import java.util.LinkedList;
import java.util.Queue;
class CustomStack<T> {

    private Object[] stack;
    private int top;
    private int capacity;

    public CustomStack(int size) {
        capacity = size;
        stack = new Object[capacity];
        top = -1;
    }

    public void push(T value) {
        if (top == capacity - 1) {
            System.out.println("Stack is full!");
            return;
        }

        stack[++top] = value;
    }

    @SuppressWarnings("unchecked")
    public T pop() {
        if (top == -1) {
            System.out.println("Stack is empty!");
            return null;
        }

        return (T) stack[top--];
    }

    public boolean isEmpty() {
        return top == -1;
    }
}


class CustomQueue<T> {

    private Object[] queue;
    private int front, rear, size, capacity;

    public CustomQueue(int capacity) {
        this.capacity = capacity;
        queue = new Object[capacity];
        front = 0;
        rear = -1;
        size = 0;
    }

    public void enqueue(T value) {
        if (size == capacity) {
            System.out.println("Queue is full!");
            return;
        }

        rear = (rear + 1) % capacity;
        queue[rear] = value;
        size++;
    }

    @SuppressWarnings("unchecked")
    public T dequeue() {
        if (size == 0) {
            System.out.println("Queue is empty!");
            return null;
        }

        T value = (T) queue[front];
        front = (front + 1) % capacity;
        size--;

        return value;
    }

    public boolean isEmpty() {
        return size == 0;
    }
}

public class StackQueueDemo {

    public static void main(String[] args) {



        System.out.println("===== CUSTOM STACK =====");

        CustomStack<String> customStack = new CustomStack<>(10);

        customStack.push("Order ORD101: Amount changed to 500");
        customStack.push("Order ORD102: Amount changed to 800");
        customStack.push("Order ORD103: Amount changed to 1200");

        System.out.println("Last edit: " + customStack.pop());
        System.out.println("Previous edit: " + customStack.pop());


        System.out.println("\n===== CUSTOM QUEUE =====");

        CustomQueue<String> customQueue = new CustomQueue<>(10);

        customQueue.enqueue("ORD101");
        customQueue.enqueue("ORD102");
        customQueue.enqueue("ORD103");

        System.out.println("Dispatching orders:");

        while (!customQueue.isEmpty()) {
            System.out.println("Dispatched: " + customQueue.dequeue());
        }

    

        System.out.println("\n===== BUILT-IN STACK =====");

        Stack<String> builtInStack = new Stack<>();

        builtInStack.push("Order ORD101: Amount changed to 500");
        builtInStack.push("Order ORD102: Amount changed to 800");
        builtInStack.push("Order ORD103: Amount changed to 1200");

        System.out.println("Last edit: " + builtInStack.pop());
        System.out.println("Previous edit: " + builtInStack.pop());


        System.out.println("\n===== BUILT-IN QUEUE =====");

        Queue<String> builtInQueue = new LinkedList<>();

        builtInQueue.add("ORD101");
        builtInQueue.add("ORD102");
        builtInQueue.add("ORD103");

        System.out.println("Dispatching orders:");

        while (!builtInQueue.isEmpty()) {
            System.out.println("Dispatched: " + builtInQueue.poll());
        }

        System.out.println("\n===== COMPARISON =====");

        System.out.println("Custom Stack: Uses array and manual push/pop.");
        System.out.println("Built-in Stack: Uses Java Stack collection.");

        System.out.println("Custom Queue: Uses circular array and manual enqueue/dequeue.");
        System.out.println("Built-in Queue: Uses Java Queue with LinkedList.");

        System.out.println("\nBoth implementations follow:");
        System.out.println("Stack -> LIFO (Last In, First Out)");
        System.out.println("Queue -> FIFO (First In, First Out)");
    }
}
OUTPUT:
===== CUSTOM STACK =====
Last edit: Order ORD103: Amount changed to 1200
Previous edit: Order ORD102: Amount changed to 800

===== CUSTOM QUEUE =====
Dispatching orders:
Dispatched: ORD101
Dispatched: ORD102
Dispatched: ORD103

===== BUILT-IN STACK =====
Last edit: Order ORD103: Amount changed to 1200
Previous edit: Order ORD102: Amount changed to 800

===== BUILT-IN QUEUE =====
Dispatching orders:
Dispatched: ORD101
Dispatched: ORD102
Dispatched: ORD103

===== COMPARISON =====
Custom Stack: Uses array and manual push/pop.
Built-in Stack: Uses Java Stack collection.
Custom Queue: Uses circular array and manual enqueue/dequeue.
Built-in Queue: Uses Java Queue with LinkedList.

EXPLANATION:
The program successfully demonstrates both Custom and Built-in Stack and Queue implementations. In Stack, the last inserted order edit (ORD103) is removed first, followed by ORD102, following the LIFO principle. In Queue, orders are dispatched in the same insertion order (ORD101, ORD102, ORD103), following the FIFO principle.
The Custom Stack uses an array with manual push and pop operations, while the Built-in Stack uses Java's Stack collection. Similarly, the Custom Queue uses a circular array with enqueue and dequeue operations, whereas the Built-in Queue uses Java's Queue interface with LinkedList. Both implementations produce the same output and demonstrate LIFO and FIFO operations successfully.

