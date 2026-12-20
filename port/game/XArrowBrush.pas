unit XArrowBrush;
{$I oc3.inc}

{ Port of the native unit XArrowBrush (0x0059A0C8..0x0059B5C0): TXArrowBrush (VMT 0x599C78, InstanceSize 0x114,
  parent OSWScene.TOSWBaseSceneObject), the 3D arrow of the stretch (formation) brush, with its outline line and
  the arrow setup read from a parser node. Ported from the disassembly of decomp/game-g/cossacks.exe and this
  repository's decomp/ recovery; field order follows the class witness of this unit, offsets of the 32-bit game in
  braces. Overrides (VMT diff against 0x4C659C): slot 2C Create, slot 48 Sub_004C99EC (Blended) -> True,
  slot 90 Sub_004C9A0C (BuildList) -> 0x59A32C, destructor.
  PARTIAL: the arrow geometry renderer 0x59A32C (3565 bytes) is `PORT: TODO` (nothing is drawn yet). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene, OSWTexture, OSWObjects, OSWSerializer,
  XMaterialLibraryInterface;

type
  { height callback of the arrow points (XStretchBrush.HeightProc); 0x59B130 is the default (Value := 0) }
  TXGetLineNodeEvent = procedure(var Value: Single; X, Z: Single) of object;

  TXArrowBrush = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWLibMaterial;                  { A0 }
    FOutline: TOSWLineBase;                      { A4 }
    FOnGetHeight: TXGetLineNodeEvent;            { A8 }
    FStartPoint: TOSWCoordinates;                { B0 }
    FEndPoint: TOSWCoordinates;                  { B4 }
    FArrowWidth: Single;                         { B8 }
    FArrowHeight: Single;                        { BC }
    FArrowThickBase: Single;                     { C0 }
    FArrowThickMiddle: Single;                   { C4 }
    FArrowThickTop: Single;                      { C8 }
    FArrowMaterialWidth: Single;                 { CC }
    FArrowOffsetBase: Single;                    { D0 }
    FArrowOffsetTop: Single;                     { D4 }
    FField0240: TAffineVector;                   { D8 arrow start }
    FField0238: TAffineVector;                   { E4 arrow end }
    FField0291: Boolean;                         { F0 }
    FField0239: Single;                          { F4 }
    FField0757: TOSWCoordinates;                 { F8 }
    FField0763: TOSWCoordinates;                 { FC }
    FProcedural: Boolean;                        { 100 }
    FMaterialName: AnsiString;                   { 104 }
    FMaterialLibrary: TXMaterialLibraryInterface; { 108 }
    FField0569: Boolean;                         { 10C }
    FOpacity: Single;                            { 110 }
    constructor Create(AOwner: TComponent); override;                           { 0x59A0C8 }
    destructor Destroy; override;                                               { 0x59A2C4 }
    function Sub_004C99EC: Boolean; override;                                   { slot 48, 0x59A328 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;              { slot 90, 0x59A32C }
    procedure Sub_0059B130(var Value: Single; X, Z: Single);                    { default height: 0 }
    function GetAngle: Single;                                                  { 0x59B13C }
    procedure SetProcedural(Value: Boolean);                                    { 0x59B22C }
    procedure Sub_0059B23C(const AFileName: AnsiString);                        { load the setup file }
    procedure Sub_0059B2B4(Node: TOSWParserStruct);                             { load the setup }
    procedure SetMaterialName(const Value: AnsiString);                         { 0x59B504 }
    procedure SetMaterialLibrary(Value: TXMaterialLibraryInterface);           { 0x59B554 }
    property Procedural: Boolean read FProcedural write SetProcedural;
    property MaterialName: AnsiString read FMaterialName write SetMaterialName;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write SetMaterialLibrary;
  end;

implementation

const
  { 0x59A2C0: object style [osDirectDraw, osIgnoreDepthBuffer, ordinal 3] (byte $0D) }
  cArrowObjectStyle: Byte = $0D;

constructor TXArrowBrush.Create(AOwner: TComponent);
var
  V: TVector;
begin
  inherited Create(AOwner);
  FMaterial := nil;
  FMaterialLibrary := nil;
  FMaterialName := '';
  FOutline := TOSWLineBase.Create(Self);
  FOutline.LineColor.Sub_004E9A90(clrYellow);            { 0x8FC5B0 -> 0x8F597C }
  PByte(@FOutline.FObjectStyle)^ := cArrowObjectStyle;  { outline +3C }
  FStartPoint := TOSWCoordinates.Create(nil);
  FStartPoint.Sub_00890D00(NullVector);
  FEndPoint := TOSWCoordinates.Create(nil);
  FEndPoint.Sub_00890D00(NullVector);
  FField0757 := TOSWCoordinates.Create(nil);
  FField0757.Sub_00890D00(NullVector);
  FField0763 := TOSWCoordinates.Create(nil);
  FField0763.Sub_00890D00(NullVector);
  FField0240 := NullVector;
  FField0238 := NullVector;
  FOnGetHeight := nil;
  V := Sub_004A2224(0, 0, 1);
  Direction.Sub_00890CD0(V);
  Position.Sub_00890D34(1, 0);
  PByte(@FObjectStyle)^ := cArrowObjectStyle;
  FArrowWidth := 0.1;
  FArrowHeight := 0.3;
  FArrowThickBase := 0.05;
  FArrowThickMiddle := 0.05;
  FArrowThickTop := 0.05;
  FArrowOffsetBase := 0.05;
  FArrowOffsetTop := 0.05;
  FArrowMaterialWidth := 1.0;
  SetProcedural(True);
end;

destructor TXArrowBrush.Destroy;
begin
  FStartPoint.Destroy;
  FEndPoint.Destroy;
  FOutline.Free;
  FField0757.Destroy;
  FField0763.Destroy;
  inherited Destroy;
end;

function TXArrowBrush.Sub_004C99EC: Boolean;
begin
  Result := True;
end;

procedure TXArrowBrush.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  { PORT: TODO 0x59A32C (3565 bytes): builds and draws the arrow (base/middle/top thickness, offsets, heights
    through FOnGetHeight, material FMaterial, opacity) and the outline. }
end;

procedure TXArrowBrush.Sub_0059B130(var Value: Single; X, Z: Single);
begin
  PInteger(@Value)^ := 0;
end;

function TXArrowBrush.GetAngle: Single;
var
  L: Single;
  A, D, C: TAffineVector;
begin
  Sub_004A2188(A, 0, 0, 1);
  Sub_004A2504(FField0240, FField0238, D);
  D[1] := 0;
  L := Sub_004A3264(D);
  if 1E-5 < L then
  begin
    Result := Sub_004A6520(Sub_004A67B8(Sub_004A3528(A, Sub_004A368C(D, 1 / Sqrt(L)))));
    Sub_004A2A60(D, A, C);
    if C[1] >= 0 then
      Result := 360 - Result;
  end
  else
    Result := 0;
end;

procedure TXArrowBrush.SetProcedural(Value: Boolean);
begin
  if Value <> FProcedural then
    FProcedural := Value;
end;

procedure TXArrowBrush.Sub_0059B23C(const AFileName: AnsiString);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  if P.Sub_008990CC(AFileName) then
    Sub_0059B2B4(P.Sub_008990A4(0));
  P.Free;
end;

procedure TXArrowBrush.Sub_0059B2B4(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  FArrowWidth := Node.Sub_00896B1C('ArrowWidth', 0.1);
  FArrowHeight := Node.Sub_00896B1C('ArrowHeight', 0.3);
  FArrowThickBase := Node.Sub_00896B1C('ArrowThickBase', 0.05);
  FArrowThickMiddle := Node.Sub_00896B1C('ArrowThickMiddle', 0.05);
  FArrowThickTop := Node.Sub_00896B1C('ArrowThickTop', 0.05);
  FArrowMaterialWidth := Node.Sub_00896B1C('ArrowMaterialWidth', 1.0);
  FArrowOffsetBase := Node.Sub_00896B1C('ArrowOffsetBase', 0.05);
  FArrowOffsetTop := Node.Sub_00896B1C('ArrowOffsetTop', 0.05);
  SetProcedural(Node.Sub_008967B4('Procedural', True));
  SetMaterialName(Node.Sub_00896BAC('MaterialName', ''));
  FOutline.Sub_008776B8(Node.Sub_008959F8('LineSetup'));
end;

procedure TXArrowBrush.SetMaterialName(const Value: AnsiString);
begin
  if not SameText(FMaterialName, Value) then
  begin
    FMaterialName := Value;
    if FMaterialLibrary <> nil then
      FMaterial := FMaterialLibrary.Sub_00870B20(FMaterialName)
    else
      FMaterial := nil;
  end;
end;

procedure TXArrowBrush.SetMaterialLibrary(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibrary := Value;
  if FMaterialLibrary <> nil then
  begin
    FMaterial := FMaterialLibrary.Sub_00870B20(FMaterialName);
    Exit;
  end;
  FMaterial := nil;
end;

end.
