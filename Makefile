.PHONY: example example-zh test clean

example:
	python3 build.py example.typ

example-zh:
	python3 build.py example-zh.typ

test:
	python3 -m unittest discover -s tests -v
	python3 build.py example.typ
	python3 build.py example-zh.typ

clean:
	rm -rf .typst tests/__pycache__
