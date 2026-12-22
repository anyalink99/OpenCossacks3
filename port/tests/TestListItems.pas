unit TestListItems;
{ Lists whose items the original frees (TPersistentObjectList.Clean, VMT +4C) or only forgets (Clear, VMT +48).
  The port had them exchanged in nine routines: the state machine library, the mods, the packed files, the track point
  presets, the waters, the texture list of a material and the castle generator lost their items; the script's global
  variables, types and constants were freed twice. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestListItems = class(TTestCase)
  published
    procedure TestStateMachineLibrary;                   { 0x56A820 }
    procedure TestModLibrary;                            { 0x893588 }
    procedure TestPakCollection;                         { 0x89CDCC }
    procedure TestTextureList;                           { 0x4EEC28 }
    procedure TestTrackPointPreset;                      { 0x872124 }
    procedure TestTrackPointLibrary;                     { 0x8726C0 }
    procedure TestWaterCollection;                       { 0x8534CC }
    procedure TestCastleGenerator;                       { 0x72B780 }
    procedure TestCastleLists;                           { 0x5E0194, 0x7298B4, 0x729A04, 0x72A018 }
    procedure TestListsOfDestroyedOwners;                { 0x585940, 0x7E6DBC, 0x7E8994, 0x5DEEA0, 0x858E54 }
    procedure TestShaderLibrary;                         { 0x85A7D4 }
    procedure TestImposterBuilderOfAnActorCollection;    { 0x5617B0 }
    procedure TestScriptGlobalsAreFreedOnce;             { 0x707FD4 }
  end;

implementation

uses
  OSWPersistentClasses, OSWMod, OSWPak, OSWTexture, XStateMachineLibrary, XTrackPointPreset, XWater, XCastleGenerator, XCastleScheme,
  XDMScript, XLightShader, XLODActor, XColorTable, XLightPatterns, XWideTable, OSWImposter, OSWSerializer, dsBase;

type
  TItem = class(TObject)
    destructor Destroy; override;
  end;

  TBuilder = class(TOSWStaticImposterBuilder)
    destructor Destroy; override;
  end;

  TGlobal = class(TDSBaseObject)
    destructor Destroy; override;
  end;

var
  Freed: Integer;

destructor TItem.Destroy;
begin
  Inc(Freed);
  inherited Destroy;
end;

destructor TBuilder.Destroy;
begin
  Inc(Freed);
  inherited Destroy;
end;

destructor TGlobal.Destroy;
begin
  Inc(Freed);
  inherited Destroy;
end;

{ three items in the list; the count of the freed ones starts at 0 }
procedure Fill(L: TPersistentObjectList);
var
  I: Integer;
begin
  L.Clear;
  Freed := 0;
  for I := 1 to 3 do
    L.Add(TItem.Create);
end;

procedure TTestListItems.TestStateMachineLibrary;
var
  L: TXStateMachineLibrary;
begin
  L := TXStateMachineLibrary.Create;
  try
    Fill(L.FStateMachines);
    L.FStateMachineArgs.Add(TItem.Create);
    L.Sub_0056A820;
    AssertEquals('machines and arguments freed', 4, Freed);
    AssertEquals(0, L.FStateMachines.Count);
    AssertEquals(0, L.FStateMachineArgs.Count);
  finally
    L.Free;
  end;
  AssertEquals('not freed again', 4, Freed);
end;

procedure TTestListItems.TestModLibrary;
var
  L: TOSWModLibrary;
begin
  L := TOSWModLibrary.Create('oc3-no-such-folder', '');
  try
    Fill(L.FItems);
    L.Sub_00893588;
    AssertEquals(3, Freed);
    AssertEquals(0, L.FItems.Count);
  finally
    L.Free;
  end;
end;

procedure TTestListItems.TestPakCollection;
var
  L: TOSWPakCollection;
begin
  L := TOSWPakCollection.Create;
  Fill(L.FItems);
  L.Free;
  AssertEquals(3, Freed);
end;

procedure TTestListItems.TestTextureList;
var
  L: TOSWShaderTexEx;
begin
  L := TOSWShaderTexEx.Create(nil);
  Fill(L.FItems);
  L.Free;
  AssertEquals(3, Freed);
end;

procedure TTestListItems.TestTrackPointPreset;
var
  L: TXTrackPointPreset;
begin
  L := TXTrackPointPreset.Create;
  try
    Fill(L.FItems);
    L.Sub_00872124;
    AssertEquals(3, Freed);
    AssertEquals(0, L.FItems.Count);
  finally
    L.Free;
  end;
end;

procedure TTestListItems.TestTrackPointLibrary;
var
  L: TXTrackPointLibrary;
begin
  L := TXTrackPointLibrary.Create;
  try
    Fill(L.FItems);
    L.Sub_008726C0;
    AssertEquals(3, Freed);
    AssertEquals(0, L.FItems.Count);
  finally
    L.Free;
  end;
end;

procedure TTestListItems.TestWaterCollection;
var
  L: TXWaterCollection;
begin
  L := TXWaterCollection.Create;
  try
    Fill(L.FItems);
    L.Sub_008534CC;
    AssertEquals(3, Freed);
    AssertEquals(0, L.FItems.Count);
  finally
    L.Free;
  end;
end;

procedure TTestListItems.TestCastleGenerator;
var
  L: TXCastleGenerator;
begin
  L := TXCastleGenerator.Create;
  try
    Fill(L.FTowers);
    L.FDonjons.Add(TItem.Create);
    L.FRoadNodes.Add(TItem.Create);
    L.Sub_0072B780;
    AssertEquals(5, Freed);
    AssertEquals(0, L.FTowers.Count + L.FDonjons.Count + L.FRoadNodes.Count);
  finally
    L.Free;
  end;
end;

procedure TTestListItems.TestCastleLists;
var
  L: TPersistentObjectList;
  Node: TOSWParserStruct;
  Schemes: TXCastleSchemeList;
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    case I of
      0: L := TXCastleSchemeList.Create;
      1: L := TXCastleBlockSet.Create;
      2: L := TXCastleBlockSetList.Create;
    else
      L := TXDonjonColorList.Create;
    end;
    Fill(L);
    L.Free;
    AssertEquals('list ' + IntToStr(I), 3, Freed);
  end;
  Node := TOSWParserStruct.Create(nil);
  Schemes := TXCastleSchemeList.Create;
  try
    Fill(Schemes);
    Schemes.Sub_005E0204(Node);          { load: the old items go }
    AssertEquals('load', 3, Freed);
    AssertEquals(0, Schemes.Count);
  finally
    Schemes.Free;
    Node.Free;
  end;
end;

procedure TTestListItems.TestListsOfDestroyedOwners;
var
  Colors: TXStaticColorTables;
  Lights: TXLightSourceDataList;
  Flares: TXLensFlareDataList;
  Wide: TXWideTableList;
  Uniforms: TXDynamicUniforms;
begin
  Colors := TXStaticColorTables.Create;
  Fill(Colors.FTables);
  Colors.Free;
  AssertEquals('color tables', 3, Freed);
  Lights := TXLightSourceDataList.Create(nil);
  Fill(Lights.FItems);
  Lights.Free;
  AssertEquals('light sources', 3, Freed);
  Flares := TXLensFlareDataList.Create;
  Fill(Flares.FItems);
  Flares.Free;
  AssertEquals('lens flares', 3, Freed);
  Wide := TXWideTableList.Create;
  Fill(Wide.FItems);
  Wide.Free;
  AssertEquals('wide tables', 3, Freed);
  Uniforms := TXDynamicUniforms.Create;
  Fill(Uniforms.FItems);
  Uniforms.Free;
  AssertEquals('uniforms of a game object', 3, Freed);
end;

{ the bytes in use after the library was filled with shaders and freed }
function UsedAfterShaders: PtrUInt;
var
  Root: TOSWParserStruct;
  L: TXCustomShaderLibrary;
  I: Integer;
begin
  Root := TOSWParserStruct.Create(nil);
  try
    for I := 1 to 50 do
      Root.Sub_00895430('shader' + IntToStr(I));
    L := TXCustomShaderLibrary.Create;
    L.Sub_0085A86C(Root);
    if L.Sub_0085A864 <> 50 then
      raise Exception.CreateFmt('%d shaders loaded', [L.Sub_0085A864]);
    L.Free;
  finally
    Root.Free;
  end;
  Result := GetFPCHeapStatus.CurrHeapUsed;
end;

procedure TTestListItems.TestShaderLibrary;
var
  Before, After: PtrUInt;
begin
  UsedAfterShaders;
  Before := UsedAfterShaders;
  After := UsedAfterShaders;
  AssertTrue(Format('bytes left by 50 shaders: %d', [Int64(After) - Int64(Before)]), After <= Before);
end;

procedure TTestListItems.TestImposterBuilderOfAnActorCollection;
var
  L: TXLODActorCollection;
begin
  L := TXLODActorCollection.Create(nil);
  L.FImposterBuilder := TBuilder.Create(nil);
  Freed := 0;
  L.Free;
  AssertEquals(1, Freed);
end;

procedure TTestListItems.TestScriptGlobalsAreFreedOnce;
var
  D: TXDMScript;
begin
  D := Sub_00705944;
  AssertEquals('no globals before', 0, D.F84.Count + D.F88.Count + D.F8C.Count);
  Freed := 0;
  D.F84.Add(TGlobal.Create('OC3TestVariable', [], nil));
  D.F88.Add(TGlobal.Create('OC3TestType', [], nil));
  D.F8C.Add(TGlobal.Create('OC3TestConstant', [], nil));
  D.Sub_00707FD4;                        { a second free of an item reads its overwritten class pointer }
  AssertEquals(3, Freed);
  AssertEquals(0, D.F84.Count + D.F88.Count + D.F8C.Count);
end;

initialization
  RegisterTest(TTestListItems);
end.
