# ECE 230L Final Project - Stopwatch and Timer

Kaden Fong and Ethan Mix

## Lab Summary

For our final project, we had to create a digital stopwatch and timer using Verilog on the Basys 3 board. We were able to reuse some of our code from Lab 11 since we already implemented a modulo 6 counter. We extended that counter to six bits so that the stopwatch could count from 0 to 59 before rolling back to 0.

For the stopwatch, we used full adders to increment the counter. We connected the enable signal to the first full adder so that it would either add 1 when running or add 0 when paused.

The timer was a bit different since we had to count down instead of up. We used XOR, AND, and NOT gates to determine which bits needed to toggle when subtracting one. We also used multiplexers to determine whether the timer should load a new value, count down, or hold its current value.

Both counters used D flip-flops with asynchronous resets, which lets us to reset the counters without having to wait for a clock edge.

## Bonus Points - Extending the Counters to Minutes

For the bonus portion of the lab, we decided to extend both the stopwatch and timer to include minutes. Instead of creating entirely new modules, we were able to reuse our existing stopwatch and timer modules.

For the stopwatch, we added a carry signal that enables the minutes counter whenever the seconds counter reaches 59. For the timer, we added a borrow signal that decrements the minutes counter and loads 59 into the seconds counter whenever the seconds reach 0 and there are still minutes remaining.

We also modified the seven-segment display to use the two previously unused digits to display the minutes.

## Demonstration Questions

### How could we change the global reset?

One thing we discussed during our demonstration was how our reset was global. Whenever we pressed the reset button, both the stopwatch and timer would reset no matter which mode we were in.

To change this, we could use a 1 to 2 demux with the reset button as the input and the mode switch as the select signal. If we were in stopwatch mode, the reset signal would only go to the stopwatch. If we were in timer mode, it would only go to the timer. This would allow us to reset either the stopwatch or timer without changing the value of the other one.

### What could we have done differently?

Besides changing the global reset, another thing we could have done differently was how we implemented the decrementing logic for the timer.

Instead of manually figuring out which bits needed to toggle using XOR, AND, and NOT gates, we could have used a subtractor. Another way of doing this would be to use two's complement and reuse the full adders that we already had from Lab 11.

Since the six-bit two's complement representation of -1 is `111111`, we could add that value to our current state to get the same result as subtracting one. We would still need to check if the timer was at 0 to prevent it from wrapping around to 63.
