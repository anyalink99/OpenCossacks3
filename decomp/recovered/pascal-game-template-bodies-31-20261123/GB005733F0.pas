unit GB005733F0;
interface
type
TV005733F0 = class;
TW005733F0_1 = class;
TW005733F0_2 = class;
TV005733F0 = class(TObject)
  function dep_00572EE0: Integer;
  function dep_00572DDC(P0: Integer): TW005733F0_1;
  procedure sub_005733F0;
end;
TW005733F0_1 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW005733F0_2;
end;
TW005733F0_2 = class(TObject)
  procedure dep_00574114;
end;
implementation
function TV005733F0.dep_00572EE0: Integer;
begin Result := 0; end;
function TV005733F0.dep_00572DDC(P0: Integer): TW005733F0_1;
begin Result := nil; end;
procedure TW005733F0_2.dep_00574114;
begin end;
procedure TV005733F0.sub_005733F0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00572EE0;
  for I1 := 0 to (L0 - 1) do begin
dep_00572DDC(I1).F34.dep_00574114;
end;
end;
end.
