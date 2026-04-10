CC = gcc
CFLAGS = -g -Wall
TARGET = test
OBJS = test.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

test.o: test.c
	$(CC) $(CFLAGS) -c test.c

.PHONY: clean
clean:
	rm -f $(TARGET) $(OBJS)
