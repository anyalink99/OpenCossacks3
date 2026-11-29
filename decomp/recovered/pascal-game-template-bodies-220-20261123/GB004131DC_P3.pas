unit GB004131DC_P3;

interface

type
  TCPUIDRegisters = record
    EAX, EBX, ECX, EDX: LongWord;
  end;

procedure GetCPUID(Leaf: LongWord; var Registers: TCPUIDRegisters);

implementation

{ Hand-written wrapper around the CPUID instruction (EBX/EDI are callee-saved). }
procedure GetCPUID(Leaf: LongWord; var Registers: TCPUIDRegisters);
asm
        PUSH    EBX
        PUSH    EDI
        MOV     EDI, Registers      { EDX: address of the result record }
        XOR     EBX, EBX
        XOR     ECX, ECX
        XOR     EDX, EDX
        CPUID                       { EAX = Leaf }
        MOV     TCPUIDRegisters(EDI).&EAX, EAX
        MOV     TCPUIDRegisters(EDI).&EBX, EBX
        MOV     TCPUIDRegisters(EDI).&ECX, ECX
        MOV     TCPUIDRegisters(EDI).&EDX, EDX
        POP     EDI
        POP     EBX
end;

end.
