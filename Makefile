PYTHON   = python
COMPILER = ../hpprime-pplcompile/src/ppl2hpprgm.py
PROJECT  = aviation.json

.PHONY: all clean

all:
	@mkdir -p build
	$(PYTHON) $(COMPILER) --project $(PROJECT)

clean:
	rm -rf build
