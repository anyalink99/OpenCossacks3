unit GB0041340C_P3;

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

type
  TRegisters = record
    EAX, EBX, ECX, EDX: Cardinal;
  end;

procedure dep_004131DC(Param: Cardinal; var Registers: TRegisters); { GetCPUID }
procedure GetCPUCache;

implementation

procedure dep_004131DC(Param: Cardinal; var Registers: TRegisters);
begin
end;

procedure GetCPUCache;
type
  TConfigDescriptor = packed array[0..15] of Byte;
var
  Registers: TRegisters;
  i, j: Integer;
  QueryCount: Byte;
begin
  { CPUID function 2: cache and TLB descriptors }
  dep_004131DC($2, Registers);
  QueryCount := Registers.EAX and $FF;
  for i := 1 to QueryCount do
  begin
    for j := 1 to 15 do
      with dep_008FF9C4 do
        { decode one configuration descriptor byte }
        case TConfigDescriptor(Registers)[j] of
          $06: CodeL1CacheSize := 8;
          $08: CodeL1CacheSize := 16;
          $0A: DataL1CacheSize := 8;
          $0C: DataL1CacheSize := 16;
          $22: L3CacheSize := 512;
          $23: L3CacheSize := 1024;
          $25: L3CacheSize := 2048;
          $29: L3CacheSize := 4096;
          $2C: DataL1CacheSize := 32;
          $30: CodeL1CacheSize := 32;
          $39: L2CacheSize := 128;
          $3B: L2CacheSize := 128;
          $3C: L2CacheSize := 256;
          $40: { no 2nd-level cache, or with a 2nd-level cache no 3rd-level cache }
            if L2CacheSize <> 0 then
              L3CacheSize := 0;
          $41: L2CacheSize := 128;
          $42: L2CacheSize := 256;
          $43: L2CacheSize := 512;
          $44: L2CacheSize := 1024;
          $45: L2CacheSize := 2048;
          $60: DataL1CacheSize := 16;
          $66: DataL1CacheSize := 8;
          $67: DataL1CacheSize := 16;
          $68: DataL1CacheSize := 32;
          $70: if not (Vendor in [cvCyrix, cvNSC]) then
              CodeL1CacheSize := 12; { K micro-ops }
          $71: CodeL1CacheSize := 16; { K micro-ops }
          $72: CodeL1CacheSize := 32; { K micro-ops }
          $78: L2CacheSize := 1024;
          $79: L2CacheSize := 128;
          $7A: L2CacheSize := 256;
          $7B: L2CacheSize := 512;
          $7C: L2CacheSize := 1024;
          $7D: L2CacheSize := 2048;
          $7F: L2CacheSize := 512;
          $80: if Vendor in [cvCyrix, cvNSC] then
            begin { Cyrix and NSC only: 16 KB unified L1 cache }
              CodeL1CacheSize := 8;
              DataL1CacheSize := 8;
            end;
          $82: L2CacheSize := 256;
          $83: L2CacheSize := 512;
          $84: L2CacheSize := 1024;
          $85: L2CacheSize := 2048;
          $86: L2CacheSize := 512;
          $87: L2CacheSize := 1024;
        end;
    if i < QueryCount then
      dep_004131DC(2, Registers);
  end;
end;

end.
