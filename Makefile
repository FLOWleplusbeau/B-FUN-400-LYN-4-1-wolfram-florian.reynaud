##
## EPITECH PROJECT, 2025
## Makefile
## File description:
## Makefile
##

NAME = wolfram-exe
TARGET = wolfram

TEST_COVERAGE = test/coverage

all :
	@stack build --copy-bins
	@mv ${NAME} ${TARGET}

clean:
	@stack clean

fclean:
	@stack purge
	@rm -rf ${NAME}
	@rm -rf ${TARGET}
	@rm -rf ${TEST_COVERAGE}

re : fclean all

run :
	@stack exec pushswap-checker

tests_run: re
	@rm -rf ${TEST_COVERAGE}
	@mkdir -p ${TEST_COVERAGE}
	@stack test --coverage
	@mv $$(find . -iname "*.tix") ${TEST_COVERAGE}


.PHONY: re run fclean clean all
