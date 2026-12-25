unit XPath;
{$I oc3.inc}

{ Grid path finder of the game (native unit XPath, code 0x85BC44..0x85F913): the A* node list TXAStarList (VMT
  0x85BAB8, size 0x1C) and the path finder TXPath (VMT 0x85BBF8, size 0x38). The search runs from both ends over the
  world's path cell grid (XWorld.TXWorld.FField0582, 12-byte TXAStarCell), then the cell path is straightened
  (0x85BF50, 0x85C398) and scaled to collision mask coordinates. The free-cell flood fills (0x85D154, 0x85D598) and
  the formation quad marking (0x85DB28, 0x85C8D4) serve the stretch brush. Ported literally from the disassembly of
  decomp/game-g/cossacks.exe; field layout from port/decl/XPath.pas (native constructor 0x85BE1C, destructor
  0x85BE98). Loop variables whose value is used after the loop are written as while loops so the exit values match
  the original code. }

interface

uses
  OSWPersistentClasses, OSWVectorTypes, OSWVectorLists, XPathTypes;

type
  TXPathCell = record
    X, Y: Integer;
  end;
  TXPathCellArray = array of TXPathCell;
  PXAStarCell = ^TXAStarCell;

  TXAStarList = class(TPersistentObjectList)
  public
    function Sub_0085BC44(A, B: PXAStarCell; GX, GY: Integer): Boolean;  { A before B (cost + Chebyshev distance) }
    procedure Sub_0085BD04(A: PXAStarCell; GX, GY: Word);                { sorted insert }
  end;

  TXPath = class(TObject)
  public
    FWorld: TObject;                              { 04 XWorld.TXWorld }
    FCollision: TObject;                          { 08 XCollisionMask.TXCollisionInterface }
    FCount: Integer;                              { 0C path length }
    FStart: TXPathCell;                           { 10 }
    FGoal: TXPathCell;                            { 18 }
    FCells: TXPathCellArray;                      { 20 path in grid cells }
    FLists: array[0..1] of TXPathCellArray;       { 24 }
    FOpen: TXAStarList;                           { 2C search list of the start side }
    FClosed: TXAStarList;                         { 30 search list of the goal side }
    FPath: TXPathCellArray;                       { 34 path in mask coordinates }
    constructor Create;                                             { 0x85BE1C }
    destructor Destroy; override;                                   { 0x85BE98 }
    procedure Sub_0085BF0C(A, B, C: Integer);                       { remove cells A..B-1 }
    function Sub_0085BF50(var N: Integer): Boolean;                 { straighten L-steps }
    function Sub_0085C398(var N: Integer): Boolean;                 { cut corners }
    procedure Sub_0085C814(var N: Integer);                         { smooth }
    procedure Sub_0085C838(X1, Y1, X2, Y2: Integer);                { reset grid costs }
    function Sub_0085C8D4(A, B: TObject; GX, GY, N: Integer): Boolean;  { formation quad overlaps }
    procedure Sub_0085D120(X, Y: Integer; var MinX, MinY, MaxX, MaxY: Integer);
    procedure Sub_0085D154(X, Y, D: Integer; var OX, OY: Integer);  { nearest free cell }
    procedure Sub_0085D598(P1, P2: Integer; var Dist: Integer; MaxDist, IdleLimit: Integer; var RX, RY: Integer;
      A, B: TObject; N: Integer; var MinX, MinY, MaxX, MaxY: Integer);
    procedure Sub_0085DB28(const Q: array of TAffineVector; var MinX, MinY, MaxX, MaxY: Integer);  { mark quad }
    function Sub_0085DDF0: Boolean;                                 { find the path FStart -> FGoal }
    procedure Sub_0085F618;                                         { path to the owner's track points }
    procedure Sub_0085F800(P: TAffineVectorList);                   { path corners as world points }
  end;

implementation

uses
  D7Math, Types, OSWGeometry, XMath, XWorld, XCollisionMask, XGroup, XStretchBrush, XGameObject, XTrackPoint;

{ TXAStarList }

{ 0x85BC44 }
function TXAStarList.Sub_0085BC44(A, B: PXAStarCell; GX, GY: Integer): Boolean;
var
  AY, BY, AX, BX, DA0, DA1, DB0, DB1, HA, HB: Integer;
begin
  AY := A^.Y;
  BY := B^.Y;
  AX := A^.X;
  BX := B^.X;
  DA0 := Abs(AY - GX);
  DA1 := Abs(AX - GY);
  if DA0 > DA1 then
    HA := DA0
  else
    HA := DA1;
  DB0 := Abs(BY - GX);
  DB1 := Abs(BX - GY);
  if DB0 > DB1 then
    HB := DB0
  else
    HB := DB1;
  if B^.Cost + HB > A^.Cost + HA then
    Result := True
  else if B^.Cost + HB = A^.Cost + HA then
  begin
    if HA < HB then
      Result := True
    else if (HA = HB) and (DA0 + DA1 < DB0 + DB1) then
      Result := True
    else
      Result := False;
  end
  else
    Result := False;
end;

{ 0x85BD04 }
procedure TXAStarList.Sub_0085BD04(A: PXAStarCell; GX, GY: Word);
var
  Step, I: Integer;
begin
  Step := Count div 2;
  I := Step + Count mod 2;
  while Step > 0 do
  begin
    if Sub_0085BC44(A, PXAStarCell(List^[I]), GX, GY) then
      Dec(I, Step)
    else
      Inc(I, Step);
    if I < 0 then
      I := 0;
    if I > Count - 1 then
      I := Count - 1;
    if Step > 1 then
      Step := Step div 2 + Step mod 2
    else
      Step := 0;
  end;
  if I < 0 then
    I := 0;
  if I > Count - 1 then
    I := Count - 1;
  if Count > I then
  begin
    if not Sub_0085BC44(A, PXAStarCell(List^[I]), GX, GY) then
      Inc(I)
    else if (I > 0) and Sub_0085BC44(A, PXAStarCell(List^[I - 1]), GX, GY) then
      Dec(I);
  end;
  if I < 0 then
    I := 0;
  if I > Count then
    I := Count;
  Sub_0089DF80(I, TObject(A));
end;

{ TXPath }

constructor TXPath.Create;
begin
  inherited Create;
  FOpen := TXAStarList.Create;
  FOpen.OwnsItems := False;
  FClosed := TXAStarList.Create;
  FClosed.OwnsItems := False;
  FWorld := nil;
  FCollision := nil;
  FStart.X := 0;
  FStart.Y := 0;
  FGoal.X := 0;
  FGoal.Y := 0;
  FCount := 0;
end;

destructor TXPath.Destroy;
begin
  FOpen.Destroy;
  FClosed.Destroy;
  FCells := nil;
  FLists[0] := nil;
  FLists[1] := nil;
  FPath := nil;
  inherited Destroy;
end;

{ 0x85BF0C }
procedure TXPath.Sub_0085BF0C(A, B, C: Integer);
var
  I: Integer;
begin
  B := B - A;
  for I := A to C - B - 2 do
  begin
    FCells[I].X := FCells[I + B + 1].X;
    FCells[I].Y := FCells[I + B + 1].Y;
  end;
end;

{ 0x85BF50 }
function TXPath.Sub_0085BF50(var N: Integer): Boolean;
var
  I, K, J, M, T: Integer;
  P0, Q, Pt: TXPathCell;
  D1, D2: TPoint;
  DX, DY, QX, QY: Integer;
  Ok: Boolean;
begin
  Result := False;
  for I := 0 to N - 2 do
  begin
    P0 := FCells[I];
    Q := FCells[I + 1];
    D1.X := Q.X - P0.X;
    D1.Y := Q.Y - P0.Y;
    D2.X := 2;
    D2.Y := 2;
    if I > 0 then
    begin
      Q := FCells[I - 1];
      D2.X := P0.X - Q.X;
      D2.Y := P0.Y - Q.Y;
    end;
    if (D1.X = D2.X) and (D1.Y = D2.Y) then
      Continue;
    K := I;
    while (K <= N - 2) and (FCells[K + 1].X - FCells[K].X = D1.X) and (FCells[K + 1].Y - FCells[K].Y = D1.Y) do
      Inc(K);
    if K >= N - 2 then
      Exit;
    D2.X := FCells[K + 1].X - FCells[K].X;
    D2.Y := FCells[K + 1].Y - FCells[K].Y;
    J := K;
    while (J <= N - 2) and (FCells[J + 1].X - FCells[J].X = D2.X) and (FCells[J + 1].Y - FCells[J].Y = D2.Y) do
      Inc(J);
    if N - 2 <= J then
      Exit;
    DX := FCells[J + 1].X - FCells[J].X;
    DY := FCells[J + 1].Y - FCells[J].Y;
    Ok := False;
    if (DX = D1.X) and (DY = D1.Y) then
    begin
      M := J + 1;
      while (M <= N - 2) and (FCells[M + 1].X - FCells[M].X = D1.X) and (FCells[M + 1].Y - FCells[M].Y = D1.Y) do
        Inc(M);
      if M >= N - 2 then
        Exit;
      Ok := True;
      Pt := P0;
      for T := 1 to J - K do
      begin
        QX := T * D2.X + Pt.X;
        QY := T * D2.Y + Pt.Y;
        if (QX < 0) or (QY < 0) or not TXCollisionInterface(FCollision).Sub_0084A958(QX, QY) then
        begin
          Ok := False;
          Break;
        end;
      end;
      Pt.X := Pt.X + (J - K) * D2.X;
      Pt.Y := Pt.Y + (J - K) * D2.Y;
      for T := 1 to K - I do
      begin
        QX := T * D1.X + Pt.X;
        QY := T * D1.Y + Pt.Y;
        if (QX < 0) or (QY < 0) or not TXCollisionInterface(FCollision).Sub_0084A958(QX, QY) then
        begin
          Ok := False;
          Break;
        end;
      end;
    end;
    if Ok then
    begin
      Result := True;
      Pt := P0;
      for T := 1 to J - K do
      begin
        FCells[I + T].X := T * D2.X + Pt.X;
        FCells[I + T].Y := T * D2.Y + Pt.Y;
      end;
      Pt.X := Pt.X + (J - K) * D2.X;
      Pt.Y := Pt.Y + (J - K) * D2.Y;
      for T := 1 to K - I do
      begin
        FCells[J - K + I + T].X := T * D1.X + Pt.X;
        FCells[J - K + I + T].Y := T * D1.Y + Pt.Y;
      end;
    end;
  end;
end;

{ 0x85C398 }
function TXPath.Sub_0085C398(var N: Integer): Boolean;
var
  I, J, L, K, M, T, SX, SY, S: Integer;
  P0, Q, Pt: TXPathCell;
  D1, D2: TPoint;
  Ok: Boolean;
begin
  Result := False;
  SX := 0;
  SY := 0;
  for I := 0 to N - 2 do
  begin
    P0 := FCells[I];
    Q := FCells[I + 1];
    D1.X := Q.X - P0.X;
    D1.Y := Q.Y - P0.Y;
    D2.X := 2;
    D2.Y := 2;
    if I > 0 then
    begin
      Q := FCells[I - 1];
      D2.X := P0.X - Q.X;
      D2.Y := P0.Y - Q.Y;
    end;
    if (D1.X = D2.X) and (D1.Y = D2.Y) then
      Continue;
    J := I;
    while (J <= N - 2) and (FCells[J + 1].X - FCells[J].X = D1.X) and (FCells[J + 1].Y - FCells[J].Y = D1.Y) do
      Inc(J);
    if J >= N - 2 then
      Exit;
    D2.X := FCells[J + 1].X - FCells[J].X;
    D2.Y := FCells[J + 1].Y - FCells[J].Y;
    L := J;
    while (L <= N - 2) and (FCells[L + 1].X - FCells[L].X = D2.X) and (FCells[L + 1].Y - FCells[L].Y = D2.Y) do
      Inc(L);
    if L >= N - 2 then
      Exit;
    if Abs(D2.X - D1.X) + Abs(D2.Y - D1.Y) <> 2 then
      Continue;
    K := Sub_004A6D10(L - J, J - I);
    Ok := False;
    while not Ok and (K > 0) do
    begin
      Pt := FCells[J - K];
      S := D2.X + D1.X;
      SX := (Abs(S) + 1) div 2;
      SX := Sub_004A6AF8(S) * SX;
      S := D2.Y + D1.Y;
      SY := (Abs(S) + 1) div 2;
      SY := Sub_004A6AF8(S) * SY;
      Ok := True;
      M := Sub_004A6D18(Abs(Pt.X - FCells[K + J].X), Abs(Pt.Y - FCells[K + J].Y));
      for T := 0 to M do
        if (T * SX + Pt.X < 0) or (T * SY + Pt.Y < 0) or
          not TXCollisionInterface(FCollision).Sub_0084A958(T * SX + Pt.X, T * SY + Pt.Y) then
        begin
          Ok := False;
          Break;
        end;
      Dec(K);
    end;
    if Ok then
    begin
      Result := True;
      Inc(K);
      Pt := FCells[J - K];
      M := Sub_004A6D18(Abs(Pt.X - FCells[K + J].X), Abs(Pt.Y - FCells[K + J].Y));
      for T := 0 to M do
      begin
        FCells[J - K + T].X := T * SX + Pt.X;
        FCells[J - K + T].Y := T * SY + Pt.Y;
      end;
      if K * 2 > M then
      begin
        Sub_0085BF0C(J - K + M + 1, K + J, N);
        N := N - (K * 2 - M);
      end;
    end;
  end;
end;

{ 0x85C814 }
procedure TXPath.Sub_0085C814(var N: Integer);
begin
  while Sub_0085BF50(N) or Sub_0085C398(N) do ;
end;

{ 0x85C838 }
procedure TXPath.Sub_0085C838(X1, Y1, X2, Y2: Integer);
var
  G: PXAStarCellArray;
  X, Y: Integer;
begin
  G := TXWorld(FWorld).Sub_007D94A0;
  TXWorld(FWorld).Sub_007D95A0;
  TXWorld(FWorld).Sub_007D958C;
  for X := X1 to X2 do
    for Y := Y1 to Y2 do
      if not TXCollisionInterface(FCollision).Sub_0084A958(Y, X) then
        G^[X][Y].Cost := -2
      else
        G^[X][Y].Cost := $7FFF;
end;

{ 0x85C8D4 }
function TXPath.Sub_0085C8D4(A, B: TObject; GX, GY, N: Integer): Boolean;
var
  LC, L10, L18, L1C, L20, L24, L28, L2C, L30, L34: Single;
  I, K: Integer;
  Q, Q2: array[0..3] of TAffineVector;
  LA4, LB0, T: TAffineVector;
  Grp, It: TXGroup;
  Col: TXStretchGroupCollection;
begin
  Result := False;
  if not ((A is TXStretchGroupCollection) and (B is TXGroup)) then
    Exit;
  Col := TXStretchGroupCollection(A);
  Grp := TXGroup(B);
  Sub_004A2188(LA4, (GY - TXWorld(FWorld).FWidth div 2) * 0.5 + 0.25, 0,
    (GX - TXWorld(FWorld).FHeight div 2) * 0.5 + 0.25);
  L10 := Grp.FField0819 * Grp.MinX;
  LC := Grp.Sub_007B4F2C * Grp.MinY;
  Q[0] := Sub_004A2338(LA4, Sub_004A368C(Grp.FField0821, L10 * 0.5));
  Q[1] := Sub_004A2338(LA4, Sub_004A368C(Grp.FField0821, -L10 * 0.5));
  Grp.Sub_007B4F3C(T);
  Q[2] := Sub_004A2338(Q[1], Sub_004A368C(T, LC));
  Q[3] := Sub_004A2338(Q[2], Sub_004A368C(Grp.FField0821, L10));
  LA4 := Sub_004A27D0(Q[0], Q[2], 0.5, 0.5);
  for K := 0 to 3 do
    Q[K] := Sub_004A2338(LA4, Sub_004A368C(Sub_004A2504(Q[K], LA4), Grp.IntersectionKoef));
  for I := 0 to Col.Sub_0079AF6C - 1 do
  begin
    if not ((I < N) or (Col.Sub_0079AF38(I).TagFloat = 0.0)) then
      Continue;
    LA4 := Col.Sub_0079AF38(I).FField0822;
    It := Col.Sub_0079AF38(I);
    L10 := It.FField0819 * Col.Sub_0079AF38(I).MinX;
    It := Col.Sub_0079AF38(I);
    LC := KeepExt(It.Sub_007B4F2C) * Col.Sub_0079AF38(I).MinY;
    Q2[0] := Sub_004A2338(LA4, Sub_004A368C(Grp.FField0821, L10 / 2.0));
    Q2[1] := Sub_004A2338(LA4, Sub_004A368C(Grp.FField0821, -L10 / 2.0));
    Grp.Sub_007B4F3C(T);
    Q2[2] := Sub_004A2338(Q2[1], Sub_004A368C(T, LC));
    Q2[3] := Sub_004A2338(Q2[2], Sub_004A368C(Grp.FField0821, L10));
    LA4 := Sub_004A27D0(Q2[0], Q2[2], 0.5, 0.5);
    for K := 0 to 3 do
      Q2[K] := Sub_004A2338(LA4, Sub_004A368C(Sub_004A2504(Q2[K], LA4), Col.Sub_0079AF38(I).IntersectionKoef));
    LB0 := Sub_004A3308(Sub_004A2504(Q2[0], Q2[1]));
    Sub_004A2188(LA4, 0, 0, 0);
    Sub_0050E688(Q2[0], LA4, LB0, T);
    L18 := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q2[1], LA4, LB0, T);
    L1C := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q[0], LA4, LB0, T);
    L20 := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q[1], LA4, LB0, T);
    L24 := Sub_004A29D0(LB0, T);
    LB0 := Sub_004A3308(Sub_004A2504(Q2[1], Q2[2]));
    Sub_004A2188(LA4, 0, 0, 0);
    Sub_0050E688(Q2[1], LA4, LB0, T);
    L28 := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q2[2], LA4, LB0, T);
    L2C := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q[1], LA4, LB0, T);
    L30 := Sub_004A29D0(LB0, T);
    Sub_0050E688(Q[2], LA4, LB0, T);
    L34 := Sub_004A29D0(LB0, T);
    if ((L20 - L18) * (L20 - L1C) > 0.0) and ((L24 - L18) * (L24 - L1C) > 0.0) and
      ((L18 - L20) * (L18 - L24) > 0.0) and ((L1C - L20) * (L1C - L24) > 0.0) then
      Continue;
    if ((L30 - L28) * (L30 - L2C) > 0.0) and ((L34 - L28) * (L34 - L2C) > 0.0) and
      ((L28 - L30) * (L28 - L34) > 0.0) and ((L2C - L30) * (L2C - L34) > 0.0) then
      Continue;
    Result := True;
    Exit;
  end;
