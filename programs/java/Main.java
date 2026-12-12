
public class Main {
    public static void main(String[] args) {

        int[] burstTimes = {4, 3, 2};
        int waitingTime = 0;
        int process = 1;

        for (int burst : burstTimes) {

            System.out.println("P" + process + " waits " + waitingTime);

            waitingTime += burst;
            process++;
        }
    }
}
