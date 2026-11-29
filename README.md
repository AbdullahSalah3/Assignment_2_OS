# Assignment 2

## Description

This project contains the examples and exercises from Operating Systems Lab 5. It demonstrates process creation, process control, linking, and loading.

## Lab Objectives

- Understand process creation using `fork()`.
- Run processes in the background.
- Stop and terminate processes.
- Pause and resume processes.
- Understand how a linker combines multiple source files.
- Understand how a loader loads a program into memory.
- Inspect the shared libraries used by a program.

## Requirements

- Linux or Ubuntu
- GCC compiler
- GNU Make

## Project Files

- `process_creation.c`: Demonstrates process creation using `fork()`.
- `file1.c`: Contains the `hello()` function.
- `file2.c`: Contains `main()` and calls `hello()` from `file1.c`.
- `simple_program.c`: A simple program used for the loader exercise.
- `Makefile`: Automates the compilation of the programs.
- `MyAnswers.txt`: Contains the answers and explanations for Lab 5.
- `Screenshots/`: Screenshots of compiling and running the programs.
- `LICENSE`: MIT License.

## Installation

Clone the repository and move into its folder:

```
git clone https://github.com/AbdullahSalah3/Assignment_2_OS.git
cd Assignment_2_OS
```

Compile all programs:

```
make
```

Compile a specific example:

```
make fork
make linker
make loader
```

The compiled programs are placed in the `build/` folder.

## Usage

Run the process creation example:

```
./build/process_creation
```

Run the linker example (expected output: `Hello from file1!`):

```
./build/linker_demo
```

Run the loader example (expected output: `This is a simple program.`):

```
./build/simple_program
```

### Inspect Shared Libraries

Display the shared libraries used by the simple program:

```
make libraries
```

Or directly:

```
ldd build/simple_program
```

### Process Control Commands

Run a process in the background:

```
sleep 300 &
```

Display background jobs:

```
jobs
```

Display running processes:

```
ps aux | grep sleep
```

Terminate a process:

```
kill PID
```

Pause a process:

```
kill -STOP PID
```

Resume a process:

```
kill -CONT PID
```

Replace `PID` with the actual process ID.

### Clean

Remove the compiled programs:

```
make clean
```

## Project Structure

```
Assignment_2_OS/
├── process_creation.c
├── file1.c
├── file2.c
├── simple_program.c
├── Makefile
├── README.md
├── LICENSE
├── MyAnswers.txt
└── Screenshots/
```

## Author

Abdullah Salah

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
