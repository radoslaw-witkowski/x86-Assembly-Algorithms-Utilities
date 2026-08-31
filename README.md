# x86 Assembly Algorithms & Utilities

Collection of algorithms and utility procedures implemented in **32-bit x86 Assembly** using **MASM** and the **Irvine32** library.

The project contains search algorithms, text-processing routines and simple cryptographic utilities, together with a test program demonstrating their usage.

## Features

### Search Algorithms

Implemented in `MultiSearch.asm`:

- Linear Search
- Linear Search with Sentinel
- Binary Search

The search procedures operate on arrays of 32-bit integers and return the index of the matching element.

Binary Search expects the input array to be sorted in ascending order.

### Cryptography

The project contains three simple encryption approaches.

#### Caesar Cipher

Implemented in `CaesarCipher.asm`.

- Classic Caesar cipher
- Supports uppercase `A-Z`
- Supports lowercase `a-z`
- Preserves letter case
- Non-alphabetic characters remain unchanged
- Shift values are normalized to the range `0-25`

Example with a shift of `3`:

```text
ABC xyz
↓
DEF abc
```

#### Byte Shift Cipher

Implemented in `CryptoLib.asm`.

- Adds a fixed value to every byte during encryption
- Subtracts the same value during decryption
- Operates directly on byte values

This is intentionally separate from the classic Caesar cipher because it shifts raw byte values rather than alphabet positions.

#### Repeating-Key XOR

Also implemented in `CryptoLib.asm`.

- XOR-based encryption
- Repeating multi-byte key
- Same operation is used for encryption and decryption

### Text Processing

Implemented in `TextFormatter.asm`:

- `RemoveSpaces` – removes spaces from a string
- `ToUpper` – converts ASCII lowercase letters to uppercase
- `ToLower` – converts ASCII uppercase letters to lowercase
- `CapitalizeWords` – capitalizes the first letter of each word and converts remaining uppercase letters to lowercase

### Test Program

`TestMain.asm` demonstrates all major procedures included in the project:

- Caesar encryption and decryption
- Byte Shift encryption and decryption
- Repeating-Key XOR encryption and decryption
- Text formatting operations
- Linear Search
- Sentinel Search
- Binary Search

The search tests also include successful and unsuccessful lookups, including the last element of the array.

## Project Structure

```text
.
├── CaesarCipher.asm
├── CryptoLib.asm
├── MultiSearch.asm
├── TextFormatter.asm
├── TestMain.asm
└── README.md
```

## Technologies

- x86 Assembly
- 32-bit architecture
- MASM
- Irvine32

## Architecture

This project targets **32-bit x86**, not x86-64.

It uses 32-bit x86 registers and the Irvine32 library.

## Building the Project

### Requirements

- MASM-compatible development environment
- Irvine32 library
- 32-bit x86 build configuration

Add all `.asm` source files to a MASM project configured for **32-bit x86** and ensure that `Irvine32.inc` and the required Irvine libraries are available to the assembler and linker.

`TestMain.asm` contains the program entry point:

```asm
END main
```

The remaining source files provide external procedures used by the test program.

## Example Search Results

For the test array:

```text
1, 3, 5, 7, 9, 11, 13
```

the demonstration program includes searches such as:

```text
LinearSearch (7)          -> index 3
SentinelSearch (9)        -> index 4
SentinelSearch (13)       -> index 6
SentinelSearch (8)        -> not found
BinarySearch (11)         -> index 5
BinarySearch (12)         -> not found
```

## Notes

The project focuses on low-level implementations of fundamental algorithms and string operations.

The cryptographic routines are intended for educational purposes and algorithm demonstrations rather than real-world security applications.

## Author

Radosław Witkowski
