unit XPatternMask;
{$I oc3.inc}

{ PARTIAL port (r19): the pattern mask (grid of bytes over the map, flood fill) from this repository's decomp/
  recovery, field offsets checked against the game binary (VMT 0x764BC4, instance size $E0, parent
  TOSWBaseSceneObject; overrides slot 11 Create 0x764CC0 and slot 38 DoRender 0x7650F0).
  DoRender (0x7650F0, 2553 bytes) is a `PORT: TODO` stub. }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWTexture, OSWScene;

type
  TXPatternPoint = record
    X: Integer;   { column }
    Y: Integer;   { row }
  end;

  TXPatternMaskData = array of array of Byte;   { native dynamic array, TypeInfo 0x764B50 }

  TXPatternMask = class(TOSWBaseSceneObject)
  public
    FieldA0: Integer;                 { A0 column count }
    FieldA4: Integer;                 { A4 row count }
    FieldA8: TXPatternMaskData;       { A8 [row][column] }
    FieldAC: TAffineVector;           { AC first corner }
    FieldB8: TAffineVector;           { B8 second corner }
    FieldC4: LongInt;                 { C4 }
    FieldC8: Single;                  { C8 = 0.01 }
    FieldCC: Single;                  { CC = 0.3 }
    FieldD0: Single;                  { D0 = 0 }
    FieldD4: Single;                  { D4 = 0 }
    FieldD8: Single;                  { D8 = 0.5 }
    FieldDC: TObject;                 { DC TXViewFrustum }
    constructor Create(AOwner: TComponent); override;                                   { 0x764CC0 }
    destructor Destroy; override;                                                       { 0x764D50 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x7650F0 }
    procedure Sub_00764D9C;                                                             { Clear }
    function Sub_00764DD4(Row, Col: Integer): Byte;                                     { GetValue }
    procedure Sub_00764E04(Row, Col: Integer; Value: Byte);                             { SetValue }
    procedure Sub_00764E34(Row, Col, MinRow, MinCol, MaxRow, MaxCol: Integer);          { Flood }
    procedure Sub_00764F38(S1, S2: Single);                                             { flood at a world point }
    procedure Sub_007650B0(ARowCount, AColumnCount: Integer);                           { SetSize }
    procedure Sub_00765AF0(const V: TAffineVector; out P: TXPatternPoint);              { VectorToGrid }
    procedure Sub_00765B30(out P: TXPatternPoint; X, Z: Single);                        { WorldToGrid }
    procedure Sub_00765B74(Row, Col: Integer; var V: TAffineVector);                    { GridToVector }
  end;

function Sub_00764DD4(Mask: TXPatternMask; Row, Col: Integer): Boolean; overload;
procedure Sub_00764E04(Mask: TXPatternMask; Row, Col: Integer; Value: Boolean); overload;

implementation

uses
  OSWMisc, XViewFrustum;

constructor TXPatternMask.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FieldDC := TXViewFrustum.Create;
  FieldC8 := 0.01;
  FieldCC := 0.3;
  FieldD0 := 0;
  FieldD4 := 0;
  FieldD8 := 0.5;
  FVisibilityCulling := vcNone;   { 0x4CC3C0 setter, value 1 }
  FieldA8 := nil;
end;

destructor TXPatternMask.Destroy;
begin
  Sub_007650B0(0, 0);
  FieldA8 := nil;
  FieldDC.Free;
  inherited Destroy;
end;

procedure TXPatternMask.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  // PORT: TODO 0x7650F0 (2553 bytes): draws the mask cells inside the view frustum
end;

procedure TXPatternMask.Sub_00764D9C;
var
  Row, Col: Integer;
begin
  for Row := 0 to FieldA4 - 1 do
    for Col := 0 to FieldA0 - 1 do
      FieldA8[Row][Col] := 0;
end;

function TXPatternMask.Sub_00764DD4(Row, Col: Integer): Byte;
begin
  Result := 0;
  if (Row >= 0) and (Row < FieldA4) and (Col >= 0) and (Col < FieldA0) then
    Result := FieldA8[Row][Col];
end;

procedure TXPatternMask.Sub_00764E04(Row, Col: Integer; Value: Byte);
begin
  if (Row >= 0) and (Row < FieldA4) and (Col >= 0) and (Col < FieldA0) then
    FieldA8[Row][Col] := Value;
