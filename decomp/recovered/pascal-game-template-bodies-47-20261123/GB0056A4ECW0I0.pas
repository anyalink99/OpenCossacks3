unit GB0056A4ECW0I0;
interface
type
TV0056A4EC = class;
TW0056A4EC_1 = class;
TW0056A4EC_2 = class;
TV0056A4EC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0056A4EC_1;
  Pad1: array[0..23] of Byte;
  FBC: Integer;
  Pad2: array[0..7] of Byte;
  FC8: Integer;
  FCC: Integer;
  procedure sub_0056A4EC(A: Integer; B: Integer; S0: Integer);
end;
TW0056A4EC_1 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW0056A4EC_2;
  Pad1: array[0..135] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
end;
TW0056A4EC_2 = class(TObject)

end;
implementation
procedure TV0056A4EC.sub_0056A4EC(A: Integer; B: Integer; S0: Integer);
begin
  FBC := A;
  FC8 := B;
  FCC := S0;
  if TObject((FA0).F98) <> Self then Exit;
with TW0056A4EC_1((FA0)) do begin
  F124 := A;
  F128 := B;
  F12C := S0;
end;
end;
end.
