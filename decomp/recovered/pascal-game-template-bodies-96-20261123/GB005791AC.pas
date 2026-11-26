unit GB005791AC;
interface
type
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
TD00410DD4C = class of TD00410DD4;
TC00577A88 = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: Pointer;
end;
TX = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: Pointer;
  Pad2: Integer;
  F50: Pointer;
  function sub_005791AC(P: TObject): Boolean;
end;
var
  dep_0040AF14: TD00410DD4C;
type TRS = record M: Pointer; Id: Integer; end;
var dep_00577B3C: TRS;
function dep_00407AE0(R: Pointer): AnsiString;
function dep_004AFF64(A, B: Pointer): LongBool; stdcall;
implementation
function dep_00407AE0(R: Pointer): AnsiString; begin end;
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
function dep_004AFF64(A, B: Pointer): LongBool; stdcall; begin Result := False; end;
function TX.sub_005791AC(P: TObject): Boolean;
begin
  Self := Self;
  if P is TC00577A88 then begin
    F50 := Pointer(P);
    P := TObject(TC00577A88(F50).F48);
    if (P <> nil) and (Pointer(P) <> F48) then
      Result := dep_004AFF64(F48, P)
    else
      Result := False;
  end else
    raise dep_0040AF14.dep_00410DD4(dep_00407AE0(@dep_00577B3C));
end;
end.
