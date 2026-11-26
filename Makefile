.PHONY: all clean debug

CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -std=c11

all: build/sysmon

build/sysmon: src/main.c
	$(CC) $(CFLAGS) -O2 -o build/sysmon src/main.c

debug: src/main.c
	$(CC) $(CFLAGS) -g -O0 -o build/sysmon src/main.c

clean:
	rm -f build/sysmon
	
run:	build/sysmon
	./build/sysmon
