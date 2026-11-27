unit GB00843B34q;
interface
type
TY = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
  function dep_008959F8(const S: string): TY;
end;
TV = class(TObject)
  procedure V0(O: TObject); virtual;
end;
TX = class(TObject)
  function dep_0083959C(A: TY): Boolean;
  procedure dep_00843E28;
  function dep_00843DE0: TV;
  function M(A: TY): Boolean;
end;
implementation
function TY.dep_008959B0: Integer; begin Result := 0; end;
function TY.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TY.dep_008959F8(const S: string): TY; begin Result := nil; end;
procedure TV.V0(O: TObject); begin end;
function TX.dep_0083959C(A: TY): Boolean; begin Result := False; end;
procedure TX.dep_00843E28; begin end;
function TX.dep_00843DE0: TV; begin Result := nil; end;
function TX.M(A: TY): Boolean;
var I: Integer; R: Boolean;
begin
  R := False;
  if dep_0083959C(A) then begin
    dep_00843E28;
    A := A.dep_008959F8('Children');
    if A <> nil then
      for I := 0 to A.dep_008959B0 - 1 do begin
        dep_00843DE0.V0(A.dep_00895D5C(I));
        Self := Self;
      end;
    R := True;
  end;
  R := R;
  Result := R;
end;
end.
