unit GB004066AC;
interface
procedure _Dispose(p: Pointer; typeInfo: Pointer);
implementation
procedure _Dispose(p: Pointer; typeInfo: Pointer);
{$IFDEF PUREPASCAL}
begin
  _Finalize(p, typeinfo);
  FreeMem(p);
end;
{$ELSE}
asm
        { ->    EAX     Pointer to object to be disposed        }
        {       EDX     Pointer to type info            }

        PUSH    EAX
        CALL System.@Finalize
        POP     EAX
        CALL System.@FreeMem
end;
{$ENDIF}
end.
