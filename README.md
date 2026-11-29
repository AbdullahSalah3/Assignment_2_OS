
# Assignment 2

## Description

This project contains the examples and exercises from Operating Systems Lab 5. It demonstrates process creation, process control, linking, and loading.

## Lab Objectives

- Understand process creation using fork().
- Run processes in the background.
- Stop and terminate processes.
- Pause and resume processes.
- Understand how a linker combines multiple source files.
- Understand how a loader loads a program.
- Inspect shared libraries used by a program.

## Requirements

- Linux or Ubuntu
- GCC Compiler
- GNU Make

## Project Files

- `process_creation.c`: Demonstrates process creation using fork().
- `file1.c`: Contains the hello() function.
- `file2.c`: Calls the hello() function from file1.c.
- `simple_program.c`: A simple program used for the loader exercise.
- `Makefile`: Automates compilation of the programs.
- `answers.txt`: Contains the answers and explanations for Lab 5.

## Compilation

Compile all programs using:

```bash
make
```

Compile a specific example:

```bash
make fork
make linker
make loader
```

## Running the Programs

Run the process creation example:

```bash
./build/process_creation
```

Run the linker example:

```bash
./build/linker_demo
```

Run the loader example:

```bash
./build/simple_program
```

## Inspect Shared Libraries

To display the shared libraries used by the simple program:

```bash
make libraries
```

Or directly:

```bash
ldd build/simple_program
```

## Process Control Commands

Run a process in the background:

```bash
sleep 300 &
```

Display background jobs:

```bash
jobs
```

Display running processes:

```bash
ps aux | grep sleep
```

Terminate a process:

```bash
kill PID
```

Pause a process:

```bash
kill -STOP PID
```

Resume a process:

```bash
kill -CONT PID
```

Replace PID with the actual process ID.

## Clean

Remove the compiled programs:

```bash
make clean
```

## Project Structure

```text
Assignment-2/
├── process_creation.c
├── file1.c
├── file2.c
├── simple_program.c
├── Makefile
├── README.md
├── LICENSE
├── answers.txt
└── screenshots/
```

## License

This project is licensed under the MIT License.
See the LICENSE file for details.
