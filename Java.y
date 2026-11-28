%{
    #include<stdio.h>
    #include<stdlib.h>
    int yyerror();
    int yylex();
%}

%token CLASS PUBLIC STATIC VOID MAIN LB RB LC RC LSQ RSQ STRING ARGS
%token SC IDENTIFIER INTERFACE EXTENDS IMPLEMENTS PACKAGE IMPORT
%token INTEGER FLOAT INT CHAR EQUAL NEW NUMBER
%token COMMA PRIVATE PROTECTED
%token LONG DOUBLE BOOLEAN
%token TRY CATCH FINALLY IF ELSE WHILE FOR
%token ARITHMETICEXCEPTION ARRAYINDEXOUTOFBOUNDSEXCEPTION NULLPOINTEREXCEPTION
%token PLUS MINUS TIMES BY MOD
%token DEQ LEQ GTQ LET GRT NEQ

%%

Start : Program { printf("Valid JAVA Snippet!\n"); exit(0); }

Program : Declarations MemberAccess CLASS IDENTIFIER LC PUBLIC STATIC VOID MAIN LB STRING ARGS LSQ RSQ RB LC Block RC RC 

Declarations : PackageDeclaration ImportDeclaration TypeDeclaration

PackageDeclaration : PACKAGE IDENTIFIER SC PackageDeclaration | ;

ImportDeclaration : IMPORT IDENTIFIER SC ImportDeclaration | ;

TypeDeclaration : ClassDeclaration InterfaceDeclaration MethodDeclaration| ;

ClassDeclaration : MemberAccess CLASS IDENTIFIER ClassKeyword LC Block RC TypeDeclaration | ;

InterfaceDeclaration : INTERFACE IDENTIFIER LC Block RC TypeDeclaration | ;

MethodDeclaration : MemberAccess ReturnType IDENTIFIER LB FieldDeclaration RB LC FieldDeclaration StatementList RC TypeDeclaration | ;

ClassKeyword : EXTENDS IDENTIFIER | IMPLEMENTS IDENTIFIER | ;

FieldDeclaration : Simple Complex Block | ;

Simple : SimpleDatatype IdentifierList SC FieldDeclaration | ;

Complex : ComplexIntegers | ComplexFloats | ComplexStrings | ;

ComplexIntegers : INTEGER IDENTIFIER EQUAL NEW INTEGER LSQ NUMBER RSQ SC FieldDeclaration

ComplexFloats : FLOAT IDENTIFIER EQUAL NEW FLOAT LSQ NUMBER RSQ SC FieldDeclaration

ComplexStrings : STRING IDENTIFIER EQUAL NEW STRING LSQ NUMBER RSQ SC FieldDeclaration

SimpleDatatype : INT | CHAR | FLOAT | STRING

IdentifierList : IDENTIFIER | IDENTIFIER COMMA IdentifierList

MemberAccess : PRIVATE | PROTECTED | PUBLIC | ;

ReturnType : INT | VOID | LONG | DOUBLE | FLOAT | BOOLEAN

Block : FieldDeclaration | ClassDeclaration | InterfaceDeclaration | ExcepHand | StatementList Block

ExcepHand : TRY LC StatementList RC CATCH LB Exceptions IDENTIFIER RB LC StatementList RC SC Catches FINALLY LC StatementList RC SC Block 

Catches : CATCH LB Exceptions IDENTIFIER RB LC StatementList RC SC Catches | ;

Exceptions : ARITHMETICEXCEPTION | ARRAYINDEXOUTOFBOUNDSEXCEPTION | NULLPOINTEREXCEPTION

StatementList : Statement StatementList | ;

Statement : AssignStat SC | DecisionStat | LoopingStat

AssignStat : IDENTIFIER EQUAL Expn

Expn : IDENTIFIER Operator IDENTIFIER | NUMBER Operator NUMBER | IDENTIFIER Operator NUMBER | NUMBER | IDENTIFIER

RelExpn : IDENTIFIER Relop IDENTIFIER | NUMBER Relop NUMBER | IDENTIFIER Relop NUMBER 

DecisionStat : IF LB RelExpn RB LC StatementList RC Else

Else : ELSE LC StatementList RC | ;

LoopingStat : WHILE LB RelExpn RB LC StatementList RC | FOR LB AssignStat SC RelExpn SC AssignStat RB LC StatementList RC

Operator : PLUS | MINUS | TIMES | BY | MOD

Relop : DEQ | LEQ | GTQ | LET | GRT | NEQ

%%

int yyerror(char *msg)
{
    fprintf(stderr, "Error: %s\n", msg);
    exit(1);
}

int main()
{
    printf("Enter a JAVA Snippet:\n");
    yyparse();
    return 0;
}
