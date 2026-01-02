# Simple RSA-2048

This repository contains a complete implementation of the **Fall 2025** cryptography assignment for **CSE 721: Introduction to Cryptography** at BRAC University.  
It demonstrates modular exponentiation via the repeated squaring method and a fully functional **RSA-2048** implementation using **SageMath**.

---

## 📁 Repository Contents

| File | Description |
|------|-------------|
| `repeated_1000055820.sage` | Implements **modular exponentiation** using the repeated square-and-multiply algorithm. |
| `rsa_1000055820.sage`      | Implements **RSA-2048** with key generation, encryption, decryption, and file I/O. |
| `plain.txt`                | Sample plaintext file (created during execution). |
| `cipher.txt`               | Output ciphertext file (created during encryption). |
| `key`                      | Stores the **private key** (`e`, `n`). |
| `key.pub`                  | Stores the **public key** (`d`, `n`). |
| `LICENSE`                  | MIT License file. |
| `README.md`                | This file. |

---

## 🚀 Getting Started

### 1. Install SageMath

You can install SageMath via **Conda** (recommended for Python integration):

```bash
conda create -n sage_env python=3.9
conda activate sage_env
conda install -c conda-forge sage
```

Alternatively, download from [SageMath.org](https://www.sagemath.org/).

### 2. Run the Scripts

#### 🔢 Repeated Squaring Method

```bash
sage repeated_1000055820.sage
```
- Prompts for `base, exponent, modulus`.
- Computes `(base^exponent) % modulus` efficiently.
- Includes built-in test cases.

#### 🔐 RSA-2048 Implementation

```bash
sage rsa_1000055820.sage
```
- Loads existing keys from `key` and `key.pub`, or generates new ones.
- Interactive menu:
  - `generate` → Create new RSA-2048 keys.
  - `encrypt`  → Encrypt `plain.txt` to `cipher.txt`.
  - `decrypt`  → Decrypt `cipher.txt` back to `plain.txt`.
  - `exit`     → Quit.

---

## 📝 Features

- ✅ **Modular exponentiation** using repeated square-and-multiply.
- ✅ **RSA-2048** with secure prime generation.
- ✅ **File-based I/O** for plaintext and ciphertext.
- ✅ **Key persistence** — keys are saved and reloaded automatically.
- ✅ **Character encoding** for A–Z, a–z, 0–9, and space.
- ✅ **Built-in tests** for both modules.
- ✅ **Interactive CLI** for easy operation.

---

## 📄 File Descriptions

### `repeated_1000055820.sage`
- Implements `modexp(base, exp, mod)` using the repeated squaring method.
- Includes test suite and interactive user input loop.

### `rsa_1000055820.sage`
- Implements full RSA-2048:
  - `generate_keys()`: Creates `p`, `q`, `n`, `e`, `d`.
  - `encoder()` / `decoder()`: Map text to integer blocks and back.
  - `encrypt()` / `decrypt()`: Perform RSA operations using files.
  - `load_or_generate_keys()`: Loads or creates keys.
- Supports custom filenames for plaintext/ciphertext.

### Generated Files
- `key` & `key.pub` → RSA keys.
- `plain.txt` → Input for encryption / output for decryption.
- `cipher.txt` → Output for encryption / input for decryption.

---

## 📜 License

This project is licensed under the **MIT License**.  
See the full license text in [LICENSE](./LICENSE).

---

## 👨‍💻 Author

**Md Zobayer Hasan**  
BRAC University – ID: 1000055820  
Email: md.zobayer.hasan@g.bracu.ac.bd  
Date: December 2025  

---

## 🎯 Purpose

This repository serves as a **reference implementation** for CSE 721 students.  
It demonstrates proper SageMath usage, modular exponentiation, RSA implementation, and clean code organization with docstrings and tests.

---

> ⚠️ **Academic Integrity Notice**  
> This code is shared for **educational purposes only**. Students are encouraged to understand the implementation and write their own solutions.  
> Copying directly for assignments is a violation of academic integrity policies.
