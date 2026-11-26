unit GB0057930C;
interface
uses GC0057930C;
type
TRS = record A, B: Integer; end;
TD00410DD4 = class(TObject) constructor dep_00410DD4(const S: AnsiString); end;
TD00410DD4C = class of TD00410DD4;
TX = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$48-$1D-1] of Byte;
  F48: Integer;
  F4C: Integer;
  procedure sub_0057930C;
end;
var
  dep_00577B4C: TRS;
  dep_004BF8C4: TD00410DD4C;
function dep_00407AE0(R: Pointer): AnsiString;
function dep_004AFF5C(DC, RC: Integer): Integer; stdcall;
function dep_0040828C: Integer;
function dep_00410598(Code: Integer): AnsiString;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
procedure dep_00577E14(DC: Integer; B: Boolean);
procedure dep_004AFBDC(Target, Mode: Cardinal); stdcall;
implementation
constructor TD00410DD4.dep_00410DD4(const S: AnsiString); begin end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
function dep_004AFF5C(DC, RC: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040828C: Integer; begin Result := 0; end;
function dep_00410598(Code: Integer): AnsiString; begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
procedure dep_00577E14(DC: Integer; B: Boolean); begin end;
procedure dep_004AFBDC(Target, Mode: Cardinal); stdcall; begin end;
procedure TX.sub_0057930C;
begin
  if dep_004AFF5C(F4C, F48) = 0 then
  begin
    raise dep_004BF8C4.dep_00410DD4(dep_0040DDF8(dep_00407AE0(@dep_00577B4C), [dep_0040828C, dep_00410598(dep_0040828C)]));
  end;
  dep_00577E14(F4C, False);
  if dep_00901BC6 and dep_00901B34 then
    if F1C in [3, 5] then
      dep_004AFBDC($8534, $1102)
    else if F1C in [2, 4] then
      dep_004AFBDC($8534, $1101)
    else
      dep_004AFBDC($8534, $1100);
end;
end.