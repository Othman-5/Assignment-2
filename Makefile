all:
	gcc process_creation.c -o process_creation
	gcc FILE1.c FILE2.c -o output_program
	gcc simple_program.c -o simple_program

run: all
	./process_creation
	./output_program
	./simple_program
