.PHONY: clean

%:
	cmake -S . -B "build/$@" -DTASK="$@"
	cmake --build "build/$@" --parallel
	cd "build/$@" && "./$(notdir $@)"

clean:
	rm -rf build
