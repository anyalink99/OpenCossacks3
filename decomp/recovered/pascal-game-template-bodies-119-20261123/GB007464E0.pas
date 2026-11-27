unit GB007464E0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TR78 = record P: TVec3; D: TVec3; end;
TC = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..31] of Byte;
  F34: Single;
end;
TP = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  Pad1: array[0..2] of Byte;
  F34: Single;
  Pad2: array[0..7] of Byte;
  F40: TP;
  F44: TP;
  Pad3: array[0..11] of Byte;
  F54: TVec3;
end;
TItem = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TVec3;
  F60: TVec3;
end;
TS = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: AnsiString;
end;
TF34 = class;
TQ = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TF34;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00749CEC(I: Integer): TQ;
  function dep_00749EC4(C: TC): TItem;
end;
TF34 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: TL;
  function dep_0074A008(I: Integer): TS;
end;
TOX = class(TObject)
  procedure dep_004CA3D4(const V: TVec4);
  function dep_007C7D48: AnsiString;
end;
TO8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TOb = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TO8;
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TOX;
end;
TL44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TL24 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TL44;
end;
TX = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TF34;
  Pad1: array[0..19] of Byte;
  F4C: TC;
  Pad2: array[0..39] of Byte;
  F78: Boolean;
  function dep_00745560(K: Integer): TOb;
  function dep_00745654(O: TOb; K: Integer; F: Integer; const V: TVec3; const W: TVec4): TL24;
  procedure dep_00745A98(var Q: TQ; F: Integer);
  function dep_00745268: TP;
  procedure dep_00748254(A, B: TItem);
  procedure M(A, B: TP; C: TC);
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const V: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A3B9C(var V: TVec3; A: Single);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_00439FBC(X: Extended): Integer;
function dep_004A6BEC(A, B: Single): Single;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
procedure dep_004A23F8(var D: TVec3; const S: TVec3);
function dep_004A21C8(const V: TVec3; W: Single): TVec4;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00749CEC(I: Integer): TQ; begin Result := nil; end;
function TL.dep_00749EC4(C: TC): TItem; begin Result := nil; end;
function TF34.dep_0074A008(I: Integer): TS; begin Result := nil; end;
procedure TOX.dep_004CA3D4(const V: TVec4); begin end;
function TOX.dep_007C7D48: AnsiString; begin Result := ''; end;
function TOb.dep_0078EDEC: Integer; begin Result := 0; end;
function TOb.dep_0078E3E8(I: Integer): TOX; begin Result := nil; end;
function TL44.dep_00890D28: TVec3; begin end;
function TX.dep_00745560(K: Integer): TOb; begin Result := nil; end;
function TX.dep_00745654(O: TOb; K: Integer; F: Integer; const V: TVec3; const W: TVec4): TL24; begin Result := nil; end;
procedure TX.dep_00745A98(var Q: TQ; F: Integer); begin end;
function TX.dep_00745268: TP; begin Result := nil; end;
procedure TX.dep_00748254(A, B: TItem); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const V: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A3B9C(var V: TVec3; A: Single); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_00439FBC(X: Extended): Integer; begin Result := 0; end;
function dep_004A6BEC(A, B: Single): Single; begin Result := 0; end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
procedure dep_004A23F8(var D: TVec3; const S: TVec3); begin end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4; begin end;
procedure TX.M(A, B: TP; C: TC);
var D, Len, L10: Single; Prev: TP; L18: TQ; J, N: Integer; L24: TL24; First, Last: TItem;
  V3C, Dir, V54, V60, V6C: TVec3; O: TOb; Item: TItem;
begin
  if F34 = nil then Exit;
  O := dep_00745560(F34.FC);
  if O = nil then Exit;
  Dir := dep_004A3308(dep_004A2504(A.F54, B.F54));
  Dir.Y := 0;
  dep_004A328C(Dir);
  V6C := Dir;
  dep_004A3B9C(V6C, Pi / 2);
  D := dep_005103E0(A.F54, B.F54);
  Len := D - A.F34 / 2 - B.F34 / 2;
  V60 := dep_004A2338(B.F54, dep_004A368C(Dir, (B.F34 + Len) / 2));
  N := dep_00439FBC(Len / C.F34);
  L10 := N * C.F34;
  V3C := dep_004A2504(V60, dep_004A368C(Dir, L10 / 2));
  V3C.Y := dep_004A6BEC(A.F54.Y, B.F54.Y);
  Prev := B;
  Len := 0;
  First := nil;
  Last := nil;
  for J := 0 to N - 1 do begin
    dep_004A21B4(V54, dep_004A2338(V3C, dep_004A368C(Dir, Len)));
    if F78 then dep_004A23F8(V54, dep_004A368C(Dir, 0.0 * C.F34 / 2))
    else dep_004A23F8(V54, dep_004A368C(Dir, C.F34 / 2));
    Item := F34.F1C.dep_00749EC4(C);
    Item := Item;
    if J = 0 then First := Item
    else if J = N - 1 then Last := Item;
    L24 := dep_00745654(O, O.F8.F10, C.F10, V54, dep_004A21C8(V6C, 1));
    Item.F54 := L24.F44.dep_00890D28;
    Item.F60 := V6C;
    O.dep_0078E3E8(O.dep_0078EDEC - 1).dep_004CA3D4(dep_004A21C8(V6C, 1));
    F34.dep_0074A008(F34.F1C.dep_00425DDC - 1).F2C := O.dep_0078E3E8(O.dep_0078EDEC - 1).dep_007C7D48;
    with F34.F1C do begin
      dep_00749CEC(dep_00425DDC - 1).F3C := Self.F34;
      L18 := dep_00749CEC(dep_00425DDC - 1);
    end;
    dep_00745A98(L18, 0);
    if (Prev <> nil) and not Prev.F30 and not dep_00745268.F30 then begin
      Prev.F44 := dep_00745268;
      dep_00745268.F40 := Prev;
    end;
    Prev := dep_00745268;
    Len := Len + F4C.F34;
  end;
  if (First <> nil) and (Last <> nil) then dep_00748254(First, Last);
end;
end.
