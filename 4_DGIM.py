# Practical 4 - DGIM Algorithm Implementation
# Approximate count of 1’s in a stream window

import math

def dgim(stream, window_size):
    buckets = []
    timestamp = 0
    for bit in stream:
        timestamp += 1
        if bit == '1':
            buckets.append((timestamp, 1))
            while len(buckets) >= 3 and buckets[-1][1] == buckets[-2][1] == buckets[-3][1]:
                new_bucket = (buckets[-2][0], buckets[-2][1]*2)
                buckets.pop(-1)
                buckets.pop(-1)
                buckets.append(new_bucket)
        while buckets and timestamp - buckets[0][0] >= window_size:
            buckets.pop(0)
    total = 0
    for i in range(len(buckets)):
        if i == 0:
            total += buckets[i][1] / 2
        else:
            total += buckets[i][1]
    return total

stream = "1011010110011101"
window_size = 10
print("Stream:", stream)
print("Approximate 1's in last", window_size, "bits =", dgim(stream, window_size))
