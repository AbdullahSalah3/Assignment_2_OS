CC = gcc
CFLAGS = -Wall -Wextra
BUILD_DIR = build

.PHONY: all fork linker loader libraries clean

all: fork linker loader

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

fork: $(BUILD_DIR)
	$(CC) $(CFLAGS) process_creation.c -o $(BUILD_DIR)/process_creation

linker: $(BUILD_DIR)
	$(CC) $(CFLAGS) file1.c file2.c -o $(BUILD_DIR)/linker_demo

loader: $(BUILD_DIR)
	$(CC) $(CFLAGS) simple_program.c -o $(BUILD_DIR)/simple_program

libraries: loader
	ldd $(BUILD_DIR)/simple_program

clean:
	rm -rf $(BUILD_DIR)
