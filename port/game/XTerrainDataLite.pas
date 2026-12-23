unit XTerrainDataLite;
{$I oc3.inc}

{ Native unit XTerrainDataLite: a lightweight terrain grid (tile cells and corner heights) used by the terrain
  border grids. Layout from port/decl/XTerrainDataLite.pas; every routine written from the disassembly of
  decomp/game-g/cossacks.exe (several bundle carriers belonged to other routines). Cell bytes 0..3 are the 2x2
  sub-tile indices ([X and 1]*2 + [Y and 1]), byte 4 the random tile variant, V (+8) the cell colour. }

interface

uses
  Classes, OSWVectorTypes;

type
  TXTerrainDataLiteVector = record
    X, Y, Z, W: Single;
  end;

  TXTerrainDataLiteCell = record
    A, B: Integer;
    V: TXTerrainDataLiteVector;
  end;
  PXTerrainDataLiteCell = ^TXTerrainDataLiteCell;

  { (Sender, X, Y, tile or height) notification of the setters (Sub_0059CA20) }
  TXTerrainDataLiteChangeEvent = procedure(Sender: TObject; X, Y: Integer; TileChanged: Boolean) of object;

  { the record TXTerrainBorders hands to Sub_0059C900 (only the members the routine reads are named) }
  TXTerrainDataLitePaint = packed record
    X: Integer;                                  { 00 }
    Y: Integer;                                  { 04 }
    Radius: Byte;                                { 08 }
    Round: Byte;                                 { 09 }
    Unused: array[0..13] of Byte;                { 0A }
    Disabled: Byte;                              { 18 }
    Pad19: Byte;                                 { 19 }
    Index: SmallInt;                             { 1A }
  end;

  TXTerrainDataLite = class(TObject)
  public
    FWidth: Integer;                                     { 04 }
    FHeight: Integer;                                    { 08 }
    FTag: Integer;                                       { 0C layout-only }
    FTiles: array of array of TXTerrainDataLiteCell;     { 10 }
    FHeights: array of array of Single;                  { 14 }
    FOnReset: TNotifyEvent;                              { 18 }
    FOnChange: TXTerrainDataLiteChangeEvent;             { 20 }
    constructor Create;                                                                  { 0x59B6E8 }
    destructor Destroy; override;                                                        { 0x59B724 }
    function Sub_0059B780(X, Y: Integer): Boolean;                                       { centred height index in range }
    function Sub_0059B7CC(X, Y: Integer): Boolean;                                       { half-cell index in range }
    function Sub_0059B808(X, Y: Integer): TXTerrainDataLiteVector;                       { cell colour }
    function Sub_0059B854(X, Y: Integer): TXTerrainDataLiteCell;                         { cell }
    procedure Sub_0059B8A4(X, Y: Integer; Cell: TXTerrainDataLiteCell);                  { set cell }
    function Sub_0059B8FC(X, Y: Integer): Single;                                        { height }
    procedure Sub_0059B934(X, Y: Integer; Value: Single);                                { set height }
    procedure Sub_0059B96C(Tile: Byte);                                                  { fill tiles }
    procedure Sub_0059BA08(Value: Single);                                               { fill heights }
    procedure Sub_0059BA44(AWidth, AHeight: Integer);                                    { resize }
    procedure Sub_0059BAB0(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); { raise }
    procedure Sub_0059BAD0(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); { lower }
    procedure Sub_0059BAF8(X, Y: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); { sample / level }
    function Sub_0059BC80(X, Y: Integer): Single;
    procedure Sub_0059BD88(X, Y: Integer; Round: Boolean; Radius: Byte);                 { smooth }
    procedure Sub_0059BE50(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); { cone raise }
    procedure Sub_0059C000(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);  { noise }
    procedure Sub_0059C17C(Stream: TStream; Legacy: Boolean);                            { load }
    procedure Sub_0059C32C(Stream: TStream);                                             { save }
    procedure Sub_0059C704(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte;
      const Color: TXTerrainDataLiteVector; Blend: Boolean; Exponent: Single);           { paint colour }
    procedure Sub_0059C900(const Info: TXTerrainDataLitePaint; var Res: Byte);           { paint tile }
    procedure Sub_0059CA0C;                                                              { OnReset }
    procedure Sub_0059CA20(X, Y: Integer; TileChanged: Boolean);                         { OnChange }
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property OnReset: TNotifyEvent read FOnReset write FOnReset;
    property OnChange: TXTerrainDataLiteChangeEvent read FOnChange write FOnChange;
  end;

