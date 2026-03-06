# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names

Flovia Lee and Anant Gahlaut

## Summary

In this lab, we learned how subtraction works in digital logic and how computers represent negative numbers using complements.
We implemented a half subtractor, which subtracts two single bit inputs and produces a difference and a borrow output, helping
us understand how basic subtraction is built with logic gates. We also implemented one’s complement addition for two 4 bit numbers
using full adder from a previous lab. We created an 8 bit two’s complement converter, which flips the bits of a number and
adds one. Overall, this lab helped us understand how binary subtraction works and why two’s complement is important for performing
arithmetic operations in computers.

## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.

Some differences between the half adder and half subtractor are that, the half adder adds two bits, while the half subtractor subtracts
one bit from another. In the half adder, the outputs are the sum and the carry, where the sum is produced using XOR. In contrast, the half
subtractor outputs the difference and a borrow, which indicates when the subtraction requires borrowing from the next higher bit.

### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?

The end around carry in one’s complement makes it harder to use because if there is a carry out of the most significant bit,
it must be added back to the least significant bit of the result. This means the circuit cannot stop after the addition and
instead needs extra logic to detect the carry and feed it back into the result. This makes implementation more complicated. 

### 3 - What is the edge case and problem with Two’s Complement number representation?

The edge case with two’s complement number representation is that the most negative number cannot be represented as a positive number.
For an n bit number, the range is from −2^(n-1) to 2^(n-1) − 1, meaning there is one more negative value than positive values. Because of this,
if you try to take the two’s complement of the most negative number, it will produce the same value again. This creates an overflow edge case
when attempting to negate that number.
