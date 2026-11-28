%{
    #include "Java.tab.h"
%}

%%

"," {return COMMA;}

";" {return SC;}

[0-9]+ {return NUMBER;}

"class" {return CLASS;}

"public" {return PUBLIC;}

"static" {return STATIC;}

"void" {return VOID;}

"main" {return MAIN;}

"String" {return STRING;}

"args" {return ARGS;}

"{" {return LC;}

"}" {return RC;}

"(" {return LB;}

")" {return RB;}

"[" {return LSQ;}

"]" {return RSQ;}

"==" {return DEQ;}

"<=" {return LEQ;}

">=" {return GTQ;}

"<" {return LET;}

">" {return GRT;}

"!=" {return NEQ;}

"package" {return PACKAGE;}

"import" {return IMPORT;}

"interface" {return INTERFACE;}

"extends" {return EXTENDS;}

"implements" {return IMPLEMENTS;}

"Integer" {return INTEGER;}

"Float" {return FLOAT;}

"int" {return INT;}

"char" {return CHAR;}

"float" {return FLOAT;}

"long" {return LONG;}

"double" {return DOUBLE;}

"boolean" {return BOOLEAN;}

"=" {return EQUAL;}

"new" {return NEW;}

"private" {return PRIVATE;}

"protected" {return PROTECTED;}

"try" {return TRY;}

"catch" {return CATCH;}

"finally" {return FINALLY;}

"arithmeticexception" {return ARITHMETICEXCEPTION;}

"arrayindexoutofboundsexpcetion" {return ARRAYINDEXOUTOFBOUNDSEXCEPTION;}

"nullpointerexception" {return NULLPOINTEREXCEPTION;}

"if" {return IF;}

"else" {return ELSE;}

"while" {return WHILE;}

"for" {return FOR;}

"+" {return PLUS;}

"-" {return MINUS;}

"*" {return TIMES;}

"/" {return BY;}

"%" {return MOD;}

[A-Za-z][A-Za-z0-9_]* {return IDENTIFIER;}

%%

int yywrap()
{
    return 1;
}
