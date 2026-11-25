unit GB0057B3BC;
{$G+}
interface
uses GC0057B3BC;
type
TD00410DD4 = class(TObject) constructor dep_00410DD4(const Msg: AnsiString); end; TD00410DD4C = class of TD00410DD4;
TW1 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..$229-$50-1] of Byte;
  F229: Boolean;
  procedure dep_004765D8(B: Boolean);
  procedure dep_0048BD40(W: Word);
  procedure dep_0048BAEC(I: Integer);
  procedure dep_0048B2A0(I: Integer);
  procedure dep_0048B27C(I: Integer);
  procedure dep_0048B2C8(I: Integer);
  procedure dep_0048B2EC(I: Integer);
  procedure dep_004768D4(B: Byte);
  function dep_00492324: Integer;
  procedure dep_00479174;
end;
TV0057B3BC = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Pointer;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..$5C-$3C-1] of Byte;
  F5C: TW1;
  F60: Integer;
  F64: Byte;
  F65: Boolean;
  F66: Boolean;
  Pad2: array[0..$E0-$67-1] of Byte;
  FE0: Boolean;
  Pad3: array[0..2] of Byte;
  FE4: Integer;
  FE8: Word;
  Pad4: array[0..1] of Byte;
  FEC: Integer;
  procedure dep_0057B5EC;
  procedure sub_0057B3BC;
end;
var dep_0040AF14: TD00410DD4C;
var dep_008F7070: array[Byte] of Integer;
function dep_0057A4BC(A, B, C, D: Integer): Word;
procedure dep_0057A890(W: Word; I: Integer);
function dep_008915A8: Integer;
procedure dep_004D1310(P: Pointer; A, B: Integer);
procedure dep_004D10C8(P: Pointer; DC: Integer; Q: Pointer; N: Integer);
function dep_00408B24(H, I: Integer): Integer; stdcall;
function dep_00408DE4(H, I, V: Integer): Integer; stdcall;
function dep_004089EC(H: Integer): Integer; stdcall;
implementation
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
procedure TW1.dep_004765D8(B: Boolean); begin end;
procedure TW1.dep_0048BD40(W: Word); begin end;
procedure TW1.dep_0048BAEC(I: Integer); begin end;
procedure TW1.dep_0048B2A0(I: Integer); begin end;
procedure TW1.dep_0048B27C(I: Integer); begin end;
procedure TW1.dep_0048B2C8(I: Integer); begin end;
procedure TW1.dep_0048B2EC(I: Integer); begin end;
procedure TW1.dep_004768D4(B: Byte); begin end;
function TW1.dep_00492324: Integer; begin Result := 0; end;
procedure TW1.dep_00479174; begin end;
procedure TV0057B3BC.dep_0057B5EC; begin end;
function dep_0057A4BC(A, B, C, D: Integer): Word; begin Result := 0; end;
procedure dep_0057A890(W: Word; I: Integer); begin end;
function dep_008915A8: Integer; begin Result := 0; end;
procedure dep_004D1310(P: Pointer; A, B: Integer); begin end;
procedure dep_004D10C8(P: Pointer; DC: Integer; Q: Pointer; N: Integer); begin end;
function dep_00408B24(H, I: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408DE4(H, I, V: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004089EC(H: Integer): Integer; stdcall; begin Result := 0; end;
procedure TV0057B3BC.sub_0057B3BC;
var F: TW1; W: Word;
begin
  if (F5C <> nil) and not F65 then begin
    F := F5C;
    if F.F229 then F.dep_004765D8(False);
    F.dep_0048BD40(FE8);
    F.dep_0048BAEC(FEC);
    F.dep_0048B2A0(0);
    F.dep_0048B27C(0);
    F.dep_0048B2C8(F34);
    F.dep_0048B2EC(F38);
    dep_0057B5EC;
    W := dep_0057A4BC(F.F48, F.F4C, dep_008F7070[F64], 0);
    if W = 0 then raise dep_0040AF14.dep_00410DD4('Unsupported video mode');
    if FE0 then F.dep_004768D4(3) else F.dep_004768D4(0);
    dep_00408DE4(F.dep_00492324, -16, dep_00408B24(F.dep_00492324, -16) and Integer($FF3FFFFF));
    if (dep_00900038.dep_0047A1D0 <> F.F48) or (dep_00900038.dep_0047A1C4 <> F.F4C) or
      (dep_008915A8 <> dep_008F7070[F64]) then begin
      dep_0057A890(W, FE4);
      F66 := True;
    end;
    F.dep_00479174;
    dep_004D1310(F30, F34, F38);
    F60 := dep_004089EC(F5C.dep_00492324);
    dep_004D10C8(F30, F60, nil, 1);
    F65 := True;
  end;
end;
end.
