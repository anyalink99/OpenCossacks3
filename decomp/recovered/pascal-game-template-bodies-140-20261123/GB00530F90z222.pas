unit GB00530F90z222;
interface
type
TZ = class(TObject) function dep_0052C7C4(A: Integer; P: TObject): Integer; end;
TX = class(TObject)
  Pad: array[4..$1F] of Byte;
  F20: TZ;
  Pad2: array[$24..$27] of Byte;
  F28: TObject;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: Integer;
  function sub_00530F90(P: TObject): Integer;
end;
implementation
function TZ.dep_0052C7C4(A: Integer; P: TObject): Integer; begin Result := 0; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function TX.sub_00530F90(P: TObject): Integer;
var D: Integer; O: TObject;
begin
  Result := 0;
  D := Result;
  D := Result;
  O := P;
  O := P;
  if dep_0052F5A8 and (P <> nil) then begin
    F28 := P;
    Result := F20.dep_0052C7C4(dep_0052F560, TObject(Integer(P) * 1));
    D := Result;
    D := Result;
  end;
end;
end.
