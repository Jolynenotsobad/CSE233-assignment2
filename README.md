
Practice programs, shell process-control workflows, linker/loader exercises, and build automation for Operating Systems (CSE233) assignment 2.

## Description

This repository contains the C examples and command workflows from assignment 2:
- **Process Creation (`process_creation.c`)**: Demonstrates `fork()` and `getpid()` to distinguish parent and child processes.
- **Process Control (`sleep`, `jobs`, `ps`, `kill`)**: Covers running background jobs, locating PIDs, stopping/resuming with `SIGSTOP`/`SIGCONT`, and terminating processes.
- **Linker Exercise (`file1.c`, `file2.c`)**: Compiles and links multi-file C code into `output_program`.
- **Loader Exercise (`simple_program.c`)**: Builds `simple_program` and inspects dynamic library dependencies with `ldd`.
- **Written Answers (`answers.txt`)**: Detailed explanations of each lab exercise, linke and loader.


### Dependencies

- Linux 
- **GCC** (`sudo apt update && sudo apt install -y build-essential`)
- **Make** and **ldd** (pre-installed on most Linux distributions)

### Installing

Clone the repository and enter the project directory:

```bash
git clone https://github.com/<your-username>/cse233-assignment2.git
cd cse233-assignment2
```

## Executing program

Build and run all C programs and check dynamic dependencies with `ldd`:

```bash
make run
```

To run individual binaries after building with `make`:

```bash
./process_creation
./output_program
./simple_program
ldd simple_program
```

To practice background and signal commands:

```bash
sleep 300 &
jobs
ps aux | grep sleep
kill -STOP <PID>
kill -CONT <PID>
kill <PID>
```

## Help

Run `make clean` to remove compiled binaries before rebuilding:

```bash
make clean && make
```

## Authors

- Abdelrahman Bassem — CSE233 Operating Systems assignment 2

## License

This project is licensed under the MIT License - see the `LICENSE` file for details.
