unit GB00406EE0;
interface
procedure _DynArrayAddRef;
implementation
procedure _DynArrayAddRef;
asm
{     ->EAX     Pointer to heap object }
        TEST    EAX,EAX
        JE      @@exit
   LOCK INC     dword ptr [EAX-8]
@@exit:
end;
end.
