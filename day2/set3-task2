package com.hexaware;
import java.util.*;
public class ParcelTracking {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        HashMap<String, String> parcelMap = new HashMap<>();
        HashSet<String> scannedParcels = new HashSet<>();

        System.out.print("Enter number of parcels: ");
        int n = sc.nextInt();
        sc.nextLine();

        for (int i = 1; i <= n; i++) {

            System.out.print("Enter tracking number: ");
            String tracking = sc.nextLine();

            System.out.print("Enter hub code: ");
            String hub = sc.nextLine();

            parcelMap.put(tracking, hub);

            String scanKey = tracking + "-" + hub;

            if (!scannedParcels.add(scanKey)) {
                System.out.println("Duplicate scan detected for parcel " + tracking + " at hub " + hub);
            } else {
                System.out.println("Parcel scanned successfully.");
            }
        }

        System.out.println("\nParcel Tracking Details:");

        for (Map.Entry<String, String> entry : parcelMap.entrySet()) {
            System.out.println("Tracking Number: " + entry.getKey()
                    + ", Hub Code: " + entry.getValue());
        }

        sc.close();
    }
}
OUTPUT:
Enter number of parcels: 5

Enter tracking number: TR101
Enter hub code: HUB01
Parcel scanned successfully.

Enter tracking number: TR102
Enter hub code: HUB02
Parcel scanned successfully.

Enter tracking number: TR101
Enter hub code: HUB01
Duplicate scan detected for parcel TR101 at hub HUB01

Enter tracking number: TR103
Enter hub code: HUB01
Parcel scanned successfully.

Enter tracking number: TR102
Enter hub code: HUB03
Parcel scanned successfully.

Parcel Tracking Details:
Tracking Number: TR101, Hub Code: HUB01
Tracking Number: TR102, Hub Code: HUB03
Tracking Number: TR103, Hub Code: HUB01

EXPLANATION:

Based on the execution results, the program successfully tracks five parcel scanning entries using tracking numbers and hub codes. It detects a duplicate scan for parcel TR101 at HUB01 and displays a warning. The final tracking details show three unique tracking numbers (TR101, TR102, TR103) with their latest hub codes. For TR102, HUB03 replaces the previously stored HUB02 because the HashMap updates the value for an existing key.
The program uses a HashMap to store parcel tracking numbers and their corresponding hub codes, and a HashSet to detect duplicate scans based on the combination of tracking number and hub code. Both provide average O(1) lookup and insertion time complexity, with O(n) space complexity.