const
  { the default cell the game reads through the pointer cell 0x8FC33C (data 0x8F6164; the owning unit is not
    established by .local/port/data_owners.md, kept here) }
  XTerrainDataLiteDefaultCell: TXTerrainDataLiteCell = (A: 0; B: 0; V: (X: 1; Y: 1; Z: 1; W: 1));

var
  G008F617C: Single = 0;   { 0x8F617C (slot 0x8FCCD0): vertex height scratch shared with XTerrainData; owner unclear }
  { the sampled height the game keeps through the pointer cell 0x8FCCD0 (data 0x8F617C, initially 0; owning unit
    not established, kept here) }
  XTerrainDataLiteSampleHeight: Single = 0;

implementation

uses
  D7Math, D7Compare, OC3Random, XMath, OSWGeometry, XTerrainData;

{ the colour vectors are OSWGeometry.XYZWHmgVector (0x8F4AF4, slot 0x8FC6C8) and OSWGeometry.NullHmgVector
  (0x8F4B04, slot 0x8FBD00) }

const
  { 0x59BC74 / 0x59BE44 / 0x59BFF4 / 0x59C16C (Extended) }
  cRadiusEps: Extended = 0.001;

{ Sqr(Radius) of a Byte radius, as the game converts it (16-bit store and fild word, i.e. signed). }
function RadiusSqr(Radius: Byte): Extended;
begin
  Result := SmallInt(Word(Radius * Radius));
end;

{ 0x59B6E8 }
constructor TXTerrainDataLite.Create;
begin
  inherited Create;
  FWidth := 0;
  FHeight := 0;
  FOnReset := nil;
  FOnChange := nil;
end;

{ 0x59B724 }
destructor TXTerrainDataLite.Destroy;
begin
  Sub_0059CA0C;
  SetLength(FTiles, 0);
  SetLength(FHeights, 0);
  inherited Destroy;
end;

{ 0x59B780 }
function TXTerrainDataLite.Sub_0059B780(X, Y: Integer): Boolean;
var
  HW, HH: Integer;
begin
  HW := FWidth div 2;
  HH := FHeight div 2;
  Result := XMath.Sub_0050FBA0(X, -HW, HW) and XMath.Sub_0050FBA0(Y, -HH, HH);
end;

{ 0x59B7CC }
function TXTerrainDataLite.Sub_0059B7CC(X, Y: Integer): Boolean;
begin
  Result := XMath.Sub_0050FBA0(X, 0, FWidth * 2 - 1) and XMath.Sub_0050FBA0(Y, 0, FHeight * 2 - 1);
end;

{ 0x59B808 }
function TXTerrainDataLite.Sub_0059B808(X, Y: Integer): TXTerrainDataLiteVector;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FTiles[X][Y].V
  else
    Result := XTerrainDataLiteDefaultCell.V;
end;

{ 0x59B854 }
function TXTerrainDataLite.Sub_0059B854(X, Y: Integer): TXTerrainDataLiteCell;
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
    Result := FTiles[X][Y]
  else
    Result := XTerrainDataLiteDefaultCell;
end;

{ 0x59B8A4 }
procedure TXTerrainDataLite.Sub_0059B8A4(X, Y: Integer; Cell: TXTerrainDataLiteCell);
begin
  if (X > -1) and (X < FWidth) and (Y > -1) and (Y < FHeight) then
  begin
    FTiles[X][Y] := Cell;
    Sub_0059CA20(X, Y, True);
  end;
end;

{ 0x59B8FC }
function TXTerrainDataLite.Sub_0059B8FC(X, Y: Integer): Single;
begin
  if (X > -1) and (X < FWidth + 1) and (Y > -1) and (Y < FHeight + 1) then
    Result := FHeights[X][Y]
  else
    Result := 0;
end;

{ 0x59B934 }
procedure TXTerrainDataLite.Sub_0059B934(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < FWidth + 1) and (Y > -1) and (Y < FHeight + 1) then
  begin
    FHeights[X][Y] := Value;
    Sub_0059CA20(X, Y, False);
  end;
end;

{ 0x59B96C }
procedure TXTerrainDataLite.Sub_0059B96C(Tile: Byte);
var
  I, J: Integer;
  P: PByte;
begin
  Randomize;
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      P := PByte(@FTiles[I][J]);
      P[0] := Tile;
      P[2] := Tile;
      P[1] := Tile;
      P[3] := Tile;
      P[4] := Byte(Random(256));
      PXTerrainDataLiteCell(P)^.V := XTerrainDataLiteDefaultCell.V;
      Sub_0059CA20(I, J, True);
    end;
end;

{ 0x59BA08 }
procedure TXTerrainDataLite.Sub_0059BA08(Value: Single);
var
  I, J: Integer;
