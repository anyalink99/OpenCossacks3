unit GB00879CF0I0;
interface
type
TV00879CF0 = class;
TW00879CF0_1 = class;
TW00879CF0_2 = class;
TV00879CF0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00879CF0_1;
  Pad1: array[0..27] of Byte;
  F50: Integer;
  procedure sub_00879CF0(A: Integer);
end;
TW00879CF0_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00424D50(P0: Integer): TW00879CF0_2;
end;
TW00879CF0_2 = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: Integer;
end;
procedure dep_0087A3DC(P0: TObject; P1: Integer);
implementation
function TW00879CF0_1.dep_00424D50(P0: Integer): TW00879CF0_2;
begin Result := nil; end;
procedure dep_0087A3DC(P0: TObject; P1: Integer);
begin end;
procedure TV00879CF0.sub_00879CF0(A: Integer);
var I1: Integer; T0: TW00879CF0_2;
begin
  F50 := A;
  for I1 := 0 to ((F30.F8) - 1) do begin
T0 := F30.dep_00424D50(I1);
dep_0087A3DC(T0, T0.FE8);
end;
end;
end.
