unit GB00579248;
{$G+}
interface
uses GC00579248;
type
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
TC004BF8C4 = class(TD00410DD4)
end;
TP2 = procedure(A, B: Integer); stdcall;
TP1 = procedure(A: Integer); stdcall;
TX = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  procedure sub_00579248;
end;
var
  dep_008F6F9C: Boolean;
  dep_008FBAE8: ^Integer;
  dep_008FCA84: ^Integer;
  dep_00577B44: PResStringRec;
procedure dep_00408EE4(A: Integer); stdcall;
procedure dep_00577CD4;
function dep_00407AE0(P: Pointer): AnsiString;
function dep_004AFF4C(A: Integer): Integer; stdcall;
implementation
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
procedure dep_00408EE4(A: Integer); stdcall; begin end;
procedure dep_00577CD4; begin end;
function dep_00407AE0(P: Pointer): AnsiString; begin end;
function dep_004AFF4C(A: Integer): Integer; stdcall; begin Result := 0; end;
procedure TX.sub_00579248;
begin
  if dep_008F6F9C then begin
    dep_00408EE4(F4C);
    dep_00577CD4;
  end;
  if F54 <> 0 then begin
    TP2(dep_008FBAE8^ + 0)(F54, F4C);
    TP1(dep_008FCA84^ + 0)(F54);
    F54 := 0;
  end;
  if (F48 <> 0) and dep_008F4D00 and (dep_004AFF4C(F48) = 0) then
    raise TC004BF8C4.dep_00410DD4(dep_00407AE0(@dep_00577B44));
  F48 := 0;
  F4C := 0;
  F50 := 0;
end;
end.
