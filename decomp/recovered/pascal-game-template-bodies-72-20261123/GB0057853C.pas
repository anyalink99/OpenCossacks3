unit GB0057853C;
{$G+}
//sym=TS.sub_0057853C
//keep_classes=["TC004BF8C4"]
//extra=gc57853C.pas
interface
uses GC0057853C;
type
TC004BF8C4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
T3C = class(TObject)
  procedure dep_00424BA4(O: TObject);
end;
TS = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$3C-$1D-1] of Byte;
  F3C: T3C;
  Pad2: array[0..$48-$40-1] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: TS;
  Pad3: array[0..$64-$54-1] of Byte;
  F64: Boolean;
  procedure dep_004C0250;
  procedure sub_0057853C(DC: Integer);
end;
var dep_00903864: Integer; dep_00577B4C: PResStringRec;
function dep_004AFF44(DC: Integer): Integer; stdcall;
function dep_004AFF5C(DC, RC: Integer): LongBool; stdcall;
function dep_004AFF64(A, B: Integer): LongBool; stdcall;
procedure dep_004AFBDC(A, B: Cardinal); stdcall;
function dep_0040828C: Integer; stdcall;
function dep_00407AE0(P: Pointer): AnsiString;
procedure dep_00412540;
function dep_00410598(E: Integer): AnsiString;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
procedure dep_00577E14(DC: Integer; P: Integer);
implementation
constructor TC004BF8C4.dep_00410DD4(const Msg: AnsiString); begin end;
procedure T3C.dep_00424BA4(O: TObject); begin end;
procedure TS.dep_004C0250; begin end;
function dep_004AFF44(DC: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004AFF5C(DC, RC: Integer): LongBool; stdcall; begin Result := False; end;
function dep_004AFF64(A, B: Integer): LongBool; stdcall; begin Result := False; end;
procedure dep_004AFBDC(A, B: Cardinal); stdcall; begin end;
function dep_0040828C: Integer; stdcall; begin Result := 0; end;
procedure dep_00412540; begin end;
function dep_00407AE0(P: Pointer): AnsiString; begin Result := ''; end;
function dep_00410598(E: Integer): AnsiString; begin Result := ''; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
procedure dep_00577E14(DC: Integer; P: Integer); begin end;
procedure TS.sub_0057853C(DC: Integer);
var O: TS;
begin
  F48 := dep_004AFF44(DC);
  if F48 = 0 then dep_00412540
  else dep_00903864 := 0;
  F4C := DC;
  if not dep_004AFF5C(F4C, F48) then
    raise TC004BF8C4.dep_00410DD4(dep_0040DDF8(dep_00407AE0(@dep_00577B4C), [dep_0040828C, dep_00410598(dep_0040828C)]));
  if not F64 then
  begin
    O := F50;
    if (O <> nil) and (O.F48 <> 0) and dep_004AFF64(O.F48, F48) then
    begin
      F3C.dep_00424BA4(F50);
      dep_004C0250;
    end;
    dep_00577E14(F4C, 0);
    if dep_00901BC6 and dep_00901B34 then
      if F1C in [3, 5] then dep_004AFBDC($8534, $1102)
      else if F1C in [2, 4] then dep_004AFBDC($8534, $1101)
      else dep_004AFBDC($8534, $1100);
  end;
end;
end.
