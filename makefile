all: README.md

README.md:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Date and time make was run: $$(date)" >> README.md
	echo "" >> README.md
	echo "Number of lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh | xargs)" >> README.md

.PHONY: all README.md