
#!/bin/bash

burstTimes=(4 3 2)
waitingTime=0
process=1

for burst in "${burstTimes[@]}"
do
    echo "P$process waits $waitingTime"

    waitingTime=$((waitingTime + burst))
    process=$((process + 1))
done
