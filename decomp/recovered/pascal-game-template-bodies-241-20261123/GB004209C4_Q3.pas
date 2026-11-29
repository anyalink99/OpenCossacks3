{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB004209C4_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
function dep_0041FC20(const Left, Right: TVarData; const OpCode: TVarOp): TVarCompareResult;
procedure _VarCmpLT(const Left, Right: TVarData); // result is set in the flags
implementation
function dep_0041FC20(const Left, Right: TVarData; const OpCode: TVarOp): TVarCompareResult;
begin
end;
procedure _VarCmpLT(const Left, Right: TVarData); // result is set in the flags
asm
        MOV     ECX, opCmpLT
        CALL    dep_0041FC20
        CMP     AL, crEqual
end;
end.
