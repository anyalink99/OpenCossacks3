unit GB004A8784_OUT2;

interface

var
  dep_008F4C08: Boolean;   { the CPU reports the extended feature bit 31 (3DNow!) }

procedure KeepUnit;

implementation

procedure KeepUnit;
begin
end;

initialization
  { _Unit87: probe the extended CPUID leaf for 3DNow! support; a CPU without
    CPUID makes the instruction fault, which counts as "not supported". }
  try
    asm
        PUSHA
        MOV     EAX, $80000000          { highest extended function }
        CPUID
        CMP     EAX, $80000000
        JBE     @@NoExtended
        MOV     EAX, $80000001          { extended feature flags }
        CPUID
        TEST    EDX, $80000000          { bit 31: 3DNow! }
        JZ      @@NoExtended
        MOV     BYTE PTR [dep_008F4C08], 1
@@NoExtended:
        POPA
    end;
  except
    dep_008F4C08 := False;
  end;
end.