end;

{ 0x85D120 }
procedure TXPath.Sub_0085D120(X, Y: Integer; var MinX, MinY, MaxX, MaxY: Integer);
begin
  if X < MinX then
    MinX := X;
  if X > MaxX then
    MaxX := X;
  if Y < MinY then
    MinY := Y;
  if Y > MaxY then
    MaxY := Y;
end;

{ 0x85D154 }
procedure TXPath.Sub_0085D154(X, Y, D: Integer; var OX, OY: Integer);
var
  W: TXWorld;
  G: PXAStarCellArray;
  H, Wd, H1, W1, K, I, J, MinX, MinY, MaxX, MaxY: Integer;
begin
  W := TXWorld(FWorld);
  if W.FPathGridDirty then
  begin
    Sub_0085C838(0, 0, W.FHeight, W.FWidth);
    W.FPathGridDirty := False;
  end;
  OX := -1;
  OY := -1;
  MinX := $7FFFFFFF;
  MinY := $7FFFFFFF;
  MaxX := -$7FFFFFFF;
  MaxY := -$7FFFFFFF;
  G := W.Sub_007D94A0;
  H := W.Sub_007D95A0;
  Wd := W.Sub_007D958C;
  H1 := H - 1;
  W1 := Wd - 1;
  X := Sub_004A6E54(X, 0, H);
  Y := Sub_004A6E54(Y, 0, Wd);
  if G^[X][Y].Cost = $7FFF then
  begin
    OX := X;
    OY := Y;
    Exit;
  end;
  G^[X][Y].Cost := 1;
  Sub_0085D120(X, Y, MinX, MinY, MaxX, MaxY);
  K := 1;
  while K < D do
  begin
    for I := X - D to X + D do
      for J := Y - D to Y + D do
        if Sub_0050FBA0(I, 0, H) and Sub_0050FBA0(J, 0, Wd) and (G^[I][J].Cost = K) then
        begin
          if Sub_0050FBA0(I + 1, 0, H1) and Sub_0050FBA0(J, 0, W1) then
          begin
            if G^[I + 1][J].Cost = $7FFF then
            begin
              OX := I + 1;
              OY := J;
              Sub_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if G^[I + 1][J].Cost = -2 then
            begin
              G^[I + 1][J].Cost := K + 1;
              Sub_0085D120(I + 1, J, MinX, MinY, MaxX, MaxY);
            end;
          end;
          if Sub_0050FBA0(I - 1, 0, H1) and Sub_0050FBA0(J, 0, W1) then
          begin
            if G^[I - 1][J].Cost = $7FFF then
            begin
              OX := I - 1;
              OY := J;
              Sub_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if G^[I - 1][J].Cost = -2 then
            begin
              G^[I - 1][J].Cost := K + 1;
              Sub_0085D120(I - 1, J, MinX, MinY, MaxX, MaxY);
            end;
          end;
          if Sub_0050FBA0(I, 0, H1) and Sub_0050FBA0(J - 1, 0, W1) then
          begin
            if G^[I][J - 1].Cost = $7FFF then
            begin
              OX := I;
              OY := J - 1;
              Sub_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if G^[I][J - 1].Cost = -2 then
            begin
              G^[I][J - 1].Cost := K + 1;
              Sub_0085D120(I, J - 1, MinX, MinY, MaxX, MaxY);
            end;
          end;
          if Sub_0050FBA0(I, 0, H1) and Sub_0050FBA0(J + 1, 0, W1) then
          begin
            if G^[I][J + 1].Cost = $7FFF then
            begin
              OX := I;
              OY := J + 1;
              Sub_0085C838(MinX, MinY, MaxX, MaxY);
              Exit;
            end
            else if G^[I][J + 1].Cost = -2 then
            begin
              G^[I][J + 1].Cost := K + 1;
              Sub_0085D120(I, J + 1, MinX, MinY, MaxX, MaxY);
            end;
          end;
        end;
    Inc(K);
  end;
  Sub_0085C838(MinX, MinY, MaxX, MaxY);
