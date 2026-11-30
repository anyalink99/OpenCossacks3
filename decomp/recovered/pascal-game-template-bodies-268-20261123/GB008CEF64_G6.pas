unit GB008CEF64_G6;
//VA 008CEF64
//SYM DebugBreakIf
//NOTE BASM: debug unit breakpoint helper; int 3 is an instruction the Delphi code generator never emits
interface
procedure DebugBreakIf(Condition: Boolean);
implementation
procedure DebugBreakIf(Condition: Boolean);
asm
        { AL = Condition: stop in the debugger when it is set }
        TEST    AL,AL
        JE      @@done
        INT     3
@@done:
end;
end.
