main: main.zig 
	zig build-exe main.zig && ./main main.py 2> main.asm

clean:
	rm main main.asm
