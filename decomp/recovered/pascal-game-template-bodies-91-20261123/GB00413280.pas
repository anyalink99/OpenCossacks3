unit GB00413280;
interface
type
TS32 = set of 0..31;
TS16 = set of 0..15;
TCpu = record
  F0: Byte;
  Pad0: array[1..3] of Byte;
  F4: Cardinal;
  F8, F9, FA: Byte;
  Pad1: array[$B..$13] of Byte;
  F14: TS16;
end;
TRegs = record EAX, EBX, ECX, EDX: Cardinal; end;
TFeat = record Lo, Hi: TS32; end;
procedure sub_00413280;
procedure dep_004131DC(I: Integer; var R: TRegs);
procedure dep_00403104(const Src; var Dst; N: Integer);
var dep_008FF9C4: TCpu;
implementation
{$W+}
procedure dep_004131DC(I: Integer; var R: TRegs); begin end;
procedure dep_00403104(const Src; var Dst; N: Integer); begin end;
procedure sub_00413280;
var
  F: TFeat;
  R: TRegs;
begin
  with dep_008FF9C4 do
    with F do begin
      dep_004131DC(1, R);
      F4 := R.EAX;
      F8 := (F4 and $F00) shr 8;
      F9 := (F4 and $F0) shr 4;
      FA := F9;
      if F8 = $F then begin
        Inc(F8, (F4 and $FF00000) shr 20);
        Inc(F9, (F4 and $F0000) shr 12);
      end;
      dep_00403104(R.EDX, Lo, 4);
      dep_00403104(R.ECX, Hi, 4);
      if 0 in Lo then Include(F14, 0);
      if 4 in Lo then Include(F14, 1);
      if 8 in Lo then Include(F14, 2);
      if 11 in Lo then begin
        Include(F14, 3);
        if (F0 = 4) and ((F4 and $FFF3FFF) < $633) then Exclude(F14, 3);
      end;
      if 15 in Lo then Include(F14, 4);
      if 24 in Lo then Include(F14, 6);
      if 23 in Lo then Include(F14, 5);
      if 25 in Lo then Include(F14, 7);
      if 26 in Lo then Include(F14, 8);
      if 0 in Hi then Include(F14, 9);
      if (F0 = 4) and (3 in Hi) then Include(F14, 10);
      if 13 in Hi then Include(F14, 11);
    end;
end;
end.