end;

procedure TXPatternMask.Sub_00764E34(Row, Col, MinRow, MinCol, MaxRow, MaxCol: Integer);
begin
  FieldA8[Row][Col] := 1;
  if (Row > MinRow) and (Row > 0) and (FieldA8[Row - 1][Col] = 0) then
    Sub_00764E34(Row - 1, Col, MinRow, MinCol, MaxRow, MaxCol);
  if (Row < MaxRow) and (Row < FieldA4 - 1) and (FieldA8[Row + 1][Col] = 0) then
    Sub_00764E34(Row + 1, Col, MinRow, MinCol, MaxRow, MaxCol);
  if (Col > MinCol) and (Col > 0) and (FieldA8[Row][Col - 1] = 0) then
    Sub_00764E34(Row, Col - 1, MinRow, MinCol, MaxRow, MaxCol);
  if (Col < MaxCol) and (Col < FieldA0 - 1) and (FieldA8[Row][Col + 1] = 0) then
    Sub_00764E34(Row, Col + 1, MinRow, MinCol, MaxRow, MaxCol);
end;

procedure TXPatternMask.Sub_00764F38(S1, S2: Single);
var
  Pt, Q1, Q2: TXPatternPoint;
  A, B: TAffineVector;
begin
  A[0] := FieldAC[0];
  A[1] := FieldAC[1];
  A[2] := FieldAC[2];
  A[2] := -A[2];
  B[0] := FieldB8[0];
  B[1] := FieldB8[1];
  B[2] := FieldB8[2];
  B[2] := -B[2];
  if A[0] > B[0] then
  begin
    A[0] := A[0] + B[0];
    B[0] := A[0] - B[0];
    A[0] := A[0] - B[0];
  end;
  if A[2] > B[2] then
  begin
    A[2] := A[2] + B[2];
    B[2] := A[2] - B[2];
    A[2] := A[2] - B[2];
  end;
  A[0] := Sub_004A6AA0(A[0]);
  B[0] := Sub_004A6AA0(B[0]);
  A[2] := Sub_004A6AA0(A[2]);
  B[2] := Sub_004A6AA0(B[2]);
  Sub_00765B30(Pt, S1, S2);
  Sub_00765AF0(A, Q1);
  Sub_00765AF0(B, Q2);
  if (Pt.X >= 0) and (Pt.X < FieldA0) then
    if (Pt.Y >= 0) and (Pt.Y < FieldA4) then
      if (Pt.X >= Q1.X) and (Pt.X <= Q2.X) then
        if (Pt.Y >= Q1.Y) and (Pt.Y <= Q2.Y) then
          if FieldA8[Pt.Y][Pt.X] = 0 then
            Sub_00764E34(Pt.Y, Pt.X, Q1.Y, Q1.X, Q2.Y, Q2.X);
end;

procedure TXPatternMask.Sub_007650B0(ARowCount, AColumnCount: Integer);
begin
  FieldA0 := AColumnCount;
  FieldA4 := ARowCount;
  SetLength(FieldA8, FieldA4, FieldA0);
  Sub_00764D9C;
end;

procedure TXPatternMask.Sub_00765AF0(const V: TAffineVector; out P: TXPatternPoint);
begin
  P.X := Sub_004A6AA0(V[0]) + FieldA0 div 2;
  P.Y := Sub_004A6AA0(V[2]) + FieldA4 div 2;
end;

procedure TXPatternMask.Sub_00765B30(out P: TXPatternPoint; X, Z: Single);
begin
  P.X := Sub_004A6AA0(X) + FieldA0 div 2;
  P.Y := Sub_004A6AA0(Z) + FieldA4 div 2;
end;

procedure TXPatternMask.Sub_00765B74(Row, Col: Integer; var V: TAffineVector);
begin
  V[0] := Col - FieldA0 div 2;
  V[2] := Row - FieldA4 div 2;
end;

function Sub_00764DD4(Mask: TXPatternMask; Row, Col: Integer): Boolean;
begin
  Result := Mask.Sub_00764DD4(Row, Col) <> 0;
end;

procedure Sub_00764E04(Mask: TXPatternMask; Row, Col: Integer; Value: Boolean);
begin
  Mask.Sub_00764E04(Row, Col, Byte(Value));
end;

end.
