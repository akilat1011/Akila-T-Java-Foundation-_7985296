package com.hexaware;
import java.util.Scanner;

class HospitalAppointment {
    int appointmentId;
    int urgency;
    int arrivalTime;

    HospitalAppointment(int appointmentId, int urgency, int arrivalTime) {
        this.appointmentId = appointmentId;
        this.urgency = urgency;
        this.arrivalTime = arrivalTime;
    }

    public String toString() {
        return "Appointment ID: " + appointmentId +
               ", Urgency: " + urgency +
               ", Arrival Time: " + arrivalTime;
    }
}

public class AppointmentSorting {

    static int selectionSwaps = 0;
    static int quickSwaps = 0;

    static boolean comesBefore(HospitalAppointment a, HospitalAppointment b) {
        if (a.urgency != b.urgency) {
            return a.urgency > b.urgency;
        }
        return a.arrivalTime < b.arrivalTime;
    }

    static void selectionSort(HospitalAppointment[] appointments) {
        int n = appointments.length;

        for (int i = 0; i < n - 1; i++) {
            int best = i;

            for (int j = i + 1; j < n; j++) {
                if (comesBefore(appointments[j], appointments[best])) {
                    best = j;
                }
            }

            if (best != i) {
                HospitalAppointment temp = appointments[i];
                appointments[i] = appointments[best];
                appointments[best] = temp;
                selectionSwaps++;
            }
        }
    }

    static int partition(HospitalAppointment[] appointments, int low, int high) {
        HospitalAppointment pivot = appointments[high];
        int i = low - 1;

        for (int j = low; j < high; j++) {
            if (comesBefore(appointments[j], pivot)) {
                i++;

                HospitalAppointment temp = appointments[i];
                appointments[i] = appointments[j];
                appointments[j] = temp;

                if (i != j) {
                    quickSwaps++;
                }
            }
        }

        HospitalAppointment temp = appointments[i + 1];
        appointments[i + 1] = appointments[high];
        appointments[high] = temp;

        if (i + 1 != high) {
            quickSwaps++;
        }

        return i + 1;
    }

    static void quickSort(HospitalAppointment[] appointments, int low, int high) {
        if (low < high) {
            int pivot = partition(appointments, low, high);

            quickSort(appointments, low, pivot - 1);
            quickSort(appointments, pivot + 1, high);
        }
    }

    static void display(HospitalAppointment[] appointments) {
        for (HospitalAppointment appointment : appointments) {
            System.out.println(appointment);
        }
    }

    static HospitalAppointment[] copyArray(HospitalAppointment[] original) {
        HospitalAppointment[] copy = new HospitalAppointment[original.length];

        for (int i = 0; i < original.length; i++) {
            copy[i] = new HospitalAppointment(
                original[i].appointmentId,
                original[i].urgency,
                original[i].arrivalTime
            );
        }

        return copy;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of appointments: ");
        int n = sc.nextInt();

        if (n <= 0) {
            System.out.println("Invalid number of appointments.");
            sc.close();
            return;
        }

        HospitalAppointment[] appointments = new HospitalAppointment[n];

        for (int i = 0; i < n; i++) {
            System.out.println("\nEnter details for appointment " + (i + 1));

            System.out.print("Appointment ID: ");
            int id = sc.nextInt();

            System.out.print("Urgency Level (1-5): ");
            int urgency = sc.nextInt();

            System.out.print("Arrival Time (HHMM): ");
            int arrival = sc.nextInt();

            appointments[i] = new HospitalAppointment(id, urgency, arrival);
        }

        HospitalAppointment[] selectionArray = copyArray(appointments);
        HospitalAppointment[] quickArray = copyArray(appointments);

        long selectionStart = System.nanoTime();
        selectionSort(selectionArray);
        long selectionEnd = System.nanoTime();

        long quickStart = System.nanoTime();
        quickSort(quickArray, 0, n - 1);
        long quickEnd = System.nanoTime();

        System.out.println("\nAppointments Sorted Using Selection Sort:");
        display(selectionArray);

        System.out.println("\nAppointments Sorted Using Quick Sort:");
        display(quickArray);

        System.out.println("\nPerformance Comparison:");

        System.out.println("Selection Sort Swaps: " + selectionSwaps);
        System.out.println("Selection Sort Time: " +
                           (selectionEnd - selectionStart) + " nanoseconds");

        System.out.println("\nQuick Sort Swaps: " + quickSwaps);
        System.out.println("Quick Sort Time: " +
                           (quickEnd - quickStart) + " nanoseconds");

        System.out.println("\nTime Complexity:");
        System.out.println("Selection Sort: O(n^2)");
        System.out.println("Quick Sort: Average O(n log n), Worst O(n^2)");

        sc.close();
    }
}

OUTPUT:
Enter number of appointments: 5

Enter details for appointment 1
Appointment ID: 101
Urgency Level (1-5): 3
Arrival Time (HHMM): 1030

Enter details for appointment 2
Appointment ID: 102
Urgency Level (1-5): 5
Arrival Time (HHMM): 1100

Enter details for appointment 3
Appointment ID: 103
Urgency Level (1-5): 4
Arrival Time (HHMM): 0900

Enter details for appointment 4
Appointment ID: 104
Urgency Level (1-5): 5
Arrival Time (HHMM): 0830

Enter details for appointment 5
Appointment ID: 105
Urgency Level (1-5): 3
Arrival Time (HHMM): 0800

EXPLANATION:
The program sorts five hospital appointments based on urgency level and arrival time. Appointments with higher urgency are given priority, and if two appointments have the same urgency, the one that arrived earlier is placed first.
The program compares Selection Sort and Quick Sort using the same appointment records. Selection Sort repeatedly selects the highest-priority appointment and places it in the correct position, whereas Quick Sort uses a pivot to divide and sort the appointments. Both methods produce the same sorted order. Selection Sort has O(n²) time complexity, while Quick Sort has an average time complexity of O(n log n) and worst-case O(n²).
