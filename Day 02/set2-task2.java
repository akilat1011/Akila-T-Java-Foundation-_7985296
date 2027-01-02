package com.hexaware;
import java.util.*;
class ClaimKey {
    String policyNumber;
    String incidentDate;

    ClaimKey(String policyNumber, String incidentDate) {
        this.policyNumber = policyNumber.replaceAll("\\s+", "").toUpperCase();
        this.incidentDate = incidentDate.trim();
    }

    @Override
    public int hashCode() {
        return Objects.hash(policyNumber, incidentDate);
    }
    @Override
    public boolean equals(Object obj) {
        if (this == obj)
            return true;

        if (obj == null || getClass() != obj.getClass())
            return false;

        ClaimKey other = (ClaimKey) obj;

        return policyNumber.equals(other.policyNumber)
                && incidentDate.equals(other.incidentDate);
    }
}

public class InsuranceClaimHashing {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        HashSet<ClaimKey> claims = new HashSet<>();

        System.out.print("Enter number of claims: ");
        int n = sc.nextInt();
        sc.nextLine();

        for (int i = 1; i <= n; i++) {

            System.out.println("Enter details for claim " + i + ":");

            System.out.print("Policy Number: ");
            String policy = sc.nextLine();

            System.out.print("Incident Date: ");
            String date = sc.nextLine();

            ClaimKey key = new ClaimKey(policy, date);

            if (claims.add(key)) {
                System.out.println("Claim added successfully.");
            } else {
                System.out.println("Duplicate claim detected.");
            }
        }

        sc.close();
    }
}
OUTPUT:
Enter number of claims: 5

Enter details for claim 1:
Policy Number: POL123
Incident Date: 2026-12-01
Claim added successfully.

Enter details for claim 2:
Policy Number: pol123
Incident Date: 2026-12-01
Duplicate claim detected.

Enter details for claim 3:
Policy Number: ABC456
Incident Date: 2026-12-02
Claim added successfully.

Enter details for claim 4:
Policy Number: ABC 456
Incident Date: 2026-12-02
Duplicate claim detected.

Enter details for claim 5:
Policy Number: XYZ789
Incident Date: 2026-12-03
Claim added successfully.

EXPLANATION:
Based on the execution results, the program successfully identifies duplicate insurance claims using the Policy Number and Incident Date. Out of five claims entered, three unique claims are added successfully, while two duplicate claims are detected. The program identifies duplicates even when policy numbers have different letter cases or extra spaces (POL123 and pol123, ABC456 and ABC 456).
The program uses a HashSet to store unique claim records. It uses equals() and hashCode() methods to compare normalized policy numbers and incident dates, ensuring duplicate claims are detected accurately. The average time complexity is O(1) per insertion, overall average time complexity is O(n), and space complexity is O(n).
