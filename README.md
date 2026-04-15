# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Shane Roy, Luke Wallack

## Summary
In this lab we created a finite state machine with 5 states, A - E. A finite state machine is a machine which uses
flip-flops (d flip-flops in this case) in order to store a state, and give an output in that state. It can transfer to other states based on
an input, called w, and it's current state and will hold its current state until the rising edge of the next clock pulse.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot encoding uses n flip-flops, n being the number of possible states, where one of the flip-flops is always outputting 1 and the rest are 
always outputting 0; i.e. Only one will be active at a time. This makes the combinatorial logic much easier to read and design, however it is far
less efficient in the sense that it uses many more flip-flops as n grows.
Binary encoding represents each state as a binary number, thus only need log_2(n) flip-flops. This scales better for larger values of n, however it
can potentially have invalid states if n is not a power of 2. Furthermore, binary encoding requires much more complex combinatorial logic, as each bit
of the next state and the output z must be derived (likely via k-map).

### Which method did your team find easier, and why?
One Hot encoding was much easier to make due to the simplicity of the combinatorial logic. It was very obvious to see that it was just combinations of w/~w
ANDed with the respective flip-flop's representing each state.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
If you had a very large amount of memory and did not care to waste it, One Hot would be much easier to implement. One Hot is also preferable when implementing
FSM's with few states (small n), as it is much simpler to read, debug, and implement. However, in a case where memory is limited and n is large, binary encoding
may be required to fit the FSM within the limited memory budget.
