unit GB005B426C;
interface
type TRec = packed record
  Pad: array[0..5] of Byte;
  F6: Integer;
  FA: Integer;
end;
PRec = ^TRec;
TX = class(TObject)
  F4: Integer;
  F8: PRec;
  FC: Integer;
  function dep_005B3E48: Boolean;
  function sub_005B426C(A, B: Integer; C: Integer): Boolean;
end;
procedure dep_005B31C8(C: Integer; R: PRec; D: Integer);

implementation
function TX.dep_005B3E48: Boolean; begin Result := False; end;
procedure dep_005B31C8(C: Integer; R: PRec; D: Integer); begin end;
function TX.sub_005B426C(A, B: Integer; C: Integer): Boolean;
var R: PRec; OA, O6: Integer;
begin
  Result := False;
  try
    if dep_005B3E48 then
    begin
      R := F8;
      O6 := R.F6;
      OA := R.FA;
      R.F6 := A;
      R.FA := B;
      dep_005B31C8(C, F8, FC);
      R.F6 := O6;
      R.FA := OA;
      Result := True;
    end
    else
      Result := False;
  except
  end;
end;
end.
