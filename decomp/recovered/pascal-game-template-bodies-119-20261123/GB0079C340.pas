unit GB0079C340;
interface
type
TVec3 = record X, Y, Z: Single; end;
TD = class(TObject) Pad0: array[4..$13] of Byte; F14: Byte; end;
TC = class(TObject) Pad0: array[4..$5B] of Byte; F5C: TD; end;
TB = class(TObject) Pad0: array[4..$33] of Byte; F34: TC; end;
TA = class(TObject) F4: TB; end;
TF = class(TObject) F4, F8: Integer; end;
TE = class(TObject) F4: TF; end;
TItem = class(TObject)
  function dep_00791F04(N: Integer): Single;
  function dep_00791F28: Single;
end;
TL = class(TObject)
  Pad0: array[4..7] of Byte;
  F8: Byte;
  Pad1: array[9..$F] of Byte;
  F10: TA;
  function dep_0079AF38(I: Integer): TItem;
end;
TX = class(TObject)
  F4: Single;
  Pad0: array[8..$27] of Byte;
  F28: Single;
  Pad1: array[$2C..$2F] of Byte;
  F30: Single;
  F34: TL;
  F38: TE;
  function dep_0079BDC0(A: TObject): Integer;
  function dep_0079BE00(A: TObject): Integer;
  procedure dep_0079C1A8(I: TItem; const A, B: TVec3; S: Single);
  procedure dep_0079C8A4(N, M: Integer);
  procedure dep_0079CAD8(const A: TVec3; const B: TVec3; N, M: Integer; S: Single);
  procedure sub_0079C340(const P1, P2: TVec3; A1: TObject; A2: Single);
end;
function dep_0050FBB4(V, Lo, Hi: Single): Boolean;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TItem.dep_00791F04(N: Integer): Single; begin Result := 0; end;
function TItem.dep_00791F28: Single; begin Result := 0; end;
function TL.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function TX.dep_0079BDC0(A: TObject): Integer; begin Result := 0; end;
function TX.dep_0079BE00(A: TObject): Integer; begin Result := 0; end;
procedure TX.dep_0079C1A8(I: TItem; const A, B: TVec3; S: Single); begin end;
procedure TX.dep_0079C8A4(N, M: Integer); begin end;
procedure TX.dep_0079CAD8(const A: TVec3; const B: TVec3; N, M: Integer; S: Single); begin end;
function dep_0050FBB4(V, Lo, Hi: Single): Boolean; begin Result := False; end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_0079C340(const P1, P2: TVec3; A1: TObject; A2: Single);
var
  L8, LC, L10, L14, L18, L1C: Single;
  L20: Integer;
  L24: TItem;
  L30, L3C: TVec3;
  J: Integer;
begin
  A1 := A1;
  with F38.F4 do
  begin
    L18 := F4;
    L1C := F8;
  end;
  L8 := L18 / Sqrt(F34.F10.F4.F34.F5C.F14);
  LC := L1C / Sqrt(F34.F10.F4.F34.F5C.F14);
  if not dep_0050FBB4(F28, -L8 / 2, L8 / 2) then Exit;
  if not dep_0050FBB4(F30, -LC / 2, LC / 2) then Exit;
  L30 := P2;
  if dep_0079BDC0(A1) <= 0 then Exit;
  if dep_0079BDC0(A1) = 1 then
  begin
    L24 := F34.dep_0079AF38(dep_0079BE00(A1));
    dep_0079C1A8(L24, P1, P2, A2);
    Exit;
  end;
  J := dep_0079BE00(A1);
  L20 := J + dep_0079BDC0(A1) div 2 + dep_0079BDC0(A1) mod 2 - 1;
  dep_004A35D4(L30, -1);
  L24 := F34.dep_0079AF38(J);
  L10 := L24.dep_00791F04(0);
  L14 := L24.dep_00791F28;
  L3C := dep_004A2338(P1, dep_004A368C(L30, L10 / 2 + F4 / 2));
  if not (dep_0050FBB4(L3C.X, -L8 / 2, L8 / 2) and dep_0050FBB4(L3C.Z, -LC / 2, LC / 2)) then
  begin
    F34.F8 := 0;
    Exit;
  end;
  dep_0079C8A4(J, L20);
  dep_0079CAD8(P1, L30, J, L20, A2 / 2);
  J := L20 + 1;
  L20 := dep_0079BE00(A1) + dep_0079BDC0(A1) - 1;
  dep_004A35D4(L30, -1);
  L24 := F34.dep_0079AF38(J);
  L10 := L24.dep_00791F04(0);
  L14 := L24.dep_00791F28;
  L3C := dep_004A2338(P1, dep_004A368C(L30, L10 / 2 + F4 / 2));
  if not (dep_0050FBB4(L3C.X, -L8 / 2, L8 / 2) and dep_0050FBB4(L3C.Z, -LC / 2, LC / 2)) then
  begin
    F34.F8 := 0;
    Exit;
  end;
  dep_0079CAD8(P1, L30, J, L20, A2 / 2);
end;
end.
