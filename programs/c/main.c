
#include <stdio.h>

int main() {

    int burstTimes[] = {4, 3, 2};
    int waitingTime = 0;
    int process = 1;

    for (int i = 0; i < 3; i++) {

        printf("P%d waits %d\n", process, waitingTime);

        waitingTime += burstTimes[i];
        process++;
    }

    return 0;
}
