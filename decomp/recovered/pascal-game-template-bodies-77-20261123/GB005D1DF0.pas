unit GB005D1DF0;
{$G+}
interface
uses GC005D1DF0;
type
TG = class(TObject)
  procedure dep_0088F318(X: TObject);
end;
TA = record
  Pad0: array[0..$3C-1] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$64-$44-1] of Byte;
  F64: TG;
end;
TT = class(TObject)
  F4: Integer;
  F8: Cardinal;
end;
TV005D1DF0 = class(TObject)
  Pad0: array[0..$24-$4-1] of Byte;
  F24: TT;
  Pad1: array[0..$30-$28-1] of Byte;
  F30: TT;
  Pad2: array[0..$41-$34-1] of Byte;
  F41: Boolean;
  Pad3: array[0..$44-$42-1] of Byte;
  F44: Integer;
  F48: Integer;
  function dep_005D1C08(var R: TA): Boolean;
  procedure sub_005D1DF0(var R: TA);
end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFD74(Mode: Cardinal); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TG.dep_0088F318(X: TObject); begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall; begin end;
procedure dep_004AFD74(Mode: Cardinal); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
function TV005D1DF0.dep_005D1C08(var R: TA): Boolean; begin Result := False; end;
procedure TV005D1DF0.sub_005D1DF0(var R: TA);
begin
  if F41 then
  begin
    F41 := False;
    if (R.F3C <> F44) or (R.F40 <> F48) then
    begin
      dep_004AFC5C(0, 0, R.F3C, R.F40);
      dep_004AFD74($1701);
      dep_004AFDBC;
      dep_004AFD74($1700);
    end;
    if dep_005D1C08(R) then
    begin
      dep_00902BDC($8D40, 0);
      dep_00902BDC($8CA8, F24.F8);
      dep_00902BDC($8CA9, F30.F8);
      dep_00902C0C(0, 0, F44, F48, 0, 0, F44, F48, $4100, $2601);
      dep_00902BDC($8CA8, 0);
      dep_00902BDC($8CA9, 0);
      R.F64.dep_0088F318(F24);
    end
    else
      R.F64.dep_0088F318(F30);
  end;
end;
end.
