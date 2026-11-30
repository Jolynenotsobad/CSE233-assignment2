CC = gcc
CFLAGS = -Wall -Wextra -g

TARGETS = process_creation output_program simple_program

.PHONY: all run clean

all: $(TARGETS)

process_creation: process_creation.c
	$(CC) $(CFLAGS) $< -o $@

output_program: file1.c file2.c
	$(CC) $(CFLAGS) $^ -o $@

simple_program: simple_program.c
	$(CC) $(CFLAGS) $< -o $@

run: all
	@echo "=== Running process_creation ==="
	./process_creation
	@echo "=== Running output_program ==="
	./output_program
	@echo "=== Running simple_program ==="
	./simple_program
	@echo "=== Shared libraries (ldd simple_program) ==="
	ldd simple_program

clean:
	rm -f $(TARGETS)
