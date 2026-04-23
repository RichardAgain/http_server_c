TARGET := bin/server
SRC := src/main.c src/test.c
OUT := out/main.o out/test.o

default: $(TARGET)

clean:
	rm -f out/*.o
	rm -f bin/*

$(TARGET): $(OUT)
	gcc out/*.o -o $(TARGET)

$(OUT): $(SRC)
	gcc -o out/main.o -Iinc src/main.c -c
	gcc -o out/test.o -Iinc src/test.c -c