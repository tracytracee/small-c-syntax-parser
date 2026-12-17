#include <stdio.h>


extern FILE *yyin;
int yyparse(void);

int main(int argc, char *argv[]) {
   
   printf("Small-C Parser - Andre Whyte\n");
   
   if (argc != 2) {
    
	 fprintf(stderr, "usage: small-c <filename>\n");
	 return 1;
    }
   
	 char *filename = argv[1];
	 yyin = fopen(filename, "r");

  if (yyin == NULL) {
	     
	  fprintf(stderr, "Error: Cannot open file '%s'\n", filename);
	  return 1;
     }

	 int result =  yyparse();

 	 fclose(yyin);
   
 	 return result;
}
