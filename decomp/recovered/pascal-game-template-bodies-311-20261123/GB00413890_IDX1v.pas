unit GB00413890_IDX1v;
//VA 00413890
//SYM VerifyOSSupportForXMMRegisters
//NOTE hand-written Pascal: FastcodeCPUID VerifyOSSupportForXMMRegisters (try ANDPS as DB bytes inside an asm statement, except clears isSSE..isSSE3 of the real TCPUInfo record)

interface

type
  TCPUVendor = (cvUnknown, cvAMD, cvCentaur, cvCyrix, cvIntel, cvTransmeta,
    cvNexGen, cvRise, cvUMC, cvNSC, cvSiS);

  TCPUInstructions = (isX87, isTSC, isCX8, isSEP, isCMOV, isMMX, isFXSR,
    isSSE, isSSE2, isSSE3, isMONITOR, isCX16, isX64, isExMMX, isEx3DNow,
    is3DNow);
  TCPUInstructionSet = set of TCPUInstructions;

  TCPUInfo = record
    Vendor: TCPUVendor;
    Signature: Cardinal;
    EffFamily: Byte;
    EffModel: Byte;
    EffModelBasic: Byte;
    CodeL1CacheSize: Word;
    DataL1CacheSize: Word;
    L2CacheSize: Word;
    L3CacheSize: Word;
    InstructionSet: TCPUInstructionSet;
  end;

var
  dep_008FF9D8: TCPUInstructionSet;     { CPU.InstructionSet }

procedure VerifyOSSupportForXMMRegisters;

implementation

procedure VerifyOSSupportForXMMRegisters;
begin
  { try an SSE instruction that operates on XMM registers: it faults when the
    operating system does not save the XMM state }
  try
    asm
      DB $0F, $54, $C0          { ANDPS XMM0, XMM0 }
    end;
  except
    { assume that none of the SSE instruction sets is available }
    Exclude(dep_008FF9D8, isSSE);
    Exclude(dep_008FF9D8, isSSE2);
    Exclude(dep_008FF9D8, isSSE3);
  end;
end;

end.
