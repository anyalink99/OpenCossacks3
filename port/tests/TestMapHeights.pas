unit TestMapHeights;
{ The heights of a generated map (XMapGenerator, XPattern) and the direction between two points, as the original
  computes them. The differential harness (OC3DiffGen.inc) compares the whole steps with the original; here stand the
  rules that made the difference, with values worked out by hand from the disassembly. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Math, fpcunit, testregistry, D7Math, OSWVectorTypes, OSWGeometry, XMath, XMapGenerator, XMapCover;

type
  TTestMapHeights = class(TTestCase)
  published
    procedure TestHalfSumStaysExtended;
    procedure TestSmallestHeightAfterNaN;
    procedure TestDirectionRoundsTheSquare;
  end;

implementation

function Call(X: Single): Single;
begin
  Result := X;
end;

{ 0x7566B7: the first half of the sum is kept with 10 bytes over the call of 0x7553A0. 2^24 + 1 needs 25 bits: as
  Single the 1 is lost, and the sum with -2^24 is 0 }
procedure TTestMapHeights.TestHalfSumStaysExtended;
var
  Big, One, R: Single;
begin
  Big := 16777216;
  One := 1;
  R := KeepExt(Big) + One + Call(-Big);
  CheckEquals(1, R, 0, 'the half sum was rounded to Single over the call');
  R := (KeepExt(Big) + One) * Call(1) - Call(Big);
  CheckEquals(1, R, 0, 'the half product was rounded to Single over the call');
end;

{ 0x71F19C: fcomp, sahf, jae - a height without a value counts as smaller, and so does the next height after it. The
  smallest height is then the smallest of those behind the NaN: 3, 2, 5 of 1, NaN, 3, 2, 5. With the largest, 5, and
  the range 0..1 of the settings a height h becomes (h - 2) / 3. }
procedure TTestMapHeights.TestSmallestHeightAfterNaN;
const
  cIn: array[0..3] of Single = (1, 3, 2, 5);
var
  G: TXMapGenerator;
  P: TXGlobalParams;
  L: TXTerrainLocalParamsCollection;
  Item: TXTerrainLocalParamsItem;
  Map: TXHeightMap;
  I: Integer;
  E: Single;
begin
  G := TXMapGenerator(TXMapGenerator.NewInstance);
  P := TXGlobalParams(TXGlobalParams.NewInstance);
  L := TXTerrainLocalParamsCollection.Create;
  try
    Item := L.Sub_0072F8B8;
    Item.FMinHeight := 0;
    Item.FMaxHeight := 1;
    P.FCellsResolution := 1;
    P.FAllCellsResolution := 1;
    G.FGlobalParams := P;
    G.FLocalParams := L;
    SetLength(G.FLocalMap, 1, 1);
    G.FLocalMap[0][0] := Item;
    SetLength(G.FField0090, 1);
    SetLength(G.FField0094, 1);
    SetLength(Map, 1, 5);
    Map[0][0] := cIn[0];
    PLongWord(@Map[0][1])^ := $FFC00000;
    for I := 1 to 3 do
      Map[0][I + 1] := cIn[I];
    G.Sub_0071EF40(Map, 1, 5);
    CheckTrue(IsNan(Map[0][1]), 'the height without a value stays one');
    for I := 0 to 3 do
    begin
      E := (cIn[I] - 2) / 3;
      CheckEquals(E, Map[0][I + Ord(I > 0)], 1E-6, 'height ' + IntToStr(I));
    end;
  finally
    G.FLocalMap := nil;
    G.FField0090 := nil;
    G.FField0094 := nil;
    G.FreeInstance;
    P.FreeInstance;
    L.Free;
  end;
end;

{ 0x510590..0x5105E8: the differences and the sum of their squares are stored as Single, then 1 / Sqrt of it. The
  groups had a copy of this routine that kept the sum with more digits }
procedure TTestMapHeights.TestDirectionRoundsTheSquare;
var
  A, B, R: TAffineVector;
  DX, DZ, Sq, F: Single;
  I: Integer;
begin
  for I := 1 to 200 do
  begin
    A := Sub_004A2188(I * 0.37, 0, I * 1.13);
    B := Sub_004A2188(I * 0.11 - 5, 0, 3 - I * 0.7);
    XMath.Sub_0051058C(A, B, R);
    DX := A[0] - B[0];
    DZ := A[2] - B[2];
    Sq := DX * DX + DZ * DZ;
    F := Sub_004A6934(Sq);
    DX := DX * F;
    DZ := DZ * F;
    CheckEquals(PLongWord(@DX)^, PLongWord(@R[0])^, 'x of ' + IntToStr(I));
    CheckEquals(PLongWord(@DZ)^, PLongWord(@R[2])^, 'z of ' + IntToStr(I));
  end;
end;

initialization
  RegisterTest(TTestMapHeights);
end.
