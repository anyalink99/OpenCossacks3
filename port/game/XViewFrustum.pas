unit XViewFrustum;
{$I oc3.inc}

{ View frustum of the renderer: planes from the projection/model-view matrices, corners, ground intersections and the
  visible quadrangle on the ground (used for culling of terrain sectors, actors and the fog of war).
  Ported from this repository's decomp/ recovery and the disassembly of the game binary (0x828914..0x82B96C). }

interface

uses Classes, OSWVectorTypes, OSWVectorLists, XMath;

const
  { typed constant of the original (0x8FA714), also read by XHeightField }
  G_008FA714: Single = 1E-10;

type
  TXVector3fList = class(TAffineVectorList)
  public
    procedure Sub_0082AA94(const V: TAffineVector);              { AddUnique }
  end;

  TXViewFrustum = class(TObject)
  public
    FPlanes: array[0..5] of THmgPlane; { 04 }
    FCorners: array[0..7] of TAffineVector; { 64 }
    FField0183: array[0..7] of TAffineVector; { C4 corners in quad order, far ones scaled by FDepthScale }
    FField0781: TXVector3fList; { 124 }
    FField0184: TXVector3fList; { 128 }
    FField0780: Single; { 12C ground height }
    FDepthScale: Single; { 130 }
    FViewportWidth: Integer; { 134 }
    FViewportHeight: Integer; { 138 }
  public
    constructor Create;
    destructor Destroy; override;
    function Sub_0082AB74(X, Y, Z: Single): Boolean;
    procedure Sub_0082ABC8(V: Integer);
    procedure Sub_0082ABD4(V: Integer);
    procedure Sub_0082ABE0;
    procedure Sub_0082AC38(const A, B: TMatrix);
    procedure Sub_0082AD50;
    procedure Sub_0082AF0C(var Plane: THmgPlane);
    procedure Sub_0082AF2C;
    procedure Sub_0082B1F0;
    procedure Sub_0082B4D0(var Q: TXQuadrangle);
    procedure Sub_0082B4F4(var Q: TXQuadrangle);
    procedure Sub_0082B518(var R: TXQuadrangle; A, B: Single);
    procedure Sub_0082B594(var R: TXQuadrangle; A, B, C: Single);
    procedure Sub_0082B65C(var R: TXQuadrangle; A, B, C, D: Single);
    function Sub_0082B75C: Single;
    function Sub_0082B850: Single;
  end;

procedure Sub_00828914(const AV: TAffineVector; const A, B: TXQuadrangle; S: Single;
  var R18, R14, R10: TAffineVector; var RC, R8: Single);
procedure Sub_00828E3C(const P: array of TAffineVector; var Mn, Mx: TAffineVector);
function Sub_00828EF4(const P: array of TAffineVector): Boolean;
function Sub_00828F88(S: Single): ShortInt;
function Sub_00828FC0(const A, B, C, D: TAffineVector; X, Z: Single): Boolean;
function Sub_00829120(const Q: array of TAffineVector; var Res: Boolean; A, B, C, D: Single): Boolean;
procedure Sub_0082943C(const A0, B0: TXQuadrangle; var R: TXQuadrangle);
function Sub_008298B0(Check: Boolean; const Q1, Q2: TXQuadrangle; const A, B: TAffineVector): Boolean;
procedure Sub_00829BC4(Check: Boolean; const P1, P2: TXQuadrangle; I, J: Integer; var L1, L2: TList);
procedure Sub_00829F58(const A, B: TXQuadrangle; var L1, L2, L3, L4, L5, L6, L7, L8: TList);
procedure Sub_00829FC0(const A, B: array of TAffineVector; var R: array of TAffineVector);
procedure Sub_0082A748(const P: THmgPlane; var V: TAffineVector);
function Sub_0082A7B4(const P0, P1: TAffineVector; const Plane: THmgPlane; var R: TAffineVector): Boolean;
procedure Sub_0082A898(Obj: TAffineVectorList; var Dest: TXQuadrangle);

implementation

uses D7Compare, Math, D7Math, OSWGeometry, OSWScene;

const
  cBig = 3.4E38;
  cEps4: Extended = 1E-4;      { 0x828F7C / 0x829BB8 }
  cEps3: Extended = 1E-3;      { 0x828FB4 }

{ PORT: 0x829BC4 stores pointers to its own stack locals into the lists (they dangle after return); the port keeps
  heap copies so the intended points are read back. Freed by 0x829FC0. }
var
  GTempVectors: TList = nil;

function TempVector(const V: TAffineVector): PAffineVector;
begin
  New(Result);
  Result^ := V;
  if GTempVectors = nil then
    GTempVectors := TList.Create;
  GTempVectors.Add(Result);
end;

procedure FreeTempVectors;
var
  I: Integer;
begin
  if GTempVectors = nil then Exit;
  for I := 0 to GTempVectors.Count - 1 do
    Dispose(PAffineVector(GTempVectors[I]));
  GTempVectors.Clear;
end;

function ToQuad(const P: array of TAffineVector): TXQuadrangle;
var
  I: Integer;
begin
  for I := 0 to 3 do
    Result[I] := P[I];
end;

{ 0x828914 }
procedure Sub_00828914(const AV: TAffineVector; const A, B: TXQuadrangle; S: Single;
  var R18, R14, R10: TAffineVector; var RC, R8: Single);
var
  I: Integer;
  V, U, E1, E2: TAffineVector;
  C1, C2, D1, D2, Q, W: TXQuadrangle;
  T: Extended;
begin
  V := AV;
  Sub_004A328C(V);
  for I := 0 to 3 do
  begin
    C1[I] := Sub_004A2504(A[I], Sub_004A368C(V, Sub_004A29D0(A[I], V)));
    C2[I] := Sub_004A2504(B[I], Sub_004A368C(V, Sub_004A29D0(B[I], V)));
  end;
  R10 := Sub_004A2504(C1[0], C1[1]);
  Sub_004A328C(R10);
  Sub_004A2A60(R10, V, U);
  Sub_004A328C(U);
  { PORT: the Y of D1/D2 is not written in the original (stack garbage); 0 here }
  FillChar(D1, SizeOf(D1), 0);
  FillChar(D2, SizeOf(D2), 0);
  for I := 0 to 3 do
  begin
    D1[I][0] := Sub_004A29D0(C1[I], U);
    D1[I][2] := Sub_004A29D0(C1[I], R10);
    D2[I][0] := Sub_004A29D0(C2[I], U);
    D2[I][2] := Sub_004A29D0(C2[I], R10);
  end;
  Sub_0082943C(D1, D2, Q);
  for I := 0 to 3 do
    W[I] := Sub_004A2338(Sub_004A368C(U, Q[I][0]), Sub_004A368C(R10, Q[I][2]));
  if Sub_0050E8C8(D1, D2, Q) then ;  { both branches of the original compute the same W }
  E1 := Sub_004A2504(Q[0], Q[1]);
  E2 := Sub_004A2504(Q[1], Q[2]);
  R8 := Sub_004A31FC(E1) / 2;
  T := Abs(Sub_004A29D0(E1, E2)) / 2;
  R8 := T / Sub_004A31FC(E1) + R8;
  T := Sub_004A31FC(Sub_004A2A60(E1, E2)) / 2;
  RC := T / Sub_004A31FC(E1);
  for I := 0 to 3 do
    W[I] := Sub_004A2338(Sub_004A368C(U, Q[I][0]), Sub_004A368C(R10, Q[I][2]));
  if Sub_0050E8C8(D1, D2, Q) then
  begin
    R14 := Sub_004A27D0(W[0], W[2], 0.5, 0.5);
    Sub_004A23F8(R14, Sub_004A368C(V, Sub_004A29D0(A[0], V)));
  end;
  R18 := Sub_004A2338(R14, Sub_004A368C(V, S / 2));
end;

{ 0x828E3C }
procedure Sub_00828E3C(const P: array of TAffineVector; var Mn, Mx: TAffineVector);
var
  I, J: Integer;
  S: Single;
  V: TAffineVector;
begin
  Sub_004A2188(Mn, cBig, cBig, cBig);
  Sub_004A2188(Mx, -cBig, -cBig, -cBig);
  for I := 0 to 3 do
  begin
    V := P[I];
    for J := 0 to 2 do
    begin
      S := V[J];
      if S < Mn[J] then Mn[J] := S;
      if S > Mx[J] then Mx[J] := S;
    end;
  end;
end;

{ 0x828EF4: True when the quadrangle is axis aligned }
function Sub_00828EF4(const P: array of TAffineVector): Boolean;
var
  I, J: Integer;
begin
  Result := True;
  for I := 0 to 3 do
  begin
    J := (I + 1) mod 4;
    if (Abs(Abs(P[J][0]) - Abs(P[I][0])) > cEps4) and (Abs(Abs(P[J][2]) - Abs(P[I][2])) > cEps4) then
      Result := False;
  end;
end;

{ 0x828F88 }
function Sub_00828F88(S: Single): ShortInt;
var
  D: Double;
begin
  if cEps3 > Abs(S) then
    Result := 0
  else
  begin
    D := S;
    Result := D7Sign(D);                     { Math.Sign(Double) 0x43A2AC }
  end;
end;

{ 0x828FC0: point (X, Z) inside the quadrangle A B C D (signs of the edge determinants agree) }
function Sub_00828FC0(const A, B, C, D: TAffineVector; X, Z: Single): Boolean;
var
  S: array[0..3] of ShortInt;
  F: ShortInt;
  I: Integer;
begin
  S[0] := Sub_00828F88(Sub_0050DFE0(A[0] - X, B[0] - X, A[2] - Z, B[2] - Z));
  S[1] := Sub_00828F88(Sub_0050DFE0(B[0] - X, C[0] - X, B[2] - Z, C[2] - Z));
  S[2] := Sub_00828F88(Sub_0050DFE0(C[0] - X, D[0] - X, C[2] - Z, D[2] - Z));
  S[3] := Sub_00828F88(Sub_0050DFE0(D[0] - X, A[0] - X, D[2] - Z, A[2] - Z));
  F := 0;
  for I := 0 to 3 do
  begin
    if F = 0 then
      F := S[I];
    if (F <> S[I]) and (S[I] <> 0) then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := F <> 0;
end;

{ 0x829120: quadrangle Q against the rectangle [A..B] x [C..D]; Res = rectangle fully inside }
function Sub_00829120(const Q: array of TAffineVector; var Res: Boolean; A, B, C, D: Single): Boolean;
var
  U, V: Single;
  Pts: TXQuadrangle;
  I: Integer;
begin
  Result := False;
  Sub_004A2188(Pts[0], A, 0, C);
  Sub_004A2188(Pts[1], A, 0, D);
  Sub_004A2188(Pts[2], B, 0, D);
  Sub_004A2188(Pts[3], B, 0, C);
  if Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], A, C) and Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], B, C) and
     Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], B, D) and Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], A, D) then
  begin
    Res := True;
    Result := True;
    Exit;
  end;
  Res := False;
  for I := 0 to 3 do
    if Sub_00828FC0(Pts[0], Pts[1], Pts[2], Pts[3], Q[I][0], Q[I][2]) then
    begin
      Result := True;
      Exit;
    end;
  if Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], A, C) or Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], A, D) or
     Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], B, C) or Sub_00828FC0(Q[0], Q[1], Q[2], Q[3], B, D) then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    if Sub_0050DFF8(U, V, Q[I][0], Q[I][2], Q[(I + 1) and 3][0], Q[(I + 1) and 3][2], A, C, B, C) or
       Sub_0050DFF8(U, V, Q[I][0], Q[I][2], Q[(I + 1) and 3][0], Q[(I + 1) and 3][2], B, C, B, D) or
       Sub_0050DFF8(U, V, Q[I][0], Q[I][2], Q[(I + 1) and 3][0], Q[(I + 1) and 3][2], B, D, A, D) or
       Sub_0050DFF8(U, V, Q[I][0], Q[I][2], Q[(I + 1) and 3][0], Q[(I + 1) and 3][2], A, D, A, C) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

{ 0x82943C: smallest rectangle (over two edge directions of A) containing A and B }
procedure Sub_0082943C(const A0, B0: TXQuadrangle; var R: TXQuadrangle);
var
  I, J: Integer;
  Min1, Max1, Min2, Max2, Best: Single;
  P1, P2, P3, P4, D, E: TAffineVector;
  A, B, Q: TXQuadrangle;
begin
  A := A0;
  B := B0;
  for I := 0 to 3 do
    R[I] := NullVector;
  Best := cBig;
  for I := 0 to 3 do
  begin
    A[I][1] := 0;
    B[I][1] := 0;
  end;
  { PORT: P1..P4 are uninitialized in the original when no comparison succeeds }
  P1 := NullVector; P2 := NullVector; P3 := NullVector; P4 := NullVector;
  for I := 0 to 1 do
  begin
    Sub_004A2504(A[I], A[I + 1], D);
    Sub_004A328C(D);
    E := D;
    Sub_004A3A84(E, YVector, Pi / 2);
    Min1 := cBig;
    Max1 := -cBig;
    Min2 := cBig;
    Max2 := -cBig;
    for J := 0 to 3 do
    begin
      if Sub_004A29D0(D, A[J]) < Min1 then begin Min1 := Sub_004A29D0(D, A[J]); P1 := A[J]; end;
      if Sub_004A29D0(D, B[J]) < Min1 then begin Min1 := Sub_004A29D0(D, B[J]); P1 := B[J]; end;
      if Sub_004A29D0(D, A[J]) > Max1 then begin Max1 := Sub_004A29D0(D, A[J]); P2 := A[J]; end;
      if Sub_004A29D0(D, B[J]) > Max1 then begin Max1 := Sub_004A29D0(D, B[J]); P2 := B[J]; end;
      if Sub_004A29D0(E, A[J]) < Min2 then begin Min2 := Sub_004A29D0(E, A[J]); P3 := A[J]; end;
      if Sub_004A29D0(E, B[J]) < Min2 then begin Min2 := Sub_004A29D0(E, B[J]); P3 := B[J]; end;
      if Sub_004A29D0(E, A[J]) > Max2 then begin Max2 := Sub_004A29D0(E, A[J]); P4 := A[J]; end;
      if Sub_004A29D0(E, B[J]) > Max2 then begin Max2 := Sub_004A29D0(E, B[J]); P4 := B[J]; end;
    end;
    Sub_0050E688(P3, P1, E, Q[0]);
    Sub_0050E688(P2, P3, D, Q[1]);
    Sub_0050E688(P4, P2, E, Q[2]);
    Sub_0050E688(P1, P4, D, Q[3]);
    if Sub_0050E8C8(A, B, Q) then
      if Sub_0050EE6C(Q[0], Q[1], Q[2], Q[3]) < Best then
      begin
        Best := Sub_0050EE6C(Q[0], Q[1], Q[2], Q[3]);
        R := Q;
      end;
  end;
end;

{ 0x8298B0 }
function Sub_008298B0(Check: Boolean; const Q1, Q2: TXQuadrangle; const A, B: TAffineVector): Boolean;
var
  I, J, Cnt: Integer;
  Hit: Boolean;
  X, Z: Single;

  function Away: Boolean;
  begin
    Result := ((Abs(X - A[0]) > cEps4) or (Abs(Z - A[2]) > cEps4)) and
              ((Abs(X - B[0]) > cEps4) or (Abs(Z - B[2]) > cEps4));
  end;

begin
  Cnt := 0;
  Hit := False;
  Result := True;
  if Check then
    for I := 0 to 3 do
      for J := 0 to 3 do
        if not Sub_0050E164(X, Z, A[0], A[2], B[0], B[2], Q1[I][0], Q1[I][2], Q2[J][0], Q2[J][2]) then
          if Away then
            Result := False;
  for I := 0 to 3 do
  begin
    J := (I + 1) mod 4;
    if not Sub_0050E164(X, Z, A[0], A[2], B[0], B[2], Q1[I][0], Q1[I][2], Q1[J][0], Q1[J][2]) then
      if Away then
        Hit := True;
  end;
  for I := 0 to 3 do
  begin
    J := (I + 1) mod 4;
    if not Sub_0050E164(X, Z, A[0], A[2], B[0], B[2], Q2[I][0], Q2[I][2], Q2[J][0], Q2[J][2]) then
      if Away then
        Hit := True;
  end;
  if Hit then
    Result := False;
  if Sub_0050EF78(Q1[0], Q1[1], Q1[2], Q1[3], A[0], A[2]) = 1 then Inc(Cnt);
  if Sub_0050EF78(Q2[0], Q2[1], Q2[2], Q2[3], A[0], A[2]) = 1 then Inc(Cnt);
  if Sub_0050EF78(Q1[0], Q1[1], Q1[2], Q1[3], B[0], B[2]) = 1 then Inc(Cnt);
  if Sub_0050EF78(Q2[0], Q2[1], Q2[2], Q2[3], B[0], B[2]) = 1 then Inc(Cnt);
  if Cnt > 0 then
    Result := False;
end;

{ 0x829BC4: candidate edge lines of the union outline for the edge I-J of P1 and P2 }
procedure Sub_00829BC4(Check: Boolean; const P1, P2: TXQuadrangle; I, J: Integer; var L1, L2: TList);
var
  N: Integer;
  V1, V2, T: TAffineVector;
begin
  N := 0;
  if Sub_0050FD4C(P1[J], P1[I]) then
  begin
    Sub_004A2504(P2[J], P2[I], T);
    Sub_004A21B4(V1, Sub_004A27D0(P1[J], T, 1.0, 0.003));
    Sub_004A2504(P2[J], P2[I], T);
    Sub_004A21B4(V2, Sub_004A27D0(P1[J], T, 1.0, -0.003));
    if Sub_008298B0(Check, P1, P2, V1, V2) then
    begin
      L1.Add(TempVector(V1));
      L2.Add(TempVector(V2));
      Inc(N);
    end;
  end
  else if Sub_008298B0(Check, P1, P2, P1[J], P1[I]) then
  begin
    L1.Add(@P1[J]);
    L2.Add(@P1[I]);
    Inc(N);
  end;
  if not Sub_0050FD4C(P1[J], P2[I]) then
    if Sub_008298B0(Check, P1, P2, P1[J], P2[I]) then
    begin
      L1.Add(@P1[J]);
      L2.Add(@P2[I]);
      Inc(N);
    end;
  if not Sub_0050FD4C(P2[J], P1[I]) then
    if Sub_008298B0(Check, P1, P2, P2[J], P1[I]) then
    begin
      L1.Add(@P2[J]);
      L2.Add(@P1[I]);
      Inc(N);
    end;
  if Sub_0050FD4C(P2[J], P2[I]) then
  begin
    Sub_004A2504(P2[J], P2[I], T);
    Sub_004A21B4(V1, Sub_004A27D0(P2[J], T, 1.0, 0.003));
    Sub_004A2504(P2[J], P2[I], T);
    Sub_004A21B4(V2, Sub_004A27D0(P2[J], T, 1.0, -0.003));
    if Sub_008298B0(Check, P2, P2, V1, V2) then
    begin
      L1.Add(TempVector(V1));
      L2.Add(TempVector(V2));
      Inc(N);
    end;
  end
  else if Sub_008298B0(Check, P1, P2, P2[J], P2[I]) then
  begin
    L1.Add(@P2[J]);
    L2.Add(@P2[I]);
    Inc(N);
  end;
  if N = 0 then
  begin
    L1.Add(@P1[J]);
    L2.Add(@P1[I]);
    L1.Add(@P1[J]);
    L2.Add(@P2[I]);
    L1.Add(@P2[J]);
    L2.Add(@P1[I]);
    L1.Add(@P2[J]);
    L2.Add(@P2[I]);
  end;
end;

{ 0x829F58 }
procedure Sub_00829F58(const A, B: TXQuadrangle; var L1, L2, L3, L4, L5, L6, L7, L8: TList);
begin
  Sub_00829BC4(True, A, B, 0, 1, L1, L2);
  Sub_00829BC4(True, A, B, 2, 3, L3, L4);
  Sub_00829BC4(True, A, B, 1, 2, L5, L6);
  Sub_00829BC4(True, A, B, 0, 3, L7, L8);
end;

{ 0x829FC0: union quadrangle of two ground quadrangles }
procedure Sub_00829FC0(const A, B: array of TAffineVector; var R: array of TAffineVector);
var
  La, Lb, Lc, Ld, Le, Lf, Lg, Lh: TList;
  X, Z: Single;
  Ok: Boolean;
  I, J, K, M: Integer;
  QA, QB, Q: TXQuadrangle;
  Box1, Box2: TAABB;

  procedure SetR(const S: TXQuadrangle);
  var
    N: Integer;
  begin
    for N := 0 to 3 do
      R[N] := S[N];
  end;

  procedure FreeLists;
  begin
    La.Free; Lb.Free; Lc.Free; Ld.Free; Le.Free; Lf.Free; Lg.Free; Lh.Free;
    FreeTempVectors;
  end;

  function P(L: TList; Index: Integer): PAffineVector; inline;
  begin
    Result := PAffineVector(L.Items[Index]);
  end;

begin
  QA := ToQuad(A);
  QB := ToQuad(B);
  { the original tests A[0] four times }
  if Sub_0050FD4C(QA[0], NullVector) and Sub_0050FD4C(QA[0], NullVector) and
     Sub_0050FD4C(QA[0], NullVector) and Sub_0050FD4C(QA[0], NullVector) then
  begin
    SetR(QB);
    Exit;
  end;
  if Sub_0050FD4C(QB[0], NullVector) and Sub_0050FD4C(QB[0], NullVector) and
     Sub_0050FD4C(QB[0], NullVector) and Sub_0050FD4C(QB[0], NullVector) then
  begin
    SetR(QA);
    Exit;
  end;
  if Sub_0050E87C(QA, QB) then
  begin
    SetR(QA);
    Exit;
  end;
  FillChar(Q, SizeOf(Q), 0); { PORT: uninitialized in the original }
  if Sub_0050E8C8(QA, QA, QB) then
  begin
    SetR(QB);
    Exit;
  end;
  if Sub_0050E8C8(QB, QB, QA) then
  begin
    SetR(QA);
    Exit;
  end;
  if Sub_00828EF4(QA) and Sub_00828EF4(QB) then
  begin
    Sub_00828E3C(QA, Box1.Min, Box1.Max);
    Sub_00828E3C(QB, Box2.Min, Box2.Max);
    Sub_004C4DD8(Box1, Box2);
    Sub_004A2188(R[0], Box1.Min[0], 0, Box1.Min[2]);
    Sub_004A2188(R[1], Box1.Min[0], 0, Box1.Max[2]);
    Sub_004A2188(R[2], Box1.Max[0], 0, Box1.Max[2]);
    Sub_004A2188(R[3], Box1.Max[0], 0, Box1.Min[2]);
    Exit;
  end;
  La := TList.Create;
  Lb := TList.Create;
  Lc := TList.Create;
  Ld := TList.Create;
  Le := TList.Create;
  Lf := TList.Create;
  Lg := TList.Create;
  Lh := TList.Create;
  Sub_00829F58(QA, QB, La, Lb, Lc, Ld, Lg, Lh, Le, Lf);
  Ok := False; { PORT: uninitialized in the original when a list is empty }
  for I := 0 to La.Count - 1 do
    for J := 0 to Lc.Count - 1 do
      for K := 0 to Lg.Count - 1 do
        for M := 0 to Le.Count - 1 do
        begin
          if Sub_0050E24C(X, Z, P(La, I)^[0], P(La, I)^[2], P(Lb, I)^[0], P(Lb, I)^[2],
                          P(Le, M)^[0], P(Le, M)^[2], P(Lf, M)^[0], P(Lf, M)^[2]) then
            Sub_004A2188(Q[0], X, 0, Z);
          if Sub_0050E24C(X, Z, P(La, I)^[0], P(La, I)^[2], P(Lb, I)^[0], P(Lb, I)^[2],
                          P(Lg, K)^[0], P(Lg, K)^[2], P(Lh, K)^[0], P(Lh, K)^[2]) then
            Sub_004A2188(Q[1], X, 0, Z);
          if Sub_0050E24C(X, Z, P(Lc, J)^[0], P(Lc, J)^[2], P(Ld, J)^[0], P(Ld, J)^[2],
                          P(Lg, K)^[0], P(Lg, K)^[2], P(Lh, K)^[0], P(Lh, K)^[2]) then
            Sub_004A2188(Q[2], X, 0, Z);
          if Sub_0050E24C(X, Z, P(Lc, J)^[0], P(Lc, J)^[2], P(Ld, J)^[0], P(Ld, J)^[2],
                          P(Le, M)^[0], P(Le, M)^[2], P(Lf, M)^[0], P(Lf, M)^[2]) then
            Sub_004A2188(Q[3], X, 0, Z);
          Sub_0050E6F8(Q, 2.0);
          Ok := Sub_0050E8C8(QA, QB, Q);
          if (Sub_004A31FC(Q[0]) > 10000.0) or (Sub_004A31FC(Q[1]) > 10000.0) or
             (Sub_004A31FC(Q[2]) > 10000.0) or (Sub_004A31FC(Q[3]) > 10000.0) then
            Ok := False;
          if Ok then
          begin
            SetR(Q);
            FreeLists;
            Exit;
          end;
        end;
  if not Ok then
  begin
    Sub_004A21B4(Q[0], P(Lc, 0)^);
    Sub_004A21B4(Q[1], P(Ld, 0)^);
    Sub_004A21B4(Q[2], P(La, 0)^);
    Sub_004A21B4(Q[3], P(Lb, 0)^);
  end;
  Sub_0050E6F8(Q, 2.0);
  Ok := Sub_0050E8C8(QA, QB, Q);
  if not Ok then
  begin
    Sub_004A21B4(Q[0], QA[0]);
    Sub_004A21B4(Q[1], QB[1]);
  end;
  SetR(Q);
  FreeLists;
end;

{ 0x82A748: a point of the plane }
procedure Sub_0082A748(const P: THmgPlane; var V: TAffineVector);
begin
  Sub_004A21A0(V, NullHmgVector);
  if Abs(P[0]) > G_008FA714 then
  begin
    V[0] := -P[3] / P[0];
    Exit;
  end;
  if Abs(P[1]) > G_008FA714 then
    V[1] := -P[3] / P[1]
  else if Abs(P[2]) > G_008FA714 then
    V[2] := -P[3] / P[2];
end;

{ 0x82A7B4: segment P0-P1 against the plane; R = intersection }
function Sub_0082A7B4(const P0, P1: TAffineVector; const Plane: THmgPlane; var R: TAffineVector): Boolean;
var
  Normal, PlanePt, V78: TAffineVector;
  Q2C, Q3C, Q4C, Q5C, Q6C, T88: TVector;
begin
  Sub_004A21B4(R, NullVector);
  Sub_004A227C(Q5C, P0, 0);
  Sub_004A227C(Q6C, P1, 0);
  Sub_004A21A0(Normal, Plane);
  Sub_0082A748(Plane, V78);
  Sub_004A21B4(PlanePt, V78);
  Sub_004A227C(Q3C, Normal, 0);
  Sub_004A227C(Q2C, PlanePt, 0);
  Result := False;
  Sub_004A257C(Q6C, Q5C, T88);
  if Sub_004A74DC(Q5C, T88, Q2C, Q3C, @Q4C) then
  begin
    Result := Sub_004A58DC(PAffineVector(@Q5C)^, PAffineVector(@Q2C)^, PAffineVector(@Q3C)^) <>
              Sub_004A58DC(PAffineVector(@Q6C)^, PAffineVector(@Q2C)^, PAffineVector(@Q3C)^);
    if Result then
      Sub_004A21A0(R, Q4C);
  end;
end;

{ 0x82A898: orders the 4 points of the list into a convex quadrangle (diagonals I-K and J-L intersect) }
procedure Sub_0082A898(Obj: TAffineVectorList; var Dest: TXQuadrangle);
var
  I, J, K, L: Byte;
  X, Y: Single;
begin
  for L := 0 to 3 do
    Sub_004A21B4(Dest[L], NullVector);
  if (Obj <> nil) and (Obj.Count = 4) then
    for I := 0 to 3 do
      for J := 0 to 3 do
        for K := 0 to 3 do
          for L := 0 to 3 do
            if (I <> J) and (I <> K) and (L <> I) and (J <> K) and (L <> J) and (L <> K) then
              if Sub_0050E4D0(True, X, Y,
                Obj.Sub_004A9D98(I)[0], Obj.Sub_004A9D98(I)[2],
                Obj.Sub_004A9D98(K)[0], Obj.Sub_004A9D98(K)[2],
                Obj.Sub_004A9D98(J)[0], Obj.Sub_004A9D98(J)[2],
                Obj.Sub_004A9D98(L)[0], Obj.Sub_004A9D98(L)[2]) then
              begin
                Sub_004A21B4(Dest[0], Obj.Sub_004A9D98(I));
                Sub_004A21B4(Dest[1], Obj.Sub_004A9D98(J));
                Sub_004A21B4(Dest[2], Obj.Sub_004A9D98(K));
                Sub_004A21B4(Dest[3], Obj.Sub_004A9D98(L));
                Exit;
              end;
end;

{ TXVector3fList }

{ 0x82AA94 }
procedure TXVector3fList.Sub_0082AA94(const V: TAffineVector);
begin
  if Sub_004A9E20(V) >= 0 then Exit;
  Sub_004A9C10(V);
end;

{ TXViewFrustum }

{ 0x82AAB4 }
constructor TXViewFrustum.Create;
begin
  inherited Create;
  FField0781 := TXVector3fList.Create;
  FField0184 := TXVector3fList.Create;
  Sub_0082ABE0;
  FDepthScale := 1.0;
  FViewportWidth := 0;
  FViewportHeight := 0;
  FField0780 := 0;
end;

{ 0x82AB38 }
destructor TXViewFrustum.Destroy;
begin
  FField0781.Free;
  FField0184.Free;
  inherited Destroy;
end;

{ 0x82AB74 }
function TXViewFrustum.Sub_0082AB74(X, Y, Z: Single): Boolean;
var
  V: TAffineVector;
  I: Integer;
begin
  Sub_004A2188(V, X, Y, Z);
  for I := 0 to 5 do
    if NotTrue(Sub_004A582C(FPlanes[I], V) > 0) then
    begin
      Result := False;
      Exit;
    end;
  Result := True;
end;

{ 0x82ABC8 }
procedure TXViewFrustum.Sub_0082ABC8(V: Integer);
begin
  if V >= 0 then FViewportWidth := V;
end;

{ 0x82ABD4 }
procedure TXViewFrustum.Sub_0082ABD4(V: Integer);
begin
  if V >= 0 then FViewportHeight := V;
end;

{ 0x82ABE0 }
procedure TXViewFrustum.Sub_0082ABE0;
var
  I: Integer;
begin
  for I := 0 to 5 do
    Sub_004A229C(FPlanes[I], NullHmgVector);
  for I := 0 to 3 do
  begin
    Sub_004A21A0(FCorners[I], NullHmgVector);
    Sub_004A21A0(FCorners[I + 4], NullHmgVector);
  end;
end;

{ 0x82AC38: planes from the product of the two matrices (B * A) }
procedure TXViewFrustum.Sub_0082AC38(const A, B: TMatrix);
var
  M: TMatrix;
  R: Integer;
begin
  Sub_004A4438(B, A, M);
  for R := 0 to 3 do
  begin
    FPlanes[0][R] := M[R][3] - M[R][0];
    FPlanes[1][R] := M[R][3] + M[R][0];
    FPlanes[2][R] := M[R][3] + M[R][1];
    FPlanes[3][R] := M[R][3] - M[R][1];
    FPlanes[4][R] := M[R][3] - M[R][2];
    FPlanes[5][R] := M[R][3] + M[R][2];
  end;
  Sub_0082AD50;
end;

{ 0x82AD50 }
procedure TXViewFrustum.Sub_0082AD50;
var
  I: Integer;
  T, S: TAffineVector;
begin
  Sub_004A7890(FPlanes[3], FPlanes[5], FPlanes[1], FCorners[0]);
  Sub_004A7890(FPlanes[3], FPlanes[4], FPlanes[1], FCorners[1]);
  Sub_004A7890(FPlanes[3], FPlanes[4], FPlanes[0], FCorners[2]);
  Sub_004A7890(FPlanes[3], FPlanes[5], FPlanes[0], FCorners[3]);
  Sub_004A7890(FPlanes[2], FPlanes[5], FPlanes[1], FCorners[4]);
  Sub_004A7890(FPlanes[2], FPlanes[4], FPlanes[1], FCorners[5]);
  Sub_004A7890(FPlanes[2], FPlanes[4], FPlanes[0], FCorners[6]);
  Sub_004A7890(FPlanes[2], FPlanes[5], FPlanes[0], FCorners[7]);
  FField0183[0] := FCorners[4];
  FField0183[1] := FCorners[0];
  FField0183[2] := FCorners[3];
  FField0183[3] := FCorners[7];
  FField0183[4] := FCorners[5];
  FField0183[5] := FCorners[1];
  FField0183[6] := FCorners[2];
  FField0183[7] := FCorners[6];
  for I := 0 to 3 do
  begin
    Sub_004A2504(FField0183[I + 4], FField0183[I], T);
    Sub_004A368C(T, FDepthScale, S);
    FField0183[I + 4] := Sub_004A2338(FField0183[I], S);
  end;
end;

{ 0x82AF0C: horizontal plane at the ground height }
procedure TXViewFrustum.Sub_0082AF0C(var Plane: THmgPlane);
begin
  Sub_004A225C(Plane, 0, 1.0, 0, -FField0780);
end;

{ 0x82AF2C }
procedure TXViewFrustum.Sub_0082AF2C;
const
  E: array[0..11, 0..1] of Integer = ((0, 4), (1, 5), (2, 6), (3, 7), (0, 1), (1, 2), (2, 3), (3, 0),
    (4, 5), (5, 6), (6, 7), (7, 4));
var
  Plane: THmgPlane;
  P0, P1, R: TAffineVector;
  I: Integer;
begin
  FField0781.Sub_004A96C4;
  Sub_0082AF0C(Plane);
  for I := 0 to 11 do
  begin
    Sub_004A21B4(P0, FCorners[E[I][0]]);
    Sub_004A21B4(P1, FCorners[E[I][1]]);
    if Sub_0082A7B4(P0, P1, Plane, R) then
      FField0781.Sub_0082AA94(R);
  end;
end;

{ 0x82B1F0 }
procedure TXViewFrustum.Sub_0082B1F0;
const
  E: array[0..11, 0..1] of Integer = ((1, 0), (5, 4), (6, 7), (2, 3), (1, 5), (5, 6), (6, 2), (2, 1),
    (0, 4), (4, 7), (7, 3), (3, 0));
var
  Plane: THmgPlane;
  P0, P1, R: TAffineVector;
  I: Integer;
begin
  FField0184.Sub_004A96C4;
  Sub_0082AF0C(Plane);
  for I := 0 to 11 do
  begin
    Sub_004A21B4(P0, FField0183[E[I][0]]);
    Sub_004A21B4(P1, FField0183[E[I][1]]);
    if Sub_0082A7B4(P0, P1, Plane, R) then
      FField0184.Sub_0082AA94(R);
  end;
end;

{ 0x82B4D0 }
procedure TXViewFrustum.Sub_0082B4D0(var Q: TXQuadrangle);
begin
  Sub_0082AD50;
  Sub_0082AF2C;
  Sub_0082A898(FField0781, Q);
end;

{ 0x82B4F4 }
procedure TXViewFrustum.Sub_0082B4F4(var Q: TXQuadrangle);
begin
  Sub_0082AD50;
  Sub_0082B1F0;
  Sub_0082A898(FField0184, Q);
end;

{ 0x82B518 }
procedure TXViewFrustum.Sub_0082B518(var R: TXQuadrangle; A, B: Single);
var
  Q1, Q2, T: TXQuadrangle;
begin
  FField0780 := A;
  Sub_0082B4D0(Q1);
  FField0780 := B;
  Sub_0082B4D0(Q2);
  Sub_0050EA00(Q1[0], Q1[1], Q1[2], Q1[3]);
  Sub_0050F524(Q2, Q1);
  Sub_00829FC0(Q1, Q2, T);
  R := T;
end;

{ 0x82B594 }
procedure TXViewFrustum.Sub_0082B594(var R: TXQuadrangle; A, B, C: Single);
var
  Q1, Q2, Q3, T: TXQuadrangle;
begin
  FField0780 := A;
  Sub_0082B4D0(Q1);
  Sub_0050EA00(Q1[0], Q1[1], Q1[2], Q1[3]);
  FField0780 := B;
  Sub_0082B4D0(Q2);
  Sub_0050F524(Q2, Q1);
  Sub_00829FC0(Q1, Q2, T);
  Q1 := T;
  FField0780 := C;
  Sub_0082B4D0(Q3);
  Sub_0050F524(Q3, Q1);
  Sub_00829FC0(Q1, Q3, T);
  R := T;
end;

{ 0x82B65C }
procedure TXViewFrustum.Sub_0082B65C(var R: TXQuadrangle; A, B, C, D: Single);
var
  Q1, Q2, Q3, T: TXQuadrangle;
begin
  FField0780 := A;
  Sub_0082B4D0(Q1);
  Sub_0050EA00(Q1[0], Q1[1], Q1[2], Q1[3]);
  FField0780 := B;
  Sub_0082B4D0(Q2);
  Sub_0050F524(Q2, Q1);
  Sub_00829FC0(Q1, Q2, T);
  Q1 := T;
  FField0780 := C;
  Sub_0082B4D0(Q2);
  Sub_0050F524(Q2, Q1);
  Sub_00829FC0(Q1, Q2, T);
  Q1 := T;
  FField0780 := D;
  Sub_0082B4D0(Q3);
  Sub_0050F524(Q3, Q1);
  Sub_00829FC0(Q1, Q3, T);
  R := T;
end;

{ 0x82B75C }
function TXViewFrustum.Sub_0082B75C: Single;
var
  Mn, Mx, V: Single;
  I: Integer;
begin
  Mn := cBig;
  Mx := -cBig;
  for I := 0 to 1 do
  begin
    Mn := Sub_004A6B7C(Mn, FCorners[I][1]);
    Mn := Sub_004A6B7C(Mn, FCorners[I + 4][1]);
    Mx := Sub_004A6BEC(Mx, FCorners[I][1]);
    Mx := Sub_004A6BEC(Mx, FCorners[I + 4][1]);
  end;
  I := 0;
  V := FCorners[I][1];
  if not ((Abs(V - Mn) > G_008FA714) and (Abs(V - Mx) > G_008FA714)) then
    V := FCorners[I + 4][1];
  Result := V;
end;

{ 0x82B850 }
function TXViewFrustum.Sub_0082B850: Single;
var
  Mn, Mx, V: Single;
  B: Boolean;
  I: Integer;
begin
  Mn := cBig;
  Mx := -cBig;
  B := False;
  for I := 0 to 1 do
  begin
    Mn := Sub_004A6B7C(Mn, FCorners[I][1]);
    Mn := Sub_004A6B7C(Mn, FCorners[I + 4][1]);
    Mx := Sub_004A6BEC(Mx, FCorners[I][1]);
    Mx := Sub_004A6BEC(Mx, FCorners[I + 4][1]);
  end;
  I := 1;
  V := FCorners[I][1];
  if not ((Abs(V - Mn) > G_008FA714) and (Abs(V - Mx) > G_008FA714)) then
  begin
    V := FCorners[I + 4][1];
    if not ((Abs(V - Mn) > G_008FA714) and (Abs(V - Mx) > G_008FA714)) then
      B := True;
  end;
  if B then
    V := Sub_004A6B7C(FCorners[0][1], FCorners[4][1]);
  Result := V;
end;

initialization

finalization
  FreeTempVectors;
  GTempVectors.Free;

end.