end;

{ 0x85D598 }
procedure TXPath.Sub_0085D598(P1, P2: Integer; var Dist: Integer; MaxDist, IdleLimit: Integer; var RX, RY: Integer;
  A, B: TObject; N: Integer; var MinX, MinY, MaxX, MaxY: Integer);
var
  W: TXWorld;
  M: PXAStarCellArray;
  CI: TXCollisionInterface;
  H, Wd, Idle, C, X, Y: Integer;
  Grown, Found: Boolean;
  CS: Word;

  { one neighbour (NX, NY) of a cell of the current ring; the mask is tested at (TX, TY) }
  procedure Visit(NX, NY, TX, TY: Integer);
  begin
    C := M^[NX][NY].Cost;
    if (C = 32767) or (C = -1) then
    begin
      if C <> -2 then
      begin
        M^[NX][NY].Cost := Dist + 1;
        Sub_0085D120(NX, NY, MinX, MinY, MaxX, MaxY);
      end;
      Grown := True;
      if not Found and (C = 32767) then
        if CI.Sub_0084A958(TX, TY) then
          if not Sub_0085C8D4(A, B, NX, NY, N) then
          begin
            RX := NX;
            RY := NY;
            Found := True;
          end;
    end;
  end;

begin
  W := TXWorld(FWorld);
  CI := TXCollisionInterface(FCollision);
  if W.FPathGridDirty then
  begin
    Sub_0085C838(0, 0, W.FHeight, W.FWidth);
    W.FPathGridDirty := False;
  end;
  CS := W.FCellSize;
  M := W.Sub_007D94A0;
  H := W.Sub_007D95A0;
  Wd := W.Sub_007D958C;
  M^[P1][P2].Cost := 1;
  Sub_0085D120(P1, P2, MinX, MinY, MaxX, MaxY);
  RX := -1;
  RY := -1;
  Idle := 0;
  while (Idle < IdleLimit) and (Dist < MaxDist) do
  begin
    Grown := False;
    Found := False;
    for X := P1 - Dist - 1 to Dist + P1 + 1 do
      for Y := P2 - Dist - 1 to Dist + P2 + 1 do
        if Sub_004A6B30(X, 0, H) and Sub_0050FBA0(Y, 0, Wd) and (M^[X][Y].Cost = Dist) then
        begin
          if Sub_004A6B30(X, 0, H) and Sub_0050FBA0(Y - 1, 0, Wd) then
            Visit(X, Y - 1, Y - 1, X);
          if Sub_004A6B30(X, 0, H) and Sub_0050FBA0(Y + 1, 0, Wd) then
            Visit(X, Y + 1, Y + 1, X);
          if Sub_004A6B30(X - 1, 0, H) and Sub_0050FBA0(Y, 0, Wd) then
            Visit(X - 1, Y, Y, X - 1);
          if Sub_004A6B30(X + 1, 0, H) and Sub_0050FBA0(Y, 0, Wd) then
            Visit(X + 1, Y, Y, X + 1);
        end;
    if not Grown then
      Inc(Idle)
    else
      Idle := 0;
    if Found then
      Break;
    Inc(Dist);
  end;
