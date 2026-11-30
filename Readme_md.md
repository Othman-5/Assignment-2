# CSE233 - Assignment 2: Basic Forks and C Style Development

This repository contains the code examples, Makefile, written explanations, and documentation for **Assignment 2** in **Operating Systems (CSE233)** at **Alamein International University (AIU)**. The project demonstrates process creation using `fork()`, multi-file compilation and linking with `gcc`, and dynamic library loading inspection on Linux.

## Project Structure

```text
.
├── FILE1.c               # Defines the hello() function (Exercise 5)
├── FILE2.c               # Calls hello() from main() to demonstrate linking (Exercise 5)
├── process_creation.c    # Demonstrates process creation using fork() (Exercise 1)
├── simple_program.c      # Simple C program used to inspect dynamic libraries with ldd (Exercise 6)
├── Makefile              # Automates compiling, running, and cleaning all C examples
├── answers.txt           # Written explanations of Lab 5 code examples, Linker, and Loader
├── README.md             # Project documentation
└── LICENSE               # Open-source license file
```

## Prerequisites

To compile and run the examples in this repository, you need a Linux/POSIX environment with the following tools installed:

- **GCC (GNU Compiler Collection)**
- **GNU Make**
- **ldd** (usually pre-installed on Linux systems)

On Ubuntu/Debian-based distributions, install the required build tools with:

```bash
sudo apt update
sudo apt install build-essential
```

## Installation & Compilation

1. Clone this repository to your local machine:
   ```bash
   git clone <your-github-repository-url>
   cd <your-repository-folder>
   ```

2. Compile all programs using the provided `Makefile`:
   ```bash
   make
   ```

This builds three executables:
- `hello_app` (compiled and linked from `FILE1.c` and `FILE2.c`)
- `process_creation` (compiled from `process_creation.c`)
- `simple_program` (compiled from `simple_program.c`)

## Usage

### Run All Programs at Once
You can compile and run all examples sequentially using:

```bash
make run
```

### Run Programs Individually

- **Multi-file Linking Example (`FILE1.c` + `FILE2.c`):**
  ```bash
  ./hello_app
  ```
  *Expected output:*
  ```text
  Hello from file1!
  ```

- **Process Creation Example (`process_creation.c`):**
  ```bash
  ./process_creation
  ```
  *Expected output:*
  ```text
  This is the parent process. PID: <parent_pid>
  This is the child process. PID: <child_pid>
  ```

- **Simple Program & Dynamic Loader Inspection (`simple_program.c`):**
  ```bash
  ./simple_program
  ldd simple_program
  ```
  *Expected output:*
  ```text
  This is a simple program.
  ```
  *(Followed by the list of shared libraries loaded dynamically at runtime, such as `libc.so.6`.)*

### Clean Build Files
To remove compiled binaries and object files (`.o`):

```bash
make clean
```

## Documentation & Written Answers

Detailed explanations covering:
- Each C code example from **Lab 5**
- The role of the **Linker**
- The role of the **Loader**

can be found in the `answers.txt` file included in this repository.

## Contributing

This project was created as an academic assignment for CSE233. Suggestions or improvements to code style and documentation are welcome via pull requests or issues.

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.