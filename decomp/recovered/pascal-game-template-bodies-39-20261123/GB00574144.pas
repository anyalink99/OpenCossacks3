unit GB00574144;
interface
type
TV00574144 = class;
TW00574144_1 = class;
TW00574144_2 = class;
TW00574144_3 = class;
TV00574144 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00573D24(P0: Integer): Integer;
  procedure sub_00574144;
end;
TW00574144_1 = class(TObject)

end;
TW00574144_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00574144_3;
end;
TW00574144_3 = class(TObject)
  procedure dep_0083DED8;
end;
function dep_00573AD8(P0: TObject): TW00574144_2;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
implementation
function TV00574144.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00574144.dep_00573D24(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00574144_3.dep_0083DED8;
begin end;
function dep_00573AD8(P0: TObject): TW00574144_2;
begin Result := nil; end;
function dep_00846754(P0: TObject; P1: TObject): Boolean;
begin Result := False; end;
procedure TV00574144.sub_00574144;
var L0: Integer; I1: Integer; L2: TW00574144_1;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW00574144_1(dep_00573D24(I1));
if Pointer(dep_00573AD8(L2)) <> nil then begin
if dep_00846754(dep_00573AD8(L2), dep_00573AD8(L2).F1C) then begin
dep_00573AD8(L2).F1C.dep_0083DED8;
end;
end;
end;
end;
end.
