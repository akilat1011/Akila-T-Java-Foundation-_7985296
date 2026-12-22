package com.hexaware;
import java.util.*;
public class InsuranceClaimGraph {

    private Map<String, List<String>> graph = new HashMap<>();

    void addEdge(String source, String destination) {
        graph.putIfAbsent(source, new ArrayList<>());
        graph.putIfAbsent(destination, new ArrayList<>());
        graph.get(source).add(destination);
    }

    void bfs(String start, String end) {
        Queue<String> queue = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();

        queue.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {
            String current = queue.poll();

            if (current.equals(end)) {
                List<String> path = new ArrayList<>();

                while (current != null) {
                    path.add(current);
                    current = parent.get(current);
                }

                Collections.reverse(path);

                System.out.println("Shortest Path: " + String.join(" -> ", path));
                return;
            }

            for (String neighbor : graph.getOrDefault(current, new ArrayList<>())) {
                if (!parent.containsKey(neighbor)) {
                    parent.put(neighbor, current);
                    queue.add(neighbor);
                }
            }
        }

        System.out.println("No path found.");
    }

    boolean dfs(String node, Set<String> visited, Set<String> recursionStack) {
        visited.add(node);
        recursionStack.add(node);

        for (String neighbor : graph.getOrDefault(node, new ArrayList<>())) {

            if (!visited.contains(neighbor)) {
                if (dfs(neighbor, visited, recursionStack)) {
                    return true;
                }
            } 
            else if (recursionStack.contains(neighbor)) {
                return true;
            }
        }

        recursionStack.remove(node);
        return false;
    }

    void detectCycle() {
        Set<String> visited = new HashSet<>();
        Set<String> recursionStack = new HashSet<>();

        for (String node : graph.keySet()) {
            if (!visited.contains(node)) {
                if (dfs(node, visited, recursionStack)) {
                    System.out.println("Loop detected in approval process.");
                    return;
                }
            }
        }

        System.out.println("No loop detected in approval process.");
    }

    public static void main(String[] args) {

        InsuranceClaimGraph obj = new InsuranceClaimGraph();

        obj.addEdge("Registration", "Assessment");
        obj.addEdge("Assessment", "Surveyor");
        obj.addEdge("Surveyor", "Settlement");
        obj.addEdge("Assessment", "Registration");

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter starting stage: ");
        String start = sc.nextLine();

        System.out.print("Enter destination stage: ");
        String end = sc.nextLine();

        obj.bfs(start, end);

        obj.detectCycle();

        sc.close();
    }
}
OUTPUT:
Enter starting stage: Registration
Enter destination stage: Settlement

Shortest Path: Registration -> Assessment -> Surveyor -> Settlement

Loop detected in approval process.

EXPLANATION:
Based on the execution results, the program successfully finds the shortest path in the insurance claim approval process from Registration to Settlement through Assessment and Surveyor. BFS (Breadth-First Search) identifies the shortest path using a queue. The program also detects a circular dependency in the approval process because Assessment points back to Registration.
The program uses a Graph data structure to represent the different insurance claim stages and their connections. BFS is used to find the shortest path, while DFS (Depth-First Search) is used to detect cycles using visited nodes and a recursion stack. Both algorithms have O(V + E) time complexity, where V represents vertices and E represents edges.
