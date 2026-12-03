unit OSWAtmosphere;

{ Source revision of GB007FFB50 (game-template-bodies-100-20261123): TOSWCustomAtmosphere.SetSlices in the real unit
  OSWAtmosphere, the OSW fork of GLScene's GLAtmosphere. The unit's types in their native order: the exception
  EOSWAtmosphereException (VMT 0x7FE4CC, size 0x0C, parent Exception), the blending mode (TypeInfo 0x7FE4E4) and the
  atmosphere TOSWCustomAtmosphere (VMT 0x7FE5BC, size 0xD8, parent TOSWBaseSceneObject; InitTable: cosCache and
  sinCache at A0/A4). Delphi 7 numbers a unit's anonymous types in declaration order, every class declaration takes
  one number before its fields: EOSWAtmosphereException `.1`, TOSWCustomAtmosphere `.2`, and the one type of the
  sine/cosine caches (declared together, GLScene's `cosCache, sinCache: array of Single`) `.3` (0x7FE548, unit
  OSWAtmosphere), which this body sizes.

  Layout (names of GLScene TGLCustomAtmosphere where the fork keeps them): the caches A0/A4 and the vertex/color
  buffers A8/AC (this body), FSlices B0 (this body; published Slices), FBlendingMode B4, FPlanetRadius B8,
  FAtmosphereRadius BC, FOpacity C0, FLowAtmColor C4, FHighAtmColor C8, FSun CC (published properties of
  TOSWAtmosphere, TypeInfo 0x7FE7E0, read directly from these offsets); FOwn D0 (published Own); FAlphaScale D4, a
  Single that the constructor 0x7FEED0 sets to 1.0 and the rendering routine multiplies into the vertex alpha
  (0x7FF1E2; invented name, it does not reach the image). The colors are the fork's TOSWColor (created by
  0x4E9988), declared with its nearest declarable ancestor TOSWUpdateAbleObject (owner decision B2). The vertex and
  color buffers are GLScene's PVectorArray (pointers to TVector arrays; GLScene declares the type in VectorGeometry,
  whose fork unit is IDR _Unit87 without an established name, so it is declared here).

  PrepareSinCosCache (0x4A665C, IDR _Unit87) stays the round's `dep_<VA>` boundary;
  Exception.Create is the stock SysUtils constructor. TOSWAtmosphere (the published descendant, VMT 0x7FE71C) and the
  FX classes follow `.3` and are outside this description. }

interface

uses
  SysUtils, OSWVectorTypes, OSWMisc, OSWScene;

type
  EOSWAtmosphereException = class(Exception);

  TOSWAtmosphereBlendingMode = (abmOneMinusDstColor, abmOneMinusSrcAlpha);

  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;

  TOSWCustomAtmosphere = class(TOSWBaseSceneObject)
  private
    cosCache, sinCache: array of Single;     { A0 }
    pVertex, pColor: PVectorArray;           { A8 }
    FSlices: Integer;                        { B0 }
    FBlendingMode: TOSWAtmosphereBlendingMode; { B4 }
    FPlanetRadius: Single;                   { B8 }
    FAtmosphereRadius: Single;               { BC }
    FOpacity: Single;                        { C0 }
    FLowAtmColor: TOSWUpdateAbleObject;      { C4 }
    FHighAtmColor: TOSWUpdateAbleObject;     { C8 }
    FSun: TOSWBaseSceneObject;               { CC }
    FOwn: TOSWBaseSceneObject;               { D0 }
    FAlphaScale: Single;                     { D4 }
  public
    procedure SetSlices(const Value: Integer);
  end;

procedure dep_004A665C(const A: array of Single; const B: array of Single; X, Y: Single);   { PrepareSinCosCache }

implementation

procedure dep_004A665C(const A: array of Single; const B: array of Single; X, Y: Single);
begin
end;

procedure TOSWCustomAtmosphere.SetSlices(const Value: Integer);
begin
  if Value > 0 then
  begin
    FSlices := Value;
    SetLength(cosCache, FSlices + 1);
    SetLength(sinCache, FSlices + 1);
    dep_004A665C(sinCache, cosCache, 0, 360);
    GetMem(pVertex, (FSlices + 1) * 2 * SizeOf(TVector));
    GetMem(pColor, (FSlices + 1) * 2 * SizeOf(TVector));
  end
  else
    raise EOSWAtmosphereException.Create('Slices must be more than0!');
end;

end.
