unit GB0053D098;
interface
type
TV0053D098 = class;
TW0053D098_1 = class;
TW0053D098_2 = class;
TW0053D098_3 = class;
TV0053D098 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW0053D098_1;
  function sub_0053D098(A: TW0053D098_3): Integer;
end;
TW0053D098_1 = class(TObject)
  function dep_0053C20C: Integer;
  function dep_0053C1F8(P0: Integer): TW0053D098_2;
end;
TW0053D098_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW0053D098_3 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TW0053D098_1.dep_0053C20C: Integer;
begin Result := 0; end;
function TW0053D098_1.dep_0053C1F8(P0: Integer): TW0053D098_2;
begin Result := nil; end;
function TW0053D098_3.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV0053D098.sub_0053D098(A: TW0053D098_3): Integer;
var L0: Integer; I1: Integer;
begin
  Result := Integer(Self);
  L0 := F4C.dep_0053C20C;
  for I1 := 0 to (L0 - 1) do begin
if A.dep_0040BE30(F4C.dep_0053C1F8(I1).F8) then begin
Result := F4C.dep_0053C1F8(I1).FC;
Break;
end;
end;
end;
end.
