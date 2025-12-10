public class array {

    public static void main(String[] args) {
        // 1. Declare and initialize an array
        int[] arr = new int[5]; // array of size 5

        // 2. Insert elements
        arr[0] = 10;
        arr[1] = 20;
        arr[2] = 30;
        arr[3] = 40;
        arr[4] = 50;

        // 3. Display the array
        System.out.println("Original array:");
        displayArray(arr);
    }

    // Method to display array elements
    public static void displayArray(int[] arr) {
        for (int i = 0; i < arr.length; i++) {
            System.out.print(arr[i] + " ");
        }
        System.out.println();
    }
}

