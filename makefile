small-c : small-c-main.c lex.yy.c small-c.tab.c small-c.tab.h
	gcc small-c-main.c lex.yy.c small-c.tab.c -o small-c

lex.yy.c : small-c.l small-c.tab.h
	flex small-c.l

small-c.tab.c : small-c.y
	bison -d small-c.y

small-c.tab.h : small-c.tab.c
	@test -f small-c.tab.h || bison -d small-c.y
