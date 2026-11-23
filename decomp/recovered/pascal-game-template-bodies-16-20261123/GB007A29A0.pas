unit GB007A29A0;
interface
type
TV007A29A0 = class;
TW007A29A0_1 = class;
TV007A29A0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: AnsiString;
  procedure sub_007A29A0(A: TW007A29A0_1);
end;
TW007A29A0_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  Pad1: array[0..3] of Byte;
  F14: AnsiString;
end;
implementation
procedure TV007A29A0.sub_007A29A0(A: TW007A29A0_1);
begin
  if Pointer(A) = nil then Exit;
  F8 := A.F8;
  FC := A.FC;
  F14 := A.F14;
end;
end.
