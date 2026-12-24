# Linux Kingdom Build System

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -std=c11

# Source file
SRC = src/main.c

# Output executable
TARGET = build/kingdom

# Default target
all: $(TARGET)

# Compile the application
$(TARGET): $(SRC)
	mkdir -p build
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

# Build and run the application
run: $(TARGET)
	./$(TARGET)

# Remove generated executable
clean:
	rm -f $(TARGET)

# Declare non-file targets
.PHONY: all run clean
