# FCFS Scheduling - Python

burst_times = [4, 3, 2]

waiting_time = 0

for i in range(len(burst_times)):
    print("P", i + 1, "Waiting Time =", waiting_time)

    waiting_time += burst_times[i]
