unit GB00403B78;
interface
procedure dep_00403AF8;
procedure _ReadString(var t: TTextRec; s: PShortString; maxLen: Longint);
implementation
procedure dep_00403AF8;
begin
end;
procedure _ReadString(var t: TTextRec; s: PShortString; maxLen: Longint);
asm
// -> EAX Pointer to text record
//  EDX Pointer to string
//  ECX Maximum length of string

        PUSH     EDX
        INC      EDX
        CALL     dep_00403AF8
        POP      EDX
        MOV      [EDX],CL
end;
end.