end;

{ 0x85DB28 }
procedure TXPath.Sub_0085DB28(const Q: array of TAffineVector; var MinX, MinY, MaxX, MaxY: Integer);
var
  W: TXWorld;
  G: PXAStarCellArray;
  H, Wd, QMinX, QMaxX, QMinZ, QMaxZ, K, I, J: Integer;
begin
  W := TXWorld(FWorld);
  G := W.Sub_007D94A0;
  H := W.Sub_007D95A0;
  Wd := W.Sub_007D958C;
  QMinX := $7FFFFFFF;
  QMinZ := $7FFFFFFF;
  QMaxX := -$7FFFFFFF;
  QMaxZ := -$7FFFFFFF;
  for K := 0 to 3 do
  begin
    if QMinX > Q[K][0] then
      QMinX := Sub_004A6A5C(Q[K][0]);
    if QMaxX < Q[K][0] then
      QMaxX := Sub_004A6A5C(Q[K][0]);
    if QMinZ > Q[K][2] then
      QMinZ := Sub_004A6A5C(Q[K][2]);
    if QMaxZ < Q[K][2] then
      QMaxZ := Sub_004A6A5C(Q[K][2]);
  end;
  for I := QMinZ * 2 - 1 to QMaxZ * 2 + 1 do
    for J := QMinX * 2 - 1 to QMaxX * 2 + 1 do
      if Sub_0050FBA0(I, (-H) div 2, H div 2 - 1) and Sub_0050FBA0(J, (-Wd) div 2, Wd div 2 - 1) then
        if (Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], J / 2, I / 2) = 1) or
          (Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], J / 2, (I + 1) / 2) = 1) or
          (Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], (J + 1) / 2, I / 2) = 1) or
          (Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], (J + 1) / 2, (I + 1) / 2) = 1) then
          if G^[H div 2 + I][Wd div 2 + J].Cost = $7FFF then
          begin
            G^[H div 2 + I][Wd div 2 + J].Cost := -1;
            Sub_0085D120(H div 2 + I, Wd div 2 + J, MinX, MinY, MaxX, MaxY);
          end;
