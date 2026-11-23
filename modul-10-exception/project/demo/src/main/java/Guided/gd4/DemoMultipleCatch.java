package Guided.gd4;

public class DemoMultipleCatch {
    public static void main(String[] args) {
        try {
            int x = 0;
            int y = 100/x;

            int[] arr = {10,11,12};
            y = arr[x];

            System.out.println("Tidak ada eksepsi");

        } catch (ArithmeticException e) {
            System.out.println("Exception karena tidak bisa dibagi dengan 0");  
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Terjadi eksepsi");
        }
        System.out.println("Program selesai");
    }
}
