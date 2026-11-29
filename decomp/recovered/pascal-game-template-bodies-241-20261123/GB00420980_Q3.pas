{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB00420980_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
procedure dep_0041F2DC(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp);
procedure _VarSub(var Left: TVarData; const Right: TVarData);
implementation
procedure dep_0041F2DC(var Left: TVarData; const Right: TVarData; const OpCode: TVarOp);
begin
end;
procedure _VarSub(var Left: TVarData; const Right: TVarData);

asm
        MOV     ECX,opSubtract
        JMP dep_0041F2DC

end;
end.
