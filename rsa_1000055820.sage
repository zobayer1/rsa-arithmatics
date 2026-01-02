#!/usr/bin/env sage
"""RSA-2048 Encryption and Decryption Algorithm

This script implements the RSA-2048 encryption and decryption algorithm. It includes key generation,
encryption, and decryption functions. The script reads plaintext input from the user, encrypts it
using the RSA algorithm, and then decrypts it back to verify correctness.

Assumptions:
- CharMap: 'a'-'z':1-26, 'A'-'Z':27-52, '0'-'9':53-62, space:63 (Avoiding 0)
- All other characters are ignored from the plaintext input and removed from the plaintext output.

Files:
- key: Storage for private key containing public exponent e and modulus n.
- key.pub: Storage for public key containing private exponent d and modulus n.
- plain.txt: Input plaintext file for encryption.
- cipher.txt: Output ciphertext file for encryption and input for decryption.

Author: Md Zobayer Hasan <md.zobayer.hasan@g.bracu.ac.bd>
ID: 1000055820
Date: 2025-12-28
License: MIT License
"""

from sage.all import Integer, random_prime, inverse_mod

print("RSA-2048 Encryption and Decryption Application\n")


def generate_keys():
    """Generates RSA-2048 public and private keys."""

    # Generate two distinct large prime numbers p and q
    p = random_prime(2^1024-1, proof=False, lbound=2^1023)
    q = random_prime(2^1024-1, proof=False, lbound=2^1023)
    while p == q:
        q = random_prime(2^1024-1, proof=False, lbound=2^1023)

    n = p * q
    phi_n = (p - 1) * (q - 1)

    # Randomly Choose public exponent e
    e = random_prime(2^17-1, proof=False, lbound=2^16)

    # Compute private exponent d
    d = inverse_mod(e, phi_n)

    return e, d, n


def store_generated_keys(e, d, n):
    """Stores generated RSA keys into files for later use."""
    
    with open("key", "w") as pr_key_file:
        pr_key_file.write(f"{e}\n{n}\n")
    with open("key.pub", "w") as pu_key_file:
        pu_key_file.write(f"{d}\n{n}\n")


def load_or_generate_keys():
    """Loads RSA keys from files or generates new ones if files do not exist."""
    
    try:
        with open("key", "r") as pr_key_file:
            e = Integer(pr_key_file.readline().strip())
            n = Integer(pr_key_file.readline().strip())
        with open("key.pub", "r") as pu_key_file:
            d = Integer(pu_key_file.readline().strip())
            nd = Integer(pu_key_file.readline().strip())
        if n != nd:
            raise ValueError
        print("Keys loaded from files.\n")
    except (FileNotFoundError, ValueError):
        print("Generating RSA-2048 keys...")
        e, d, n = generate_keys()
        print(f"Public key exponent e:\n{e}")
        print(f"Private key exponent d:\n{d}")
        print(f"n is {n.nbits()} bits\n")
        store_generated_keys(e, d, n)
        print("Keys generated successfully.\n")
    
    return e, d, n


def encoder(filename, block_size=10):
    """Encodes plaintext from the given file into integer blocks."""

    char_map = {chr(i + ord('a')): i + 1 for i in range(26)}
    char_map.update({chr(i + ord('A')): i + 27 for i in range(26)})
    char_map.update({chr(i + ord('0')): i + 53 for i in range(10)})
    char_map[' '] = 63
    with open(filename, "r") as file:
        plaintext = file.read().strip()
        buffer, cnt = 0, 0
        for char in plaintext:
            if char in char_map:
                buffer = buffer * 100 + char_map[char]
                cnt += 1
                if cnt == block_size:
                    yield buffer
                    buffer, cnt = 0, 0
        if cnt > 0:
            yield buffer


def decoder(filename):
    """Decodes integer blocks back into plaintext and writes to the given file."""

    with open(filename, "w") as file:
        while True:
            block = yield
            if not block:
                break
            chars = []
            while block > 0:
                code = block % 100
                block //= 100
                if 1 <= code <= 26:
                    chars.append(chr(code - 1 + ord('a')))
                elif 27 <= code <= 52:
                    chars.append(chr(code - 27 + ord('A')))
                elif 53 <= code <= 62:
                    chars.append(chr(code - 53 + ord('0')))
                elif code == 63:
                    chars.append(' ')
            file.write("".join(reversed(chars)))


def encrypt(e, n, block_size, plaintext_file="plain.txt", ciphertext_file="cipher.txt"):
    """Encrypts plaintext input from the user using the RSA public key (e, n)."""
    
    c_file = open(ciphertext_file, "w")

    for plaintext in encoder(plaintext_file, block_size=block_size):
        ciphertext = pow(plaintext, e, n)
        c_file.write(f"{ciphertext}\n")

    c_file.close()


def decrypt(d, n, block_size, ciphertext_file="cipher.txt", plaintext_file="plain.txt"):
    """Decrypts ciphertext input from the user using the RSA private key (d, n)."""

    writer = decoder(plaintext_file)
    next(writer)

    with open(ciphertext_file, "r") as c_file:
        for line in c_file:
            ciphertext = Integer(line.strip())
            plaintext_block = pow(ciphertext, d, n)
            writer.send(plaintext_block)

    writer.close()


def test():
    """Test function to verify RSA encryption and decryption correctness."""

    print("Running RSA encryption and decryption test...")
    e, d, n = generate_keys()
    block_size = 4

    # Test encryption and decryption
    test_plaintext = "Hello World 123"
    with open("plain.txt", "w") as f:
        f.write(test_plaintext)

    encrypt(e, n, block_size, "plain.txt", "cipher.txt")
    decrypt(d, n, block_size, "cipher.txt", "plain.txt")

    with open("plain.txt", "r") as f:
        decrypted_text = f.read().strip()

    assert decrypted_text == test_plaintext, "Decrypted text does not match the original plaintext!"
    print("RSA encryption and decryption test passed!\n")


def main():
    """Main function to demonstrate RSA-2048 encryption and decryption."""

    block_size = 4
    e, d, n = load_or_generate_keys()

    while True:
        user_input = input("Enter command [generate/encrypt/decrypt] (or type 'exit' to quit): ")
        if user_input.lower() == 'exit':
            break
        if user_input.lower() == 'generate':
            print("Generating RSA-2048 keys...")
            e, d, n = generate_keys()
            print(f"Public key exponent e:\n{e}")
            print(f"Private key exponent d:\n{d}")
            print(f"n is {n.nbits()} bits\n")
            store_generated_keys(e, d, n)
            print("Keys generated successfully.\n")
        elif user_input.lower() == 'encrypt':
            plaintext_file = input("Enter plaintext filename [plain.txt]: ") or "plain.txt"
            ciphertext_file = input("Enter ciphertext filename [cipher.txt]: ") or "cipher.txt"
            encrypt(e, n, block_size, plaintext_file, ciphertext_file)
            print("Encryption completed.\n")
        elif user_input.lower() == 'decrypt':
            ciphertext_file = input("Enter ciphertext filename [cipher.txt]: ") or "cipher.txt"
            plaintext_file = input("Enter plaintext filename [plain.txt]: ") or "plain.txt"
            decrypt(d, n, block_size, ciphertext_file, plaintext_file)
            print("Decryption completed.\n")
        else:
            print("Invalid command. Please enter 'generate', 'encrypt', 'decrypt', or 'exit'.")
            continue


test()
main()
