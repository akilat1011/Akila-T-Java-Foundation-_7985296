package com.hexaware;
import java.util.*;
public class LogisticsGraph {

    Map<Integer, List<Integer>> graph = new HashMap<>();

    void addEdge(int source, int destination) {
        graph.putIfAbsent(source, new ArrayList<>());
        graph.putIfAbsent(destination, new ArrayList<>());

        graph.get(source).add(destination);
        graph.get(destination).add(source);
    }
    void bfs(int start, int end) {

        Queue<Integer> queue = new LinkedList<>();
        Map<Integer, Integer> parent = new HashMap<>();

        queue.add(start);
        parent.put(start, -1);

        while (!queue.isEmpty()) {

            int current = queue.poll();

            if (current == end) {
                List<Integer> path = new ArrayList<>();

                while (current != -1) {
                    path.add(current);
                    current = parent.get(current);
                }

                Collections.reverse(path);

                System.out.println("Shortest Route: " + path);
                System.out.println("Minimum Hops: " + (path.size() - 1));
                return;
            }

            for (int neighbor : graph.get(current)) {
                if (!parent.containsKey(neighbor)) {
                    parent.put(neighbor, current);
                    queue.add(neighbor);
                }
            }
        }

        System.out.println("No route found.");
    }

    void dfs(int hub, Set<Integer> visited) {

        visited.add(hub);
        System.out.print(hub + " ");

        for (int neighbor : graph.get(hub)) {
            if (!visited.contains(neighbor)) {
                dfs(neighbor, visited);
            }
        }
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        LogisticsGraph obj = new LogisticsGraph();

        obj.addEdge(1, 2);
        obj.addEdge(1, 3);
        obj.addEdge(2, 4);
        obj.addEdge(2, 5);
        obj.addEdge(3, 6);
        obj.addEdge(3, 7);
        obj.addEdge(4, 8);
        obj.addEdge(5, 9);
        obj.addEdge(6, 10);

        System.out.println("Adjacency List:");
        for (int hub : obj.graph.keySet()) {
            System.out.println(hub + " -> " + obj.graph.get(hub));
        }

        System.out.print("\nEnter starting hub: ");
        int start = sc.nextInt();

        System.out.print("Enter destination hub: ");
        int end = sc.nextInt();

        obj.bfs(start, end);

        System.out.print("\nHubs reachable from central depot: ");
        Set<Integer> visited = new HashSet<>();
        obj.dfs(1, visited);

        sc.close();
    }
}
OUTPUT:
Adjacency List:
1 -> [2, 3]
2 -> [1, 4, 5]
3 -> [1, 6, 7]
4 -> [2, 8]
5 -> [2, 9]
6 -> [3, 10]
7 -> [3]
8 -> [4]
9 -> [5]
10 -> [6]

Enter starting hub: 1
Enter destination hub: 8

Shortest Route: [1, 2, 4, 8]
Minimum Hops: 3

Hubs reachable from central depot: 1 2 4 8 5 9 3 6 10 7

EXPLANATION:

Based on the execution results, the program successfully represents the logistics network using a Graph data structure with an adjacency list. BFS (Breadth-First Search) finds the shortest route from Hub 1 to Hub 8 as 1 → 2 → 4 → 8, requiring a minimum of 3 hops. DFS (Depth-First Search) visits all 10 hubs reachable from the central depot (Hub 1).
The program uses BFS to find the shortest route by exploring neighboring hubs level by level and DFS to traverse all connected hubs using recursion. Both algorithms have O(V + E) time complexity, where V represents the number of hubs (vertices) and E represents the connections (edges)
