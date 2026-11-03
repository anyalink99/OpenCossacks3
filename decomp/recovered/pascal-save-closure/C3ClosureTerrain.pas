unit C3ClosureTerrain;
{$W-}
interface
uses C3ClosureGlobals,Classes,SysUtils,C3TerrainMesh,C3TerrainArchive;
{ Borrowed native terrain prefix. This class is never a native factory. }
type
 TDefinitionLibraryTail=class
 Gap004:array[0..$3AF]of Byte;Initialized:Boolean;Gap3B5:array[0..$16]of Byte;Counts:array[0..127]of Byte;
 function FindPattern(Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;
 function AddPattern(Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;
 function GetPatternTail(const Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;
 end;
 TArchiveTail=class
 Gap004:array[0..$C3]of Byte;Data:C3TerrainMesh.TTerrainData;Material:Pointer;Base:TMaterialLibraries;Width,Height:Integer;Root:TSceneRoot;WaterHandler:TWaterHandler;Detail:TDetail;
  procedure AttachWaterTail(Value:TWater);
 end;

implementation
function TDefinitionLibraryTail.FindPattern(Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;begin Result:=C3TerrainMesh.TDefinitionLibrary(Self).FindPattern(Name,Variant,Heights);end;
function TDefinitionLibraryTail.AddPattern(Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;begin Result:=C3TerrainMesh.TDefinitionLibrary(Self).AddPattern(Name,Variant,Heights);end;
{$W+}
function TDefinitionLibraryTail.GetPatternTail(const Name:AnsiString;Variant:Byte;const Heights:C3TerrainMesh.TVector4):C3TerrainMesh.TDefinition;
var NameHome:AnsiString absolute Name;VariantHome:Byte absolute Variant;
 Found:C3TerrainMesh.TDefinition;StoreSnapshot:TDefinitionLibraryTail;Index:Integer;
begin
 { Eliminated D7 register-allocation snapshot; keeps the native Self/index lifetimes. }
 StoreSnapshot:=Self;
 Result:=nil;
 Index:=C3TerrainMesh.PatternIndex(Name);
 if Index>=0 then begin
  if Counts[Index]<>0 then begin
   Variant:=Variant mod Counts[Index];
   Found:=FindPattern(Name,Variant,Heights);
   if Found<>nil then Result:=Found else Result:=AddPattern(Name,Variant,Heights);
   if(Result<>nil)and not C3TerrainMesh.VectorEqual(@Result.Shape,@C3ClosureGlobals.EmptyPattern)then
    Inc(Result.UseCount);
  end;
 end;
end;
{$W-}

procedure TArchiveTail.AttachWaterTail(Value:TWater);
begin
 Root.Attach(Value);
 if Value<>nil then begin
  Value.DrawState.Water:=Root.WaterBatches.Add(WaterHandler,0,False,
   WaterHandler.Lifetime,Root.WaterCallback);
  Value.DrawState.Water.Value:=100;
  WaterHandler.Target:=Value.DrawState.Water;
 end;
end;
end.