end;

{ 0x85DDF0 }
function TXPath.Sub_0085DDF0: Boolean;
var
  W: TXWorld;
  CI: TXCollisionInterface;
  G: PXAStarCellArray;
  V: PXPathCellChangedArray;
  CS, L56, L58, L5A, L5C, L5E, L60, L62: Word;
  L2C, X0, Y0, L8, LC, Dir, Y, X, YP, XP, YM, XM, K, PX, L10, R, C: Integer;
  TX, TY, Cnt: array[1..2] of Integer;
  Lists: array[1..2] of TXAStarList;
  Cur: TXAStarCell;
  Cell: PXAStarCell;

  { one neighbour (NY, NX) of the current cell; D = direction stored when the cost is lowered }
  procedure Visit(NY, NX: Integer; D: Byte; LowerOnly: Boolean);
  begin
    Cell := @G^[NY][NX];
    case Dir of
      1:
        if Cell^.Cost > G^[Y][X].Cost then
        begin
          L56 := Word(Cnt[Dir] + 1);
          if not LowerOnly or (L56 < Cell^.Cost) then
          begin
            Cell^.Cost := L56;
            if W.PortBlockExists(NY div L2C, NX div L2C) then  { PORT: past the end, see below }
              V^[NY div L2C][NX div L2C].Changed := True;
            Cell^.Direction := D;
          end;
          if (PByte(@Cell^.Closed)^ mod 2 = 0) and (Lists[Dir].Sub_0089DF38(TObject(Cell)) = -1) then
            Lists[Dir].Sub_0085BD04(Cell, TX[Dir], TY[Dir]);
        end;
      2:
        if (PByte(@Cell^.Closed)^ div 2 = 0) and (Lists[Dir].Sub_0089DF38(TObject(Cell)) = -1) then
          Lists[Dir].Sub_0089DD90(TObject(Cell));
    end;
  end;

  function Free(MX, MY: Integer): Boolean;
  begin
    Result := CI.Sub_0084A958(CS * MX + L58, CS * MY + L5A);
  end;

