unit GB005D1C60;
{$G+}
interface
uses GC005D1C60;
type
TRect = record Left, Top, Right, Bottom: Integer; end;
TBufs = array[0..1] of Cardinal;
TP4C = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
  procedure dep_004CD334(const R: TRect; W, H, M: Integer; S: Single);
end;
TP0 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TP4C;
end;
TP4 = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Byte;
end;
TP64 = class(TObject)
  procedure dep_0088F2D0(X: Integer);
  procedure dep_0088F318(X: Integer);
end;
TP = record
  F0: TP0;
  F4: TP4;
  Pad0: array[0..$3C-9] of Byte;
  F3C: Integer;
  F40: Integer;
  Pad1: array[0..$64-$44-1] of Byte;
  F64: TP64;
end;
PP = ^TP;
TF14 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TF28 = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Byte;
  procedure dep_004C111C(B: Byte);
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TF14;
  Pad1: array[0..$24-$18-1] of Byte;
  F24: Integer;
  F28: TF28;
  F2C: Integer;
  F30: Integer;
  Pad2: array[0..$41-$34-1] of Byte;
  F41: Boolean;
  Pad3: array[0..$44-$42-1] of Byte;
  F44: Integer;
  F48: Integer;
  Pad4: array[0..$54-$4C-1] of Byte;
  F54: Boolean;
  F55: Boolean;
  F56: Boolean;
  F57: Boolean;
  F58: Boolean;
  function dep_005D1C08(var P: TP): Boolean;
  procedure dep_005D2984(A, B: Integer);
  procedure dep_005D2AB4(var P: TP);
  procedure dep_005D2B9C(var P: TP);
  procedure dep_005D2ED0(var P: TP);
  procedure dep_005D2F4C(var P: TP);
  procedure dep_005D2F6C(var P: TP);
  procedure dep_005D2FAC(var P: TP);
  procedure dep_005D3018(var P: TP);
  function dep_005D3124: Boolean;
  function dep_005D316C: Boolean;
  procedure sub_005D1C60(var P: TP);
end;
procedure dep_004AFB1C(M: Cardinal); stdcall;
procedure dep_004AFC5C(X, Y, W, H: Integer); stdcall;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
implementation
procedure TP4C.dep_004CD334(const R: TRect; W, H, M: Integer; S: Single); begin end;
procedure TP64.dep_0088F2D0(X: Integer); begin end;
procedure TP64.dep_0088F318(X: Integer); begin end;
procedure TF28.dep_004C111C(B: Byte); begin end;
function TX.dep_005D1C08(var P: TP): Boolean; begin Result := False; end;
procedure TX.dep_005D2984(A, B: Integer); begin end;
procedure TX.dep_005D2AB4(var P: TP); begin end;
procedure TX.dep_005D2B9C(var P: TP); begin end;
procedure TX.dep_005D2ED0(var P: TP); begin end;
procedure TX.dep_005D2F4C(var P: TP); begin end;
procedure TX.dep_005D2F6C(var P: TP); begin end;
procedure TX.dep_005D2FAC(var P: TP); begin end;
procedure TX.dep_005D3018(var P: TP); begin end;
function TX.dep_005D3124: Boolean; begin Result := False; end;
function TX.dep_005D316C: Boolean; begin Result := False; end;
procedure dep_004AFB1C(M: Cardinal); begin end;
procedure dep_004AFC5C(X, Y, W, H: Integer); begin end;
procedure dep_004AFD74(M: Cardinal); begin end;
procedure dep_004AFDCC; begin end;
procedure dep_004AFD4C; begin end;
procedure TX.sub_005D1C60(var P: TP);
var Bufs: TBufs; R: TRect;
begin
  if not dep_005D3124 then Exit;
  F41 := True;
  dep_005D2984(P.F3C, P.F40);
  if P.F4.F120 <> F28.F19 then
  begin
    F54 := True;
    F28.dep_004C111C(P.F4.F120);
  end;
  if F56 then
  begin
    dep_005D2ED0(P);
    dep_005D2F4C(P);
  end;
  P.F64.dep_0088F2D0(F30);
  if dep_005D316C then
  begin
    if F57 then
      dep_005D2F6C(P)
    else if F14.F8 = 0 then
      dep_005D2B9C(P);
    if not F58 then
      dep_005D2FAC(P);
    Bufs[0] := $8CE0;
    Bufs[1] := $8D00;
    dep_00902498(2, @Bufs);
  end
  else if F58 then
    dep_005D3018(P);
  if dep_005D1C08(P) then
  begin
    P.F64.dep_0088F318(F30);
    if F54 then
      dep_005D2AB4(P);
    P.F64.dep_0088F2D0(F24);
  end;
  dep_004AFB1C($100);
  if (P.F3C <> F44) or (P.F40 <> F48) then
  begin
    R.Left := 0;
    R.Top := 0;
    R.Right := F44;
    R.Bottom := F48;
    dep_004AFC5C(0, 0, R.Right, R.Bottom);
    dep_004AFD74($1701);
    dep_004AFDCC;
    dep_004AFD4C;
    P.F0.F4C.dep_004CD334(R, F44, F48, $60, P.F0.F4C.FA4);
    dep_004AFD74($1700);
  end;
end;
end.
