.PHONY: example test clean

example:
	python3 build.py example.typ

test:
	python3 -m unittest discover -s tests -v
	python3 build.py example.typ

clean:
	rm -rf .typst tests/__pycache__