begin
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      FHeights[I][J] := Value;
end;

{ 0x59BA44 }
procedure TXTerrainDataLite.Sub_0059BA44(AWidth, AHeight: Integer);
begin
  Sub_0059CA0C;
  FWidth := AWidth;
  FHeight := AHeight;
  SetLength(FTiles, FWidth, AHeight);
  SetLength(FHeights, FWidth + 1, FHeight + 1);
  Sub_0059B96C(0);
  Sub_0059BA08(0);
end;

{ 0x59BAB0 }
procedure TXTerrainDataLite.Sub_0059BAB0(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  Sub_0059BE50(X, Y, Square, Radius, Delta);
end;

{ 0x59BAD0 }
procedure TXTerrainDataLite.Sub_0059BAD0(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  Sub_0059BE50(X, Y, Square, Radius, -Delta);
end;

{ 0x59BAF8: without Apply the height at the centre is sampled into XTerrainDataLiteSampleHeight; with Apply the
  sampled height is written over the (round) brush area. }
procedure TXTerrainDataLite.Sub_0059BAF8(X, Y: Integer; Round: Boolean; Radius: Byte; Apply: Boolean);
var
  I, J, A, B: Integer;
begin
  if not Apply then
  begin
    if (FWidth div 2 + X > -1) and (FWidth div 2 + X < FWidth + 1) and
       (FHeight div 2 + Y + 1 > 0) and (FHeight div 2 + Y < FHeight + 1) then
      XTerrainDataLiteSampleHeight := Sub_0059B8FC(FWidth div 2 + X, FHeight div 2 + Y);
  end
  else
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if Sub_0059B780(I, J) then
        begin
          A := FWidth div 2 + I;
          B := FHeight div 2 + J;
          if not Round then
            Sub_0059B934(A, B, XTerrainDataLiteSampleHeight)
          else if NotTrue(Sqr(X - I) + Sqr(Y - J) > RadiusSqr(Radius) + cRadiusEps) then
            Sub_0059B934(A, B, XTerrainDataLiteSampleHeight);
        end;
end;

{ 0x59BC80 }
function TXTerrainDataLite.Sub_0059BC80(X, Y: Integer): Single;
begin
  Result := Sub_0059B8FC(X, Y);
end;

{ 0x59BD88 (with the nested 0x59BC90: one relaxation step toward the four-neighbour average) }
procedure TXTerrainDataLite.Sub_0059BD88(X, Y: Integer; Round: Boolean; Radius: Byte);

  procedure Smooth(I, J: Integer);
  var
    A, B: Integer;
    HL, HR, HD, HU, HC, M1, M2: Single;
  begin
    A := FWidth div 2 + I;
    B := FHeight div 2 + J;
    HL := Sub_0059BC80(A - 1, B);
    HR := Sub_0059BC80(A + 1, B);
    HD := Sub_0059BC80(A, B - 1);
    HU := Sub_0059BC80(A, B + 1);
    HC := Sub_0059BC80(A, B);
    M1 := (HL + HR) / 2;
    M2 := (HD + HU) / 2;
    Sub_0059B934(A, B, Sub_0059B8FC(A, B) + ((M1 + M2) / 2 - HC) / 2);
  end;

var
  I, J: Integer;
begin
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if Sub_0059B780(I, J) then
        if not Round then
          Smooth(I, J)
        else if NotTrue(Sqr(X - I) + Sqr(Y - J) > RadiusSqr(Radius) + cRadiusEps) then
          Smooth(I, J);
end;

{ 0x59BE50 }
procedure TXTerrainDataLite.Sub_0059BE50(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var
  S1, S2, K, D, V: Single;
  I, J, A, B: Integer;
begin
  if Radius = 0 then
  begin
    V := Sub_0059B8FC(FWidth div 2 + X, FHeight div 2 + Y) + Delta;
    Sub_0059B934(FWidth div 2 + X, FHeight div 2 + Y, V);
  end
  else
  begin
    S1 := OSWGeometry.Sub_004A6914(OSWGeometry.Sub_004A64B8(25));
    S2 := S1;
    K := Delta / XMath.Sub_0050FBE4(Radius, Radius, S1, S2);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if Sub_0059B780(I, J) then
        begin
          A := FWidth div 2 + I;
          B := FHeight div 2 + J;
          D := XMath.Sub_0050FBE4(I - X, J - Y, S1, S2) * K;
          V := Sub_0059B8FC(A, B) + Delta - D;
          if Square or NotTrue(Sqr(X - I) + Sqr(Y - J) > RadiusSqr(Radius) + cRadiusEps) then
            Sub_0059B934(A, B, V);
        end;
  end;
end;

{ 0x59C000 }
procedure TXTerrainDataLite.Sub_0059C000(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);
var
  I, J, A, B, K, N: Integer;
begin
  Randomize;
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if Sub_0059B780(I, J) then
      begin
        A := FWidth div 2 + I;
        B := FHeight div 2 + J;
        if not Round then
          Sub_0059B934(A, B, (Random - 0.5) * Delta)
        else if NotTrue(Sqr(X - I) + Sqr(Y - J) > RadiusSqr(Radius) + cRadiusEps) then
          Sub_0059B934(A, B, (Random - 0.5) * Delta);
      end;
  N := OSWGeometry.Sub_004A698C(Delta * 0.25);
  for K := 0 to N do
  begin
    Sub_0059BD88(X, Y, Round, Radius);
    Sub_0059BD88(X, Y, Round, Radius);
  end;
end;

{ 0x59C17C: the legacy format stores 5 bytes per cell (4 sub-tiles and the variant), the current one the whole
  24-byte cell; heights first, (Width + 1) x (Height + 1) Singles. }
procedure TXTerrainDataLite.Sub_0059C17C(Stream: TStream; Legacy: Boolean);
var
  I, J: Integer;
  Cell: PXTerrainDataLiteCell;
  Old: packed array[0..4] of Byte;
begin
  Sub_0059CA0C;
  Stream.Read(FWidth, 4);
  Stream.Read(FHeight, 4);
  SetLength(FTiles, FWidth, FHeight);
  SetLength(FHeights, FWidth + 1, FHeight + 1);
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      Stream.Read(FHeights[I][J], 4);
  if Legacy then
  begin
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Cell := @FTiles[I][J];
        Stream.Read(Old, 5);
        Move(Old, Cell^, 4);
        PByte(Cell)[4] := Old[4];
        Cell^.V := XTerrainDataLiteDefaultCell.V;
      end;
  end
  else
    for I := 0 to FWidth - 1 do
      for J := 0 to FHeight - 1 do
      begin
        Cell := @FTiles[I][J];
        Stream.Read(Cell^, 24);
      end;
end;

{ 0x59C32C }
procedure TXTerrainDataLite.Sub_0059C32C(Stream: TStream);
var
  I, J: Integer;
  Cell: PXTerrainDataLiteCell;
begin
  Stream.Write(FWidth, 4);
  Stream.Write(FHeight, 4);
  for I := 0 to FWidth do
    for J := 0 to FHeight do
      Stream.Write(FHeights[I][J], 4);
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
    begin
      Cell := @FTiles[I][J];
      Stream.Write(Cell^, 24);
    end;
end;

{ 0x59C704 (with the nested 0x59C3F8). Mode: 1 and 5 set (5 toward white), 2 subtract, 3 multiply, 4 add scaled by
  the falloff, each clamped to 0..1; 0 and others only set W. The game shifts the indices with shr (unsigned). }
procedure TXTerrainDataLite.Sub_0059C704(X, Y: Integer; Radius: Byte; Round: Boolean; Mode: Byte;
  const Color: TXTerrainDataLiteVector; Blend: Boolean; Exponent: Single);
var
  T, D: Single;
  C: TVector;

  procedure PaintCell(PA, PB: Integer);
  var
    L1, L2, L3, L4, I, J: Integer;
    F: Single;
    Cur, Res, Tmp, Outv: TVector;
    Cell: PXTerrainDataLiteCell;
  begin
    if not Sub_0059B7CC(PA, PB) then Exit;
    XTerrainData.Sub_0082DFF4(PA, 0, L1, L2);
    XTerrainData.Sub_0082DFF4(PB, 0, L3, L4);
    for I := L1 + PA + 1 to PA + L2 do
      for J := PB + L3 + 1 to PB + L4 do
        if Sub_0059B7CC(I, J) then
        begin
          if T > 0 then
            F := OSWGeometry.Sub_004A6410(D / T, Exponent)
          else
            F := 1.0;
          Cell := @FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1];
          Cur := TVector(Cell^.V);
          if Mode = 5 then
          begin
            if Blend and (T > 0) then
              Res := OSWGeometry.Sub_004A2DB0(OSWGeometry.XYZWHmgVector, Cur, F)
            else
              Res := OSWGeometry.XYZWHmgVector;
          end
          else
          begin
            if Blend and (T > 0) then
              Res := OSWGeometry.Sub_004A2DB0(C, Cur, F)
            else
              Res := C;
          end;
          case Mode of
            1, 5:
              Cell^.V := TXTerrainDataLiteVector(Res);
            2:
              begin
                OSWGeometry.Sub_004A257C(Cur, Res, Tmp);
                Outv := OSWGeometry.Sub_004A6DF0(Tmp, OSWGeometry.NullHmgVector, OSWGeometry.XYZWHmgVector);
                Cell^.V := TXTerrainDataLiteVector(Outv);
              end;
            3:
              begin
                Tmp := OSWGeometry.Sub_004A3740(Cur, Res);
                Outv := OSWGeometry.Sub_004A6DF0(Tmp, OSWGeometry.NullHmgVector, OSWGeometry.XYZWHmgVector);
                Cell^.V := TXTerrainDataLiteVector(Outv);
              end;
            4:
              begin
                OSWGeometry.Sub_004A280C(Cur, Res, F);
                Outv := OSWGeometry.Sub_004A6DF0(Cur, OSWGeometry.NullHmgVector, OSWGeometry.XYZWHmgVector);
                Cell^.V := TXTerrainDataLiteVector(Outv);
              end;
          end;
          FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1].V.W := 1.0;
          Sub_0059CA20(Integer(Cardinal(I) shr 1), Integer(Cardinal(J) shr 1), True);
        end;
  end;

var
  H1, H2: Single;
  I, J, PA, PB: Integer;
begin
  C := TVector(Color);
  H1 := XTerrainData.Sub_0082E02C(X);
  H2 := XTerrainData.Sub_0082E02C(Y);
  if Round then
    T := Sqr(Integer(Radius) * 2)
  else
    T := Sqr(Integer(Radius) * 2) * 2;
  if Sub_0059B7CC(X, Y) then
    for I := -Integer(Radius) to Radius do
      for J := -Integer(Radius) to Radius do
      begin
        PA := I * 2 + X;
        PB := J * 2 + Y;
        D := Sqr(KeepExt(XTerrainData.Sub_0082E02C(PA)) - H1) + Sqr(XTerrainData.Sub_0082E02C(PB) - H2);
        if not Round or NotTrue(D > T) then
          PaintCell(PA, PB);
      end;
end;

{ 0x59C900 (with the nested 0x59C810) }
procedure TXTerrainDataLite.Sub_0059C900(const Info: TXTerrainDataLitePaint; var Res: Byte);

  procedure PaintTile(PA, PB: Integer; Tile: Byte);
  var
    L1, L2, L3, L4, I, J: Integer;
    Cell: PByte;
  begin
    if not Sub_0059B7CC(PA, PB) then Exit;
    XTerrainData.Sub_0082DFF4(PA, 0, L1, L2);
    XTerrainData.Sub_0082DFF4(PB, 0, L3, L4);
    for I := L1 + PA to PA + L2 do
      for J := PB + L3 to PB + L4 do
        if Sub_0059B7CC(I, J) then
        begin
          Cell := PByte(@FTiles[Cardinal(I) shr 1][Cardinal(J) shr 1]);
          Cell[(I and 1) * 2 + (J and 1)] := Tile;
          Cell[4] := Byte(Random(256));
          Sub_0059CA20(Integer(Cardinal(I) shr 1), Integer(Cardinal(J) shr 1), True);
        end;
  end;

var
  H1, H2, T, D: Single;
  I, J, PA, PB: Integer;
begin
  Res := Info.Radius;
  if (Info.Disabled = 0) and (Info.Index > -1) then
  begin
    H1 := XTerrainData.Sub_0082E02C(Info.X);
    H2 := XTerrainData.Sub_0082E02C(Info.Y);
    T := Sqr(Integer(Info.Radius) * 2);
    if Sub_0059B7CC(Info.X, Info.Y) then
      for I := -Integer(Info.Radius) to Info.Radius do
        for J := -Integer(Info.Radius) to Info.Radius do
        begin
          PA := Info.X + I * 2;
          PB := Info.Y + J * 2;
          D := Sqr(KeepExt(XTerrainData.Sub_0082E02C(PA)) - H1) + Sqr(XTerrainData.Sub_0082E02C(PB) - H2);
          if (Info.Round = 0) or NotTrue(D > T) then
            PaintTile(PA, PB, Byte(Info.Index));
        end;
  end;
end;

{ 0x59CA0C }
procedure TXTerrainDataLite.Sub_0059CA0C;
begin
  if Assigned(FOnReset) then
    FOnReset(Self);
end;

{ 0x59CA20 }
procedure TXTerrainDataLite.Sub_0059CA20(X, Y: Integer; TileChanged: Boolean);
begin
  if Assigned(FOnChange) then
    FOnChange(Self, X, Y, TileChanged);
end;

{ 0x59CA44 / 0x59CA74: only the unit init counter }

end.
