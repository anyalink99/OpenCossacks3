unit XMeshObjectsLibrary;
{$I oc3.inc}

{ Port of the native unit XMeshObjectsLibrary (0x0055B60C..0x0055BA10): the shared mesh objects of the LOD
  actors. TXMeshObjectsData (class at 0x55B4BC, InstanceSize 0x2C) holds the mesh objects of one file, reference
  counted by the LOD items; TXMeshObjectsLibrary (InstanceSize 0x10) owns them, the pixel buffer of the imposter
  builders and a list of pass objects called around the pooled batches. Ported from this repository's decomp/
  recovery and the disassembly of decomp/game-g/cossacks.exe; field order follows the class witness of this unit
  (decomp/experiments), offsets of the 32-bit game in braces. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWVectorLists, OSWTexture, OSWScene, OSWVectorFileObjects;

type
  TXMeshObjectsLibrary = class;

  TXMeshObjectsData = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 handles of the mesh objects }
    FMeshObjects: TMeshObjectList;               { 08 }
    FName: AnsiString;                           { 0C file name }
    FOwner: TXMeshObjectsLibrary;                { 10 }
    FRefCount: Integer;                          { 14 }
    FVertices: TAffineVectorList;                { 18 pooled batch: vertices }
    FNormals: TAffineVectorList;                 { 1C pooled batch: normals }
    FTexCoords: TAffineVectorList;               { 20 pooled batch: texture coordinates }
    FColors: TVectorList;                        { 24 pooled batch: colors }
    FCount: Integer;                             { 28 pooled batch: vertex count }
    constructor Create(AMeshOwner: TPersistent; AOwner: TXMeshObjectsLibrary; const AName: AnsiString); { 0x55B634 }
    destructor Destroy; override;                                               { 0x55B6C4 }
    procedure Sub_0055B730;                                                     { AddRef }
    procedure Sub_0055B740;                                                     { Release }
  end;

  TXMeshObjectsLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 TXMeshObjectsData }
    FPixelBuffer: TOSWMemoryViewer;              { 08 shared by the imposter builders }
    FPasses: TPersistentObjectList;              { 0C }
    constructor Create;                                                         { 0x55B760 }
    destructor Destroy; override;                                               { 0x55B7CC }
    procedure Sub_0055B810;                                                     { release all data }
    function Sub_0055B850(const AName: AnsiString): TXMeshObjectsData;          { find }
    function Sub_0055B870(Index: Integer): TXMeshObjectsData;
    function Sub_0055B884(AMeshOwner: TPersistent; const AName: AnsiString): TXMeshObjectsData; { add }
    function Sub_0055B8AC(const AName: AnsiString): Integer;                    { index of a name }
    function Sub_0055B8F4(APass: TObject): Boolean;                             { add a pass (one per class) }
    procedure Sub_0055B948;                                                     { clear the passes }
    procedure Sub_0055B954(var rci: TRenderContextInfo);                        { passes: slot 0x9C }
    procedure Sub_0055B988(var rci: TRenderContextInfo);                        { passes: slot 0xA0 }
  end;

{ 0x55B60C: the shared empty data (created on first use, never reference counted) }
function Sub_0055B60C: TXMeshObjectsData;

var
  G009030B8: Integer;                            { unit init counter }
  G009030BC: TXMeshObjectsData;                  { the empty data }

implementation

function Sub_0055B60C: TXMeshObjectsData;
begin
  if G009030BC = nil then
    G009030BC := TXMeshObjectsData.Create(nil, nil, '');
  Result := G009030BC;
end;

{ TXMeshObjectsData }

constructor TXMeshObjectsData.Create(AMeshOwner: TPersistent; AOwner: TXMeshObjectsLibrary; const AName: AnsiString);
begin
  inherited Create;
  FRefCount := 0;
  FOwner := AOwner;
  FItems := TPersistentObjectList.Create;
  FMeshObjects := TMeshObjectList.CreateOwned(TOSWBaseMesh(AMeshOwner));   { 0x4FAC98: the owner need not be a mesh }
  FName := AName;
  FVertices := nil;
  FNormals := nil;
  FTexCoords := nil;
  FColors := nil;
  FCount := 0;
