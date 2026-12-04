unit GB00518410;

{ _Unit176.sub_00518410 (0x518410, 92 B), a helper of the DS script engine (IDR segments _Unit176.._Unit186 hold
  dsCommon, dsBase, dsProgram, dsCompiler and dsDebugger; _Unit176 has no unit RTTI, so the unit name is the round's).
  It turns an alignment code into a byte size: code n in 1..7 stands for 1 shl (n-1) bytes, anything else for 0; bit 7
  is masked off. Its inverse is _Unit176.sub_0051846C (round 82: sizes 1, 2, 4, ..., 64 -> codes 1..7, else 0). The
  code is the byte at +60h of TDSTypeClass (_Unit178), stored by TDSTypeClass.Create (0x51D888) from a byte parameter
  (another constructor, 0x51D80C, stores 3); the dsCompiler parser (0x536C4C, round 131) passes 3 by default, 1 for
  `packed` and the code of N for `packed(N)`. The only caller is TDSTypeClass's layout routine (0x51D900, round 88):
  L := sub_00518410(F60); F30 := (F30 + L - 1) and -L.

  The parameter is one byte: the caller passes `mov al, [ebx+60h]` (an Integer or Cardinal parameter gets movzx at the
  call site, measured). The cast to Integer is in the original: DCC32 7.0 and 7.1 compile the native entry
  `and eax, 7Fh` without a prior extension only from a 32-bit widening value cast (Integer, Cardinal or Longint) of the
  one-byte parameter; the 17 spellings without it (bare A, Ord(A), Byte(A), Word(A); Byte, enumeration, AnsiChar and
  Boolean parameters) all add movzx, movsx or `and eax, 0FFh` (XGLENUM, wave 13; owner decision Q-EXECC-1b of
  2026-12-04). No image names the routine or a one-byte type for the code (the DS units carry only class, interface
  and dynamic-array RTTI), so the parameter is the producers' Byte. }

interface

function sub_00518410(A: Byte): Integer;

implementation

function sub_00518410(A: Byte): Integer;
begin
  case Integer(A) and $7F of
    1: Result := 1;
    2: Result := 2;
    3: Result := 4;
    4: Result := 8;
    5: Result := $10;
    6: Result := $20;
    7: Result := $40;
  else
    Result := 0;
  end;
end;

end.
