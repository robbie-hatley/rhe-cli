# Libname Make File
# Written Fri Dec 18, 2026, by Robbie Hatley.

# Set vpath directories so that make can find the files it needs:
vpath %.c .
vpath %.h ../../../rhe-cli/include /usr/include

all : $(HOME)/rhe-lib/libname.a(namegen.o) $(HOME)/rhe-lib/libname.a(usename.o)
	@echo Finished processing Random Names Library.
	@echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

$(HOME)/rhe-lib/libname.a(namegen.o) : namegen.c
	gcc -std=gnu11 -Wall -pedantic -c namegen.c -O2
	ar -rU $(HOME)/rhe-lib/libname.a namegen.o
	rm namegen.o
	@echo namegen.o is now updated and archived.

$(HOME)/rhe-lib/libname.a(usename.o) : usename.c
	gcc -std=gnu11 -Wall -pedantic -c usename.c -O2
	ar -rU $(HOME)/rhe-lib/libname.a usename.o
	rm usename.o
	@echo usename.o is now updated and archived.
