unit GB0055EE04_P9;

{ OSWImposter: the batched form of GLScene's TStaticImposter.Render. It picks the
  corona sample facing the camera like the original and, instead of drawing a quad,
  writes the four corner vertices, their texture coordinates and (with local
  lighting) the normal of imposter number Index into the builder's vertex lists. }

interface

uses GC0055EE04_P9;

type
  TAffineVector = array[0..2] of Single;
  PAffineVector = ^TAffineVector;
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;
  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;

  TRenderContextInfo = record
    scene: TObject;
    buffer: TObject;
    cameraPosition: TVector;
  end;

  { OSWImposter corona (only the members used here) }
  TOSWStaticImposterBuilderCorona = class(TObject)
  private
    FCollection: TObject;
    FID: Integer;
    FSamples: Integer;
    FElevation: Single;
    FSampleBaseIndex: Integer;
  public
    property Samples: Integer read FSamples;
  end;

  TOSWStaticImposterBuilderCoronas = class(TObject)
  public
    function dep_0055E8FC(aTangent: Single): TOSWStaticImposterBuilderCorona;  { CoronaForElevationTangent }
  end;

  TPoint2 = record
    X, Y: Integer;
  end;

  { OSWImposter.TOSWStaticImposterBuilder (only the members used here) }
  TOSWStaticImposterBuilder = class(TObject)
  private
    FUnknown04: array[$04..$6F] of Byte;
    FLighting: Byte;
    FUnknown71: array[$71..$77] of Byte;
    FCoronas: TOSWStaticImposterBuilderCoronas;
    FSampleSize: Integer;
    FTextureSize: TPoint2;
    FSamplesPerAxis: TPoint2;
    FInvSamplesPerAxis: array[0..1] of Single;
  public
    property Coronas: TOSWStaticImposterBuilderCoronas read FCoronas;
    property SamplesPerAxis: TPoint2 read FSamplesPerAxis;
    property Lighting: Byte read FLighting;
  end;

  { vector list with its item array at $24 (only the members used here) }
  TAffineVectorList = class(TObject)
  private
    FUnknown04: array[$04..$23] of Byte;
    FList: PAffineVectorArray;
  public
    property List: PAffineVectorArray read FList;
  end;

  { OSWImposter.TStaticImposter (only the members used here) }
  TStaticImposter = class(TObject)
  private
    FRequestCount: Integer;
    FBuilder: TObject;
    FUnknown0C: array[$0C..$7B] of Byte;
    FVertices: TAffineVectorList;
    FTexCoords: TAffineVectorList;
    FNormals: TAffineVectorList;
    FUnknown88: array[$88..$BF] of Byte;
    FCorners: array[0..3] of TVector;
    FNormal: TAffineVector;
  public
    procedure sub_0055EE04(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer);
    property Builder: TObject read FBuilder;
  end;

function dep_004A34A0(const V: TVector): TVector;
function dep_004A6848(const Y, X: Single): Single;  { FastArcTan2 }
function dep_004A257C(const V1, V2: TVector): TVector;  { VectorSubtract }
function dep_004A3224(const V: TVector): Single;  { VectorLength }
function dep_004A6C5C(const V1, V2, V3: Single): Single;  { MaxFloat }
function dep_004A31C8(const X, Y: Single): Single;  { VectorLength }
function dep_004A6AA0(V: Single): Integer;  { Floor }
function dep_004A6A5C(V: Single): Integer;  { Round }
procedure dep_004A6F88(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);  { DivMod }
function dep_004A2968(const V1, V2: TVector; const F2: Single): TVector;  { VectorCombine }

implementation

function TOSWStaticImposterBuilderCoronas.dep_0055E8FC(aTangent: Single): TOSWStaticImposterBuilderCorona;
begin
  Result := nil;
end;

function dep_004A34A0(const V: TVector): TVector;
begin
end;

function dep_004A6848(const Y, X: Single): Single;
begin
  Result := 0;
end;

function dep_004A257C(const V1, V2: TVector): TVector;
begin
end;

function dep_004A3224(const V: TVector): Single;
begin
  Result := 0;
end;

function dep_004A6C5C(const V1, V2, V3: Single): Single;
begin
  Result := 0;
end;

function dep_004A31C8(const X, Y: Single): Single;
begin
  Result := 0;
end;

function dep_004A6AA0(V: Single): Integer;
begin
  Result := 0;
end;

function dep_004A6A5C(V: Single): Integer;
begin
  Result := 0;
end;

procedure dep_004A6F88(Dividend: Integer; Divisor: Word; var Result, Remainder: Word);
begin
end;

function dep_004A2968(const V1, V2: TVector; const F2: Single): TVector;
begin
end;

procedure TStaticImposter.sub_0055EE04(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer);
var
  azimuthAngle: Single;
  angle: Single;
  tdx, tdy: Single;
  scale: Single;
  x, y: Word;
  texExtents: TVector;
  texCoord: TAffineVector;
  dir: TVector;
  corner: TVector;
  pos: TVector;
  axis: TVector;
  i, n: Integer;
  bestCorona: TOSWStaticImposterBuilderCorona;
  siBuilder: TOSWStaticImposterBuilder;
begin
  siBuilder := TOSWStaticImposterBuilder(Builder);
  pos := Matrix[3];
  axis := dep_004A34A0(Matrix[1]);
  angle := dep_004A6848(axis[2], axis[0]);
  dir := dep_004A257C(rci.cameraPosition, pos);
  scale := dep_004A6C5C(dep_004A3224(Matrix[0]), dep_004A3224(Matrix[1]), dep_004A3224(Matrix[2]));

  // determine closest corona
  bestCorona := siBuilder.Coronas.dep_0055E8FC(dir[1] / dep_004A31C8(dir[0], dir[2]));

  // determine closest sample in corona
  azimuthAngle := dep_004A6848(dir[2], dir[0]) + dep_008F4BDC;
  azimuthAngle := azimuthAngle - angle;
  azimuthAngle := azimuthAngle - 2 * dep_004A6AA0(azimuthAngle * dep_008F4BF8) * Pi;
  i := dep_004A6A5C(bestCorona.Samples * azimuthAngle * dep_008F4BF8);
  if i < 0 then
    i := 0
  else if i >= bestCorona.Samples then
    i := bestCorona.Samples - 1;
  i := bestCorona.FSampleBaseIndex + i;

  tdx := siBuilder.FInvSamplesPerAxis[0];
  tdy := siBuilder.FInvSamplesPerAxis[1];
  dep_004A6F88(i, siBuilder.SamplesPerAxis.X, y, x);
  texExtents[0] := tdx * x;
  texExtents[1] := tdy * y;
  texExtents[2] := texExtents[0] + tdx;
  texExtents[3] := texExtents[1] + tdy;

  // then store its quad
  n := Index * 4;
  texCoord[0] := texExtents[2];
  texCoord[1] := texExtents[3];
  texCoord[2] := 0;
  FTexCoords.List[n] := texCoord;
  corner := dep_004A2968(pos, FCorners[0], scale);
  FVertices.List[n] := PAffineVector(@corner)^;
  texCoord[0] := texExtents[0];
  texCoord[1] := texExtents[3];
  texCoord[2] := 0;
  FTexCoords.List[n + 1] := texCoord;
  corner := dep_004A2968(pos, FCorners[1], scale);
  FVertices.List[n + 1] := PAffineVector(@corner)^;
  texCoord[0] := texExtents[0];
  texCoord[1] := texExtents[1];
  texCoord[2] := 0;
  FTexCoords.List[n + 2] := texCoord;
  corner := dep_004A2968(pos, FCorners[2], scale);
  FVertices.List[n + 2] := PAffineVector(@corner)^;
  texCoord[0] := texExtents[2];
  texCoord[1] := texExtents[1];
  texCoord[2] := 0;
  FTexCoords.List[n + 3] := texCoord;
  corner := dep_004A2968(pos, FCorners[3], scale);
  FVertices.List[n + 3] := PAffineVector(@corner)^;
  if TOSWStaticImposterBuilder(Builder).Lighting = 2 then
  begin
    FNormals.List[n] := FNormal;
    FNormals.List[n + 1] := FNormal;
    FNormals.List[n + 2] := FNormal;
    FNormals.List[n + 3] := FNormal;
  end;
end;

end.