begin
  W := TXWorld(FWorld);
  CI := TXCollisionInterface(FCollision);
  if W.FPathGridDirty then
  begin
    Sub_0085C838(0, 0, W.FHeight, W.FWidth);
    W.FPathGridDirty := False;
  end;
  CS := W.FCellSize;
  G := W.Sub_007D94A0;
  V := W.Sub_007D94A4;
  L5C := Word(W.Sub_007D95A0 + 1);
  L5E := Word(W.Sub_007D958C + 1);
  L60 := Word(L5C - 1);
  L62 := Word(L5E - 1);
  L2C := W.FBlockSize;
  Lists[1] := FOpen;
  Lists[2] := FClosed;
  FOpen.Clear;
  FClosed.Clear;
  Y0 := FStart.Y div CS;
  X0 := FStart.X div CS;
  L8 := FGoal.Y div CS;
  LC := FGoal.X div CS;
  if (Y0 < 0) or (Y0 >= L5C) or (X0 < 0) or (X0 >= L5E) then
  begin
    Result := False;
    Exit;
  end;
  if (Y0 = L8) and (X0 = LC) then
  begin
    Result := False;
    Exit;
  end;
  if (FWorld = nil) or (FCollision = nil) then
  begin
    Result := False;
    Exit;
  end;
  if not CI.Sub_0084A958(FGoal.X, FGoal.Y) then
  begin
    Result := False;
    Exit;
  end;
  FCount := 0;
  L58 := Word(FStart.X mod CS);
  L5A := Word(FStart.Y mod CS);
  Cnt[1] := 0;
  Cnt[2] := 0;
  TX[1] := L8;
  TY[1] := LC;
  TX[2] := Y0;
  TY[2] := X0;
  G^[Y0][X0].Cost := 0;
  { PORT: the path cells (Sub_007D94A0) have one row and one column more than the world and the blocks of 16x16
    cells (Sub_007D94A4) cover only whole blocks: a cell of the last row or column, or of the last partial block, has
    no block. The original (0x85DDF0) marks its block "changed" anyway, past the end of the arrays of blocks; that went
    unnoticed in the original's heap, in the port it overwrote other memory. The port marks only blocks that exist
    (see TXWorld.PortBlockExists); the other cells are reset by nobody, as in the original. }
  if W.PortBlockExists(Y0 div L2C, X0 div L2C) then
    V^[Y0 div L2C][X0 div L2C].Changed := True;
  FOpen.Sub_0089DD90(TObject(@G^[Y0][X0]));
  FClosed.Sub_0089DD90(TObject(@G^[L8][LC]));
  Dir := 1;
  repeat
    Cur := PXAStarCell(Lists[Dir].Sub_0089DED4)^;
    Y := Cur.Y;
    X := Cur.X;
    YP := Y + 1;
    XP := X + 1;
    YM := Y - 1;
    XM := X - 1;
    Cnt[Dir] := Cur.Cost;
    if (L60 >= YP) and (L62 >= XP) and Free(XP, YP) then
      Visit(YP, XP, 5, True);
    if (YM >= 0) and (L62 >= XP) and Free(XP, YM) then
      Visit(YM, XP, 4, True);
    if (L60 >= YP) and (XM >= 0) and Free(XM, YP) then
      Visit(YP, XM, 6, True);
    if (YM >= 0) and (XM >= 0) and Free(XM, YM) then
      Visit(YM, XM, 7, True);
    if (L60 >= YP) and Free(X, YP) then
      Visit(YP, X, 2, True);
    if (YM >= 0) and Free(X, YM) then
      Visit(YM, X, 0, False);
    if (L62 >= XP) and Free(XP, Y) then
      Visit(Y, XP, 1, False);
    if (XM >= 0) and Free(XM, Y) then
      Visit(Y, XM, 3, False);
    Inc(PByte(@G^[Y][X].Closed)^, Dir);
    if W.PortBlockExists(Y div L2C, X div L2C) then  { PORT: see above }
      V^[Y div L2C][X div L2C].Changed := True;
    Lists[Dir].Sub_0089DE54(Lists[Dir].Sub_0089DF38(TObject(@G^[Y][X])));
    Inc(Cnt[Dir]);
    Dir := 3 - Dir;
  until (G^[TX[1]][TY[1]].Cost = Cnt[1]) or (Cnt[Dir] > W.FMaxPathCost) or (Lists[Dir].Count = 0);
  if G^[FGoal.Y div CS][FGoal.X div CS].Cost <> Cnt[1] then
  begin
    W.Sub_007D94A8;
    Result := False;
    Exit;
  end;
  Inc(Cnt[1]);
  SetLength(FPath, Cnt[1] + 3);
  SetLength(FCells, Cnt[1] + 3);
  FCells[Cnt[1] - 1].X := FGoal.X div CS;
  FCells[Cnt[1] - 1].Y := FGoal.Y div CS;
  K := Cnt[1] - 1;
  PX := Cnt[1] - 1;
  while K > 0 do
  begin
    R := FCells[PX].Y;
    C := FCells[PX].X;
    if (C - 1 >= 0) and (K > G^[R][C - 1].Cost) and (G^[R][C - 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y][FCells[PX].X - 1].Cost;
      FCells[PX - 1].X := FCells[PX].X - 1;
      FCells[PX - 1].Y := FCells[PX].Y;
    end;
    if (FCells[PX].X + 1 < L5E) and (K > G^[FCells[PX].Y][FCells[PX].X + 1].Cost) and
      (G^[FCells[PX].Y][FCells[PX].X + 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y][FCells[PX].X + 1].Cost;
      FCells[PX - 1].X := FCells[PX].X + 1;
      FCells[PX - 1].Y := FCells[PX].Y;
    end;
    if (FCells[PX].Y - 1 >= 0) and (K > G^[FCells[PX].Y - 1][FCells[PX].X].Cost) and
      (G^[FCells[PX].Y - 1][FCells[PX].X].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y - 1][FCells[PX].X].Cost;
      FCells[PX - 1].X := FCells[PX].X;
      FCells[PX - 1].Y := FCells[PX].Y - 1;
    end;
    if (FCells[PX].Y + 1 < L5C) and (K > G^[FCells[PX].Y + 1][FCells[PX].X].Cost) and
      (G^[FCells[PX].Y + 1][FCells[PX].X].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y + 1][FCells[PX].X].Cost;
      FCells[PX - 1].X := FCells[PX].X;
      FCells[PX - 1].Y := FCells[PX].Y + 1;
    end;
    if (FCells[PX].X - 1 >= 0) and (FCells[PX].Y - 1 >= 0) and
      (K > G^[FCells[PX].Y - 1][FCells[PX].X - 1].Cost) and (G^[FCells[PX].Y - 1][FCells[PX].X - 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y - 1][FCells[PX].X - 1].Cost;
      FCells[PX - 1].X := FCells[PX].X - 1;
      FCells[PX - 1].Y := FCells[PX].Y - 1;
    end;
    { the original tests the X of FPath here, not of FCells }
    if (FPath[PX].X + 1 < L5E) and (FCells[PX].Y - 1 >= 0) and
      (K > G^[FCells[PX].Y - 1][FCells[PX].X + 1].Cost) and (G^[FCells[PX].Y - 1][FCells[PX].X + 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y - 1][FCells[PX].X + 1].Cost;
      FCells[PX - 1].X := FCells[PX].X + 1;
      FCells[PX - 1].Y := FCells[PX].Y - 1;
    end;
    if (FCells[PX].X - 1 >= 0) and (FCells[PX].Y + 1 < L5C) and
      (K > G^[FCells[PX].Y + 1][FCells[PX].X - 1].Cost) and (G^[FCells[PX].Y + 1][FCells[PX].X - 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y + 1][FCells[PX].X - 1].Cost;
      FCells[PX - 1].X := FCells[PX].X - 1;
      FCells[PX - 1].Y := FCells[PX].Y + 1;
    end;
    if (FCells[PX].X + 1 < L5E) and (FCells[PX].Y + 1 < L5C) and
      (K > G^[FCells[PX].Y + 1][FCells[PX].X + 1].Cost) and (G^[FCells[PX].Y + 1][FCells[PX].X + 1].Cost >= 0) then
    begin
      K := G^[FCells[PX].Y + 1][FCells[PX].X + 1].Cost;
      FCells[PX - 1].X := FCells[PX].X + 1;
      FCells[PX - 1].Y := FCells[PX].Y + 1;
    end;
    Dec(PX);
  end;
  L10 := PX;
  for K := 0 to Cnt[1] - L10 do
    FCells[K] := FCells[L10 + K];
  Cnt[1] := Cnt[1] - L10;
  Sub_0085C814(Cnt[1]);
  for PX := Cnt[1] - 1 downto 0 do
  begin
    FPath[PX].X := FCells[PX].X * CS + L58;
    FPath[PX].Y := FCells[PX].Y * CS + L5A;
  end;
  FCount := Cnt[1];
  W.Sub_007D94A8;
  Result := True;
end;

{ 0x85F558 / 0x85F740: direction code 0..8 from cell A to cell B (8 = not adjacent) }
function StepOfCell(const A, B: TXPathCell): Byte;
begin
  if (B.X = A.X) and (B.Y = A.Y - 1) then
    Result := 0
  else if (B.X = A.X + 1) and (B.Y = A.Y - 1) then
    Result := 1
  else if (B.X = A.X + 1) and (B.Y = A.Y) then
    Result := 2
  else if (B.X = A.X + 1) and (B.Y = A.Y + 1) then
    Result := 3
  else if (B.X = A.X) and (B.Y = A.Y + 1) then
    Result := 4
  else if (B.X = A.X - 1) and (B.Y = A.Y + 1) then
    Result := 5
  else if (B.X = A.X - 1) and (B.Y = A.Y) then
    Result := 6
  else if (B.X = A.X - 1) and (B.Y = A.Y - 1) then
    Result := 7
  else
    Result := 8;
end;

{ 0x85F618 }
procedure TXPath.Sub_0085F618;
var
  B: TXTrackPoint;
  P, Hit: TAffineVector;
  Prev, Cur: Byte;
  I, K: Integer;
begin
  B := TXTrackPoint(TXGameObject(TXCollisionInterface(FCollision).FGameObject).FField0495);
  P := TXWorld(FWorld).Sub_007D9440(TPoint(FStart));
  B.Sub_007D5A40(P);
  if FCount > 2 then
  begin
    Prev := StepOfCell(FCells[0], FCells[1]);
    for I := 2 to FCount - 1 do
    begin
      Cur := StepOfCell(FCells[I - 1], FCells[I]);
      if Cur <> Prev then
      begin
        P := TXWorld(FWorld).Sub_007D9440(TPoint(FCells[I - 1]));
        B.Sub_007D5A40(P);
        Prev := Cur;
      end;
    end;
  end;
  P := TXWorld(FWorld).Sub_007D9440(TPoint(FGoal));
  B.Sub_007D5A40(P);
  I := 0;
  while I < B.Sub_007D1E20 - 1 do
  begin
    K := I + 2;
    while K < B.Sub_007D1E20 do
    begin
      if TXCollisionInterface(FCollision).Sub_0084BC8C(B.Sub_007D5A2C(I).FPosition, B.Sub_007D5A2C(K).FPosition,
        Hit) <> 0 then
        Break;
      B.Sub_007D5A8C(K - 1);
    end;
    Inc(I);
  end;
end;

{ 0x85F800 }
procedure TXPath.Sub_0085F800(P: TAffineVectorList);
var
  C, K: Byte;
  I: Integer;
  A: TAffineVector;
begin
  if (P = nil) or (FCollision = nil) then
    Exit;
  P.Sub_004A96C4;
  A := TXWorld(FWorld).Sub_007D9440(TPoint(FStart));
  P.Sub_004A9C10(A);
  if FCount > 2 then
  begin
    C := StepOfCell(FPath[0], FPath[1]);
    for I := 1 to FCount - 2 do
    begin
      K := StepOfCell(FPath[I], FPath[I + 1]);
      if K <> C then
      begin
        A := TXWorld(FWorld).Sub_007D9440(TPoint(FPath[I]));
        P.Sub_004A9C10(A);
        C := K;
      end;
    end;
  end;
  A := TXWorld(FWorld).Sub_007D9440(TPoint(FGoal));
  P.Sub_004A9C10(A);
end;

end.
