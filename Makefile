CC = gcc
CFLAGS = -Wall -Wextra -pedantic -std=c99


ifeq ($(OS),Windows_NT)
EXE = .exe
endif

all: main$(EXE) bubbleSort$(EXE)

main$(EXE): main.c
	$(CC) main.c -o $@ $(CFLAGS)

bubbleSort$(EXE): bubbleSort.c
	$(CC) bubbleSort.c -o $@ -O2 $(CFLAGS)

.PHONY: all
