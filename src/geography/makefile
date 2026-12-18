# Geography Make File
# Written by Robbie Hatley.
# Edited:
#    Sat Apr 05, 2025 - Wrote it.
#    Thu Dec 18, 2026 - Changed to "../../" syntax.

# Set collection name:
COLLECTION := Geography

# Set the exe directory so that gcc & g++ know where to write to:
EXSUFF := geography

# Set vpath directories so that make can find the files it needs:
vpath %.c      .
vpath %.cism   .
vpath %.cpp    .
vpath %.cppism .
vpath %.h      ../../include /usr/include
vpath %.hpp    ../../include /usr/include

# ALL        = list of all *.exe files corresponding to the *.c and *.cpp files in current directory.
# C_PROGRAMS = list of all *.exe files corresponding to the *.c           files in current directory.
# X_PROGRAMS = list of all *.exe files corresponding to the         *.cpp files in current directory.
ALL        = $(shell ../../scripts/util/make-all-list.pl)
C_PROGRAMS = $(shell ../../scripts/util/make-c-list.pl)
X_PROGRAMS = $(shell ../../scripts/util/make-x-list.pl)

#  ******************************************************************************
#  *                                                                            *
#  *  All of the actual compilation is done via the pattern rules in maketail:  *
#  *                                                                            *
#  ******************************************************************************

# Include maketail:
include ../maketail

