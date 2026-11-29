unit GB0041318C_P3;

interface

function IsCPUID_Available: Boolean;

implementation

{ Hand-written CPU detection (FastcodeCPUID style): the CPUID instruction exists
  when bit 21 (ID) of EFLAGS can be toggled. }
function IsCPUID_Available: Boolean;
asm
        PUSHFD                      { save EFLAGS }
        POP     EAX
        MOV     EDX, EAX            { keep the original value for the test }
        XOR     EAX, $200000        { flip the ID bit }
        PUSH    EAX
        POPFD                       { try to store it }
        PUSHFD
        POP     EAX                 { read EFLAGS back }
        XOR     EAX, EDX            { did the ID bit change? }
        JZ      @Exit               { no: CPUID not available (EAX = 0) }
        MOV     EAX, True           { yes: CPUID available }
@Exit:
end;

end.
