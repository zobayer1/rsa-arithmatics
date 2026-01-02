#!/usr/bin/env sage
"""Modular Exponentiation using Repeated Square-and-Multiply Method

This script computes (base ^ exp) % mod efficiently using the
repeated square-and-multiply algorithm. It reads input from the user
in the format "base, exponent, modulus" and outputs the result.

Author: Md Zobayer Hasan <md.zobayer.hasan@g.bracu.ac.bd>
ID: 1000055820
Date: 2025-12-28
License: MIT License
"""

print("Modular Exponentiation using Repeated Square-and-Multiply Method\n")


def modexp(base, exp, mod):
    """Computes (base ^ exp) % mod using successive square-and-multiply method."""

    result = 1
    base = base % mod
    while exp > 0:
        if (exp % 2) == 1:
            result = (result * base) % mod
        exp = exp >> 1
        base = (base * base) % mod
    return result


def test():
    """Test cases for the modexp function."""

    print("Running test cases...")
    assert modexp(19, 5, 119) == 66
    assert modexp(66, 77, 119) == 19
    assert modexp(12, 2, 11) == 1
    assert modexp(3314, 11, 11023) == 10260
    assert modexp(10260, 10009, 11023) == 6172
    assert modexp(30120, 9007, 211463707796206571) == 113535859035722866
    assert modexp(113535859035722866, 116402471153538991, 211463707796206571) == 30120
    print("All test cases passed!\n")


def main():
    """Interactive loop to read input from user and compute modular exponentiation."""

    print("Input base, exponent, and modulus to compute (base ^ exponent) % modulus.")
    print("Type 'exit' to quit.\n")

    print("base, exponent, modulus: ", end="")
    while True:
        user_input = input().strip()
        if user_input.lower() == 'exit':
            break
        try:
            base, exp, mod = map(int, user_input.split(','))
            if base < 0 or exp < 0 or mod <= 0:
                raise ValueError
            result = modexp(base, exp, mod)
            print(f"Result: {result}")
        except ValueError:
            print("Invalid input. Please enter positive integers separated by commas.")
        print("base, exponent, modulus: ", end="")


test()
main()
