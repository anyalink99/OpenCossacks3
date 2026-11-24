unit GB008ECF44;
interface
type
TV008ECF44 = class;
TW008ECF44_1 = class;
TW008ECF44_2 = class;
TW008ECF44_3 = class;
TV008ECF44 = class(TObject)
  Pad0: array[0..811] of Byte;
  F330: TW008ECF44_1;
  function sub_008ECF44(A: Integer; B: Integer): Integer;
end;
TW008ECF44_1 = class(TObject)
  function dep_00452C64: Integer;
  function dep_00452C4C(P0: Integer): TW008ECF44_2;
end;
TW008ECF44_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW008ECF44_3;
end;
TW008ECF44_3 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TW008ECF44_1.dep_00452C64: Integer;
begin Result := 0; end;
function TW008ECF44_1.dep_00452C4C(P0: Integer): TW008ECF44_2;
begin Result := nil; end;
function TW008ECF44_3.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV008ECF44.sub_008ECF44(A: Integer; B: Integer): Integer;
var I1: Integer;
begin
  for I1 := (F330.dep_00452C64 - 1) downto 0 do begin
if F330.dep_00452C4C(I1).F8.dep_0040BE30(A) then begin
Result := Integer(F330.dep_00452C4C(I1));
Exit;
end;
end;
  Result := B;
end;
end.
