{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB00419B00_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
procedure dep_00419AEC(var V: TVarData);
procedure _VarClr(var V: TVarData);
implementation
procedure dep_00419AEC(var V: TVarData);
begin
end;
procedure _VarClr(var V: TVarData);
asm
        PUSH    EAX
        CALL dep_00419AEC
        POP     EAX
end;
end.
