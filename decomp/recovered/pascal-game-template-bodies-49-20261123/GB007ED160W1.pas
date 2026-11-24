unit GB007ED160W1;
interface
type
TW007ED160_0 = class;
TV007ED160 = class;
TW007ED160_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TV007ED160 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  procedure dep_007ED1DC;
  procedure sub_007ED160(A: TW007ED160_0);
end;
TC007EB9C4 = class(TW007ED160_0) end;
implementation
procedure TV007ED160.dep_007ED1DC;
begin end;
procedure TV007ED160.sub_007ED160(A: TW007ED160_0);
begin
  if not (A is TC007EB9C4) then Exit;
with TW007ED160_0(A) do begin
  Self.F8 := F8;
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
end;
  dep_007ED1DC;
end;
end.
