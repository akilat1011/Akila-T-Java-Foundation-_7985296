package com.hexaware;
import java.util.*;
public class MicroserviceDeployment {

    static class Graph {
        int vertices;
        ArrayList<Integer>[] adj;
        Graph(int vertices) {
            this.vertices = vertices;
            adj = new ArrayList[vertices];

            for (int i = 0; i < vertices; i++) {
                adj[i] = new ArrayList<>();
            }
        }
        void addEdge(int from, int to) {
            adj[from].add(to);
        }

        void bfsDeployment(String[] services) {
            int[] indegree = new int[vertices];

            for (int i = 0; i < vertices; i++) {
                for (int next : adj[i]) {
                    indegree[next]++;
                }
            }

            Queue<Integer> queue = new LinkedList<>();

            for (int i = 0; i < vertices; i++) {
                if (indegree[i] == 0) {
                    queue.add(i);
                }
            }

            int count = 0;

            System.out.println("\nDeployment Order using BFS:");

            while (!queue.isEmpty()) {
                int current = queue.poll();

                System.out.print(services[current] + " ");
                count++;

                for (int next : adj[current]) {
                    indegree[next]--;

                    if (indegree[next] == 0) {
                        queue.add(next);
                    }
                }
            }

            if (count != vertices) {
                System.out.println("\nCircular dependency detected!");
            } else {
                System.out.println("\nValid deployment order generated.");
            }
        }

        boolean dfsCycleDetection(int vertex, int[] visited, int[] path) {
            visited[vertex] = 1;
            path[vertex] = 1;

            for (int next : adj[vertex]) {
                if (path[next] == 1) {
                    return true;
                }

                if (visited[next] == 0 &&
                    dfsCycleDetection(next, visited, path)) {
                    return true;
                }
            }

            path[vertex] = 0;
            return false;
        }

        boolean hasCycle() {
            int[] visited = new int[vertices];
            int[] path = new int[vertices];

            for (int i = 0; i < vertices; i++) {
                if (visited[i] == 0 &&
                    dfsCycleDetection(i, visited, path)) {
                    return true;
                }
            }

            return false;
        }
    }

    public static void main(String[] args) {

        String[] services = {
            "Cart",
            "Pricing",
            "Inventory",
            "Payment",
            "Shipping",
            "Notification"
        };

        Graph graph = new Graph(6);

        graph.addEdge(0, 1);
        graph.addEdge(1, 2);
        graph.addEdge(2, 3);
        graph.addEdge(3, 4);
        graph.addEdge(4, 5);

        System.out.println("MICROSERVICE DEPLOYMENT");

        graph.bfsDeployment(services);

        System.out.println("\nCycle Detection using DFS:");

        if (graph.hasCycle()) {
            System.out.println("Circular dependency exists.");
        } else {
            System.out.println("No circular dependency found.");
        }

        System.out.println("\nTesting Circular Dependency:");

        Graph circularGraph = new Graph(3);

        circularGraph.addEdge(0, 1);
        circularGraph.addEdge(1, 2);
        circularGraph.addEdge(2, 0);

        if (circularGraph.hasCycle()) {
            System.out.println("Circular dependency detected!");
        } else {
            System.out.println("No circular dependency found.");
        }
    }
}
OUTPUT:
MICROSERVICE DEPLOYMENT

Deployment Order using BFS:
Cart Pricing Inventory Payment Shipping Notification
Valid deployment order generated.

Cycle Detection using DFS:
No circular dependency found.

Testing Circular Dependency:
Circular dependency detected!

EXPLANATION:
Based on the execution results, the program successfully determines the deployment order of six microservices: Cart, Pricing, Inventory, Payment, Shipping, and Notification. BFS (Breadth-First Search) generates a valid deployment order based on service dependencies. DFS (Depth-First Search) confirms that the original graph has no circular dependency. When a separate graph with a circular dependency is tested, the program successfully detects the cycle.
The program uses a Graph data structure to represent microservice dependencies. BFS uses indegree values and a queue to determine the deployment sequence, while DFS uses recursion to detect circular dependencies. Both algorithms have O(V + E) time complexity, where V represents vertices and E represents edges
