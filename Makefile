# Variables para compilación cruzada
CROSS_COMPILE = arm-linux-gnueabihf-
CC = $(CROSS_COMPILE)gcc
CFLAGS = -Wall -g
TARGET = programa_arm
OBJS = main.o operaciones.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean

# Target para verificar información del binario
info:
	file $(TARGET)
	$(CROSS_COMPILE)readelf -h $(TARGET) | grep Machine
