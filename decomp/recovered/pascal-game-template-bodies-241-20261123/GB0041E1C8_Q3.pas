{$LONGSTRINGS ON}
{$OPTIMIZATION ON}
{$STACKFRAMES OFF}
{$BOOLEVAL OFF}
unit GB0041E1C8_Q3;
interface
uses Windows, Types, SysUtils, VarUtils, Variants;
procedure dep_00419AEC(var V: TVarData);
procedure _VarFromReal; // var V: Variant; const Value: Real
implementation
procedure dep_00419AEC(var V: TVarData);
begin
end;
procedure _VarFromReal; // var V: Variant; const Value: Real
asm
        PUSH    EAX
        CALL dep_00419AEC
        POP     EAX
        MOV     [EAX].TVarData.VType,varDouble
        FSTP    [EAX].TVarData.VDouble
        FWAIT
end;
end.
