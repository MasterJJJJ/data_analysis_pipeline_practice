results/isles.dat : data/isles.txt
	python scripts/wordcount.py --input_file=data/isles.txt --output_file=results/isles.dat
results/isles.png : results/isles.dat
	python scripts/plotcount.py --input_file=results/isles.dat --output_file=results/isles.png

results/abyss.dat : data/abyss.txt
	python scripts/wordcount.py --input_file=data/abyss.txt --output_file=results/abyss.dat
results/abyss.png : results/abyss.dat
	python scripts/plotcount.py --input_file=results/abyss.dat --output_file=results/abyss.png

results/sierra.dat : data/sierra.txt
	python scripts/wordcount.py --input_file=data/sierra.txt --output_file=results/sierra.dat
results/sierra.png : results/sierra.dat
	python scripts/plotcount.py --input_file=results/sierra.dat --output_file=results/sierra.png

results/last.dat : data/last.txt
	python scripts/wordcount.py --input_file=data/last.txt --output_file=results/last.dat
results/last.png : results/last.dat
	python scripts/plotcount.py --input_file=results/last.dat --output_file=results/last.png

.PHONY: all clean
all: results/isles.dat results/isles.png results/abyss.dat results/abyss.png results/sierra.dat results/sierra.png results/last.dat results/last.png
clean:
	rm -f results/isles.dat results/isles.png results/abyss.dat results/abyss.png results/sierra.dat results/sierra.png results/last.dat results/last.png
