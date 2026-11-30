unit GB004047E4_P7;
interface
procedure dep_0040474C;
procedure ObjectDispatch(Self: TObject; var Message);
implementation
procedure dep_0040474C;
begin
end;
{ TObject.Dispatch: route a message record to the dynamic method whose index is
  the record's first word, or to the virtual DefaultHandler. }
procedure ObjectDispatch(Self: TObject; var Message);
asm
        { SI := message id; 0 and ids from $C000 up have no dynamic handler }
        PUSH    ESI
        MOV     SI,[EDX]
        OR      SI,SI
        JE      @@default
        CMP     SI,0C000H
        JAE     @@default
        { search the class's dynamic method tables (GetDynaMethod: ZF=0 if found) }
        PUSH    EAX
        MOV     EAX,[EAX]
        CALL    dep_0040474C
        POP     EAX
        JE      @@default
        { found: tail-jump to the handler with Self and Message unchanged }
        MOV     ECX,ESI
        POP     ESI
        JMP     ECX

@@default:
        { not found: TObject.DefaultHandler(Message) through the VMT }
        POP     ESI
        MOV     ECX,[EAX]
        JMP     DWORD PTR [ECX] + VMTOFFSET TObject.DefaultHandler
end;
end.
