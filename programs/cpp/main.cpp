
#include <iostream>
using namespace std;

int main() {
    int burstTimes[] = {4, 3, 2};
    int waitingTime = 0;
    int process = 1;

    for (int burst : burstTimes) {
        cout << "P" << process << " waits " << waitingTime << endl;

        waitingTime += burst;
        process++;
    }

    return 0;
}
