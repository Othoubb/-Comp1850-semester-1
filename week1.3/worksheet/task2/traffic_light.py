"""
Portfolio Task - Week 1.3
By submitting this code you are declaring that all work in this file, other than any provided template code, was written and developed by you independently.
Name:othoub
"""

states = { "red":4, "red_amber":3, "green":5, "amber":3 }

systime = 0
maxtime = int(input())  # read an integer number of steps (>0)

state = "red"

print(f"Time {systime:03} State {state}")

# Simulate the traffic light system up to time=maxtime in 1-second steps

# At the end of each step you should output the time and state using the statement on line 14
order = list(states.keys())

for systime in range(1, maxtime + 1):
    elapsed = systime
    for light in order:
        duration = states[light]
        if elapsed < duration:
            state = light
            break
        elapsed -= duration
    else:
        cycle = systime % sum(states.values())
        for light in order:
            if cycle < states[light]:
                state = light
                break
            cycle -= states[light]

    print(f"Time {systime:03} State {state}")