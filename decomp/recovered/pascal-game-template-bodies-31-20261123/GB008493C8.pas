unit GB008493C8;
interface
type
TV008493C8 = class;
TW008493C8_1 = class;
TW008493C8_2 = class;
TV008493C8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00849334(P0: Integer): TW008493C8_1;
  function sub_008493C8(A: Integer): Integer;
end;
TW008493C8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW008493C8_2;
end;
TW008493C8_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV008493C8.dep_00425DDC: Integer;
begin Result := 0; end;
function TV008493C8.dep_00849334(P0: Integer): TW008493C8_1;
begin Result := nil; end;
function TW008493C8_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV008493C8.sub_008493C8(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00849334(I1).FC.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
