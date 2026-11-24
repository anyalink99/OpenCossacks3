unit GB005F1210I0;
interface
type
TW005F1210_0 = class;
TV005F1210 = class;
TW005F1210_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_00424D50(P0: Integer): Integer;
end;
TV005F1210 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..3] of Byte;
  F18: TW005F1210_0;
  procedure sub_005F1210;
end;
procedure dep_005F0B34(P0: Integer);
procedure dep_00891630(var P0);
implementation
function TW005F1210_0.dep_00424D50(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_005F0B34(P0: Integer);
begin end;
procedure dep_00891630(var P0);
begin end;
procedure TV005F1210.sub_005F1210;
var I1: Integer;
begin
  for I1 := 0 to ((F18.F8) - 1) do begin
dep_005F0B34(F18.dep_00424D50(I1));
end;
  dep_00891630(F10);
end;
end.
