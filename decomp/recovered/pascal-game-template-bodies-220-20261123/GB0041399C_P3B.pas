unit GB0041399C_P3B;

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
  dep_008FF9C4: TCPUInfo;     { CPU }
  dep_008FF9DC: Byte;         { FastCodeTarget }

procedure GetFastCodeTarget;

implementation

const
  fctIA32 = 0;
  fctMMX = 2;
  fctSSE = 3;
  fctSSE2 = 5;
  fctPMD = 8;
  fctPMY = 9;
  fctP4N = 10;
  fctP4R = 11;
  fctK8 = 12;
  fctK8_SSE3 = 13;

{ precondition: the CPU info is filled in }
procedure GetFastCodeTarget;
begin
  dep_008FF9DC := fctIA32;
  if isSSE2 in dep_008FF9C4.InstructionSet then
    dep_008FF9DC := fctSSE2
  else if isSSE in dep_008FF9C4.InstructionSet then
    dep_008FF9DC := fctSSE
  else if [isX87, isCMOV, isMMX] <= dep_008FF9C4.InstructionSet then
    dep_008FF9DC := fctMMX;
  case dep_008FF9C4.Vendor of
    cvIntel:
      case dep_008FF9C4.EffFamily of
        6: { P6, Pentium M }
          case dep_008FF9C4.EffModel of
            13: dep_008FF9DC := fctPMD;
            14: dep_008FF9DC := fctPMY;
          end;
        15: { Pentium 4 }
          case dep_008FF9C4.EffModel of
            0..2: dep_008FF9DC := fctP4N;
            6: dep_008FF9DC := fctP4R;
          end;
      end;
    cvAMD:
      case dep_008FF9C4.EffFamily of
        15: { K8 }
          if ((dep_008FF9C4.EffModelBasic = 11) or (dep_008FF9C4.EffModelBasic = 3)) and (isSSE3 in dep_008FF9C4.InstructionSet) then
            dep_008FF9DC := fctK8_SSE3
          else
            dep_008FF9DC := fctK8;
      end;
  end;
end;

end.
