unit GB00858BA4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TR = class(TObject)
  function dep_00896A8C(const S: AnsiString; D: Integer): Integer;
  function dep_00896CD4(const S: AnsiString; D: Integer; N: Integer): TVec4;
end;
TV = class(TObject)
  F4: Integer;
  F8, F18, F28, F38: TVec4;
  procedure sub_00858BA4(R: TR);
end;
var dep_008FBD00: Integer;
implementation
function TR.dep_00896A8C(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TR.dep_00896CD4(const S: AnsiString; D: Integer; N: Integer): TVec4; begin end;
procedure TV.sub_00858BA4(R: TR);
begin
  if R <> nil then begin
    F4 := R.dep_00896A8C('UIndex', 0);
    F8 := R.dep_00896CD4('UValue.0', dep_008FBD00, 4);
    F18 := R.dep_00896CD4('UValue.1', dep_008FBD00, 4);
    F28 := R.dep_00896CD4('UValue.2', dep_008FBD00, 4);
    F38 := R.dep_00896CD4('UValue.3', dep_008FBD00, 4);
  end;
end;
end.
