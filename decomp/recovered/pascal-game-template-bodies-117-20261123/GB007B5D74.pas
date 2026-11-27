unit GB007B5D74;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec2 = record X, Y: Single; end;
PSingle = ^Single;
TPoint = record X, Y: Integer; end;
TCells = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad1: array[0..$1C-$C-1] of Byte;
  F1C: Integer;
  procedure dep_007D9374(const P: TVec3; var Pt: TPoint);
  function dep_007D7CA8(Y, X: Integer): Boolean;
  procedure dep_007D9440(const Pt: TPoint; var C: TVec3);
end;
T10C = class(TObject)
  F4: TCells;
  function dep_0084A7D8(X, Y: Integer): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: T10C;
  function sub_007B5D74(const P1, P2: TVec3; var Res: TVec3): Byte;
end;
var
  dep_008FC428: PSingle;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const V: TVec3): Single;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A368C(const V: TVec3; S: Single): TVec3;
function dep_007B5CB0(S: Single): Single;
procedure dep_0050FCA0(var V: TVec2; A: Single);
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A3988(const A, B: TVec3): Single;
function dep_004A6A5C(S: Single): Integer;
function dep_0050E43C(var AX, AZ: Single; X1, Y1, X2, Y2, PX, PZ, QX, QZ: Single): Boolean;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
procedure TCells.dep_007D9374(const P: TVec3; var Pt: TPoint); begin end;
function TCells.dep_007D7CA8(Y, X: Integer): Boolean; begin Result := False; end;
procedure TCells.dep_007D9440(const Pt: TPoint; var C: TVec3); begin end;
function T10C.dep_0084A7D8(X, Y: Integer): Boolean; begin Result := False; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A368C(const V: TVec3; S: Single): TVec3; begin end;
function dep_007B5CB0(S: Single): Single; begin Result := 0; end;
procedure dep_0050FCA0(var V: TVec2; A: Single); begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3988(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function dep_0050E43C(var AX, AZ: Single; X1, Y1, X2, Y2, PX, PZ, QX, QZ: Single): Boolean; begin Result := False; end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function TX.sub_007B5D74(const P1, P2: TVec3; var Res: TVec3): Byte;
var
  Pt, Pt2: TPoint;
  Len: Single;
  V1, V2, V3, D1, D2, D3, E1, E2, E3: TVec2;
  T, Len2: Single;
  B: Boolean;
  CellSize: Integer;
  S1, S2: Single;
  W, H: Integer;
  Cells: TCells;
  Dir, Cur, Next, C, Step: TVec3;
  Y: Integer;
  function dep_007B5CE0(X, Y: Integer): Boolean;
  begin
    Result := F10C.dep_0084A7D8(X, Y);
  end;
begin
  Cells := F10C.F4;
  W := Cells.F4;
  H := Cells.F8;
  Dir := dep_004A2504(P2, P1);
  Dir.Y := 0;
  Len := dep_004A31FC(Dir);
  if Len < dep_008FC428^ then
  begin
    Res := P1;
    Cells.dep_007D9374(Res, Pt);
    Y := Pt.Y;
    if (Y >= H) or (Y < 0) or (Pt.X >= W) or (Pt.X < 0) then begin Result := 1; Exit; end;
    if not dep_007B5CE0(Pt.X, Y) then Result := 2 else Result := 0;
    Exit;
  end;
  dep_004A35D4(Dir, 1 / Len);
  Next := P1;
  Cur := P1;
  Step := dep_004A368C(Dir, 0.05);
  S1 := dep_007B5CB0(Dir.X);
  S2 := dep_007B5CB0(Dir.Z);
  D1.X := -S1 * 0.25;
  D1.Y := 0.25 * S2;
  D2.X := 0.25 * S1;
  D2.Y := 0.25 * S2;
  D3.X := 0.25 * S1;
  D3.Y := -S2 * 0.25;
  CellSize := Cells.F1C;
  E1 := D1;
  E2 := D2;
  E3 := D3;
  dep_0050FCA0(E1, CellSize);
  dep_0050FCA0(E2, CellSize);
  dep_0050FCA0(E3, CellSize);
  Len2 := Len * Len;
  if dep_005103E0(P1, P2) < dep_008FC428^ then
  begin
    Res := P1;
    Cells.dep_007D9374(Res, Pt);
    Y := Pt.Y;
    if (Y >= H) or (Y < 0) or (Pt.X >= W) or (Pt.X < 0) then begin Result := 1; Exit; end;
    if not dep_007B5CE0(Pt.X, Y) then Result := 2 else Result := 0;
    Exit;
  end;
  while True do
  begin
    if dep_004A3988(Cur, P1) >= Len2 then begin Res := P2; Break; end;
    Res := Next;
    T := 2 * Next.X;
    if Abs(dep_004A6A5C(T) - T) < dep_008FC428^ then
      if Dir.X < 0 then Res.X := Res.X - 0.05 else Res.X := 0.05 + Res.X;
    T := 2 * Next.Z;
    if Abs(dep_004A6A5C(T) - T) < dep_008FC428^ then
      if Dir.Z < 0 then Res.Z := Res.Z - 0.05 else Res.Z := 0.05 + Res.Z;
    Cells.dep_007D9374(Res, Pt);
    if (Pt.Y >= H) or (Pt.Y < 0) or (Pt.X >= W) or (Pt.X < 0) then begin Result := 1; Res := Cur; Exit; end;
    if not dep_007B5CE0(Pt.X, Pt.Y) then begin Result := 2; Res := Cur; Exit; end;
    if not Cells.dep_007D7CA8(Pt.Y, Pt.X) then
    begin
      Pt2.X := (Pt.X div CellSize) * CellSize + CellSize div 2;
      Pt2.Y := (Pt.Y div CellSize) * CellSize + CellSize div 2;
      Cells.dep_007D9440(Pt2, C);
      C.X := C.X - 0.25;
      C.Z := C.Z - 0.25;
      V1.X := C.X + E1.X;
      V1.Y := C.Z + E1.Y;
      V2.X := C.X + E2.X;
      V2.Y := C.Z + E2.Y;
      V3.X := C.X + E3.X;
      V3.Y := C.Z + E3.Y;
    end
    else
    begin
      Cells.dep_007D9440(Pt, C);
      V1.X := C.X + D1.X;
      V1.Y := C.Z + D1.Y;
      V2.X := C.X + D2.X;
      V2.Y := C.Z + D2.Y;
      V3.X := C.X + D3.X;
      V3.Y := C.Z + D3.Y;
    end;
    B := dep_0050E43C(Cur.X, Cur.Z, V1.X, V1.Y, V2.X, V2.Y, P1.X, P1.Z, P2.X, P2.Z);
    if dep_0050E43C(Res.X, Res.Z, V2.X, V2.Y, V3.X, V3.Y, P1.X, P1.Z, P2.X, P2.Z) then
    begin
      if (not B) or (dep_004A3988(Res, P1) < dep_004A3988(Cur, P1)) then Cur := Res;
    end
    else if not B then Cur := Next;
    if dep_004A3988(Cur, P1) >= Len2 then begin Res := P2; Break; end;
    Next := dep_004A2338(Cur, Step);
  end;
  Result := 0;
  Res.Y := 0;
end;
end.
