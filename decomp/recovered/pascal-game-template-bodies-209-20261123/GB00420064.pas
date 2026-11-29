unit GB00420064;
interface
uses Variants, VarUtils;
procedure _VarAddRef(var V: TVarData);
implementation
procedure _VarAddRef(var V: TVarData);
asm
        CMP     [EAX].TVarData.VType,varOleStr
        JB      @@1
        PUSH    [EAX].Integer[12]
        PUSH    [EAX].Integer[8]
        PUSH    [EAX].Integer[4]
        PUSH    [EAX].Integer[0]
        MOV     [EAX].TVarData.VType,varEmpty
        MOV     EDX,ESP
        CALL System.@VarCopy
        ADD     ESP,16
@@1:
end;
end.