end;

destructor TXMeshObjectsData.Destroy;
var
  L: TXMeshObjectsLibrary;
begin
  L := FOwner;
  FOwner := nil;
  if L <> nil then
    L.FItems.Sub_0089E038(Self);
  FItems.Sub_0089E1B4;
  FMeshObjects.Sub_0089E1B4;
  FVertices.Free;
  FNormals.Free;
  FTexCoords.Free;
  FColors.Free;
  inherited Destroy;
end;

procedure TXMeshObjectsData.Sub_0055B730;
begin
  if Self = nil then Exit;
  if Self = G009030BC then Exit;
  Inc(FRefCount);
end;

procedure TXMeshObjectsData.Sub_0055B740;
begin
  if Self = nil then Exit;
  if Self = G009030BC then Exit;
  Dec(FRefCount);
  if FRefCount <> 0 then Exit;
  Destroy;
end;

{ TXMeshObjectsLibrary }

constructor TXMeshObjectsLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FItems.OwnsItems := False;
  FPixelBuffer := TOSWMemoryViewer.Create(nil);
  FPasses := TPersistentObjectList.Create;
end;

destructor TXMeshObjectsLibrary.Destroy;
begin
  Sub_0055B810;
  FItems.Free;
  FPixelBuffer.Free;
  FPasses.Free;
  inherited Destroy;
end;

procedure TXMeshObjectsLibrary.Sub_0055B810;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    TXMeshObjectsData(FItems.Sub_0089DF30(I)).FOwner := nil;
    TXMeshObjectsData(FItems.Sub_0089DF30(I)).Sub_0055B740;
  end;
  FItems.Clear;
end;

function TXMeshObjectsLibrary.Sub_0055B850(const AName: AnsiString): TXMeshObjectsData;
var
  I: Integer;
begin
  I := Sub_0055B8AC(AName);
  if I >= 0 then
    Result := Sub_0055B870(I)
  else
    Result := nil;
end;

function TXMeshObjectsLibrary.Sub_0055B870(Index: Integer): TXMeshObjectsData;
begin
  Result := TXMeshObjectsData(FItems.Sub_0089DF30(Index));
end;

function TXMeshObjectsLibrary.Sub_0055B884(AMeshOwner: TPersistent; const AName: AnsiString): TXMeshObjectsData;
begin
  Result := TXMeshObjectsData.Create(AMeshOwner, Self, AName);
  FItems.Sub_0089DD90(Result);
end;

function TXMeshObjectsLibrary.Sub_0055B8AC(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(TXMeshObjectsData(FItems.Sub_0089DF30(I)).FName, AName) then
    begin
      Result := I;
      Exit;
    end;
end;

function TXMeshObjectsLibrary.Sub_0055B8F4(APass: TObject): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FPasses.Count - 1 do
    if FPasses.Sub_0089DF30(I).ClassType = APass.ClassType then Exit;
  FPasses.Sub_0089DD90(APass);
  Result := True;
end;

procedure TXMeshObjectsLibrary.Sub_0055B948;
begin
  FPasses.Sub_0089E0F0(0);
end;

procedure TXMeshObjectsLibrary.Sub_0055B954(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  { 0x55B954: VMT slot 39 (DoApplyDrawArrays) of every pass }
  for I := 0 to FPasses.Count - 1 do
    TOSWObjectEffect(FPasses.List^[I]).Sub_004CCB60(rci);
end;

procedure TXMeshObjectsLibrary.Sub_0055B988(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  { 0x55B988: VMT slot 40 (DoUnApplyDrawArrays) of every pass }
  for I := 0 to FPasses.Count - 1 do
    TOSWObjectEffect(FPasses.List^[I]).Sub_004CCB64(rci);
end;

initialization
  { 0x55BA00 }
  Dec(G009030B8);
  if G009030B8 = -1 then
    G009030BC := nil;

finalization
  { 0x55B9BC }
  Inc(G009030B8);
  if (G009030B8 = 0) and (G009030BC <> nil) then
    G009030BC.Free;

end.
