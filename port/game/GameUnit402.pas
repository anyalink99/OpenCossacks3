unit GameUnit402;
{$I oc3.inc}

{ Field accessors of an 8-byte packed value of the native segment _Unit402 (unit name GameUnit402 as given by
  unit_names.json, invented): dword at +0, a 20-bit number from the word at +4 and the low nibble of byte +6,
  the high nibble of byte +6 and the byte at +7. Ported from the disassembly of decomp/game-g/cossacks.exe. }

interface

function Sub_006ECBE8(A: Pointer): Cardinal;      { dword at +0 }
function Sub_006ECBEC(A: Pointer): LongInt;       { (byte[6] and $F) shl 16 + word[4] }
function Sub_006ECC04(A: Pointer): Byte;          { byte[6] shr 4 }
function Sub_006ECC0C(A: Pointer): Byte;          { byte[7] }

implementation

{ 0x6ECBE8 }
function Sub_006ECBE8(A: Pointer): Cardinal;
begin
  Result := PCardinal(A)^;
end;

{ 0x6ECBEC }
function Sub_006ECBEC(A: Pointer): LongInt;
begin
  Result := LongInt(PByte(PAnsiChar(A) + 6)^ and $F) shl 16 + LongInt(PWord(PAnsiChar(A) + 4)^);
end;

{ 0x6ECC04 }
function Sub_006ECC04(A: Pointer): Byte;
begin
  Result := PByte(PAnsiChar(A) + 6)^ shr 4;
end;

{ 0x6ECC0C }
function Sub_006ECC0C(A: Pointer): Byte;
begin
  Result := PByte(PAnsiChar(A) + 7)^;
end;

{ 0x6ECC40 / 0x6ECC10: only the unit init counter }

end.
