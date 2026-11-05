unit C3MorphFrames;
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3MD2MeshABI;
type
 TMeshMorphTargetList=class;
 TMeshMorphTarget=class(TMD2BaseMesh)
 public
  FOwner:TMeshMorphTargetList;
  constructor CreateOwned(AOwner:TMeshMorphTargetList);
  destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
 end;
 TMeshMorphTargetList=class(TPersistentObjectList)
 public
  FOwner:TPersistent;
  constructor CreateOwned(AOwner:TPersistent);
  destructor Destroy;override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Translate(const Delta:TAffineVector);
  procedure Clear;override;
  function GetMeshMorphTarget(Index:Integer):TMeshMorphTarget;
  property Items[Index:Integer]:TMeshMorphTarget read GetMeshMorphTarget;default;
 end;
 TMorphableMeshObject=class(TMD2Mesh)
 public
  FMorphTargets:TMeshMorphTargetList;
  constructor Create;override;
  destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Clear;override;
  procedure Translate(const Delta:TAffineVector);override;
  procedure MorphTo(morphTargetIndex:Integer);
  procedure Lerp(morphTargetIndex1,morphTargetIndex2:Integer;lerpFactor:Single);
  property MorphTargets:TMeshMorphTargetList read FMorphTargets;
 end;
implementation
constructor TMeshMorphTarget.CreateOwned(AOwner : TMeshMorphTargetList);
begin
   FOwner:=AOwner;
   Create;
   if Assigned(FOwner) then
      FOwner.Add(Self);
end;

// Destroy
//
destructor TMeshMorphTarget.Destroy;
begin
   if Assigned(FOwner) then
      FOwner.Remove(Self);
   inherited;
end;

// WriteToFiler
//
procedure TMeshMorphTarget.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);  // Archive Version 0
      //nothing
   end;
end;

// ReadFromFiler
//
procedure TMeshMorphTarget.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      //nothing
   end else RaiseFilerException(archiveVersion);
end;

// ------------------
// ------------------ TMeshMorphTargetList ------------------
// ------------------

// CreateOwned
//
constructor TMeshMorphTargetList.CreateOwned(AOwner : TPersistent);
begin
   FOwner:=AOwner;
   Create;
end;

// Destroy
//
destructor TMeshMorphTargetList.Destroy;
begin
   Clear;
   inherited;
end;

// ReadFromFiler
//
procedure TMeshMorphTargetList.ReadFromFiler(reader : TVirtualReader);
var
   i : Integer;
begin
   inherited;
   for i:=0 to Count-1 do Items[i].FOwner:=Self;
end;

// Translate
//
procedure TMeshMorphTargetList.Translate(const delta : TAffineVector);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      Items[i].Translate(delta);
end;

// Clear
//
procedure TMeshMorphTargetList.Clear;
var
   i : Integer;
begin
   for i:=0 to Count-1 do with Items[i] do begin
      FOwner:=nil;
      Free;
   end;
   inherited;
end;

// GetMeshMorphTarget
//
function TMeshMorphTargetList.GetMeshMorphTarget(Index: Integer): TMeshMorphTarget;
begin
   Result:=TMeshMorphTarget(List^[Index]);
end;

// ------------------
// ------------------ TMorphableMeshObject ------------------
// ------------------

// Create
//
constructor TMorphableMeshObject.Create;
begin
   inherited;
   FMorphTargets:=TMeshMorphTargetList.CreateOwned(Self);
end;

// Destroy
//
destructor TMorphableMeshObject.Destroy;
begin
   FMorphTargets.Free;
   inherited;
end;

// WriteToFiler
//
procedure TMorphableMeshObject.WriteToFiler(writer : TVirtualWriter);
begin
   inherited WriteToFiler(writer);
   with writer do begin
      WriteInteger(0);  // Archive Version 0
      FMorphTargets.WriteToFiler(writer);
   end;
end;

// ReadFromFiler
//
procedure TMorphableMeshObject.ReadFromFiler(reader : TVirtualReader);
var
   archiveVersion : Integer;
begin
   inherited ReadFromFiler(reader);
   archiveVersion:=reader.ReadInteger;
   if archiveVersion=0 then with reader do begin
      FMorphTargets.ReadFromFiler(reader);
   end else RaiseFilerException(archiveVersion);
end;

// Clear;
//
procedure TMorphableMeshObject.Clear;
begin
   inherited;
   FMorphTargets.Clear;
end;

// Translate
//
procedure TMorphableMeshObject.Translate(const delta : TAffineVector);
begin
   inherited;
   MorphTargets.Translate(delta);
end;

// MorphTo
//
procedure TMorphableMeshObject.MorphTo(morphTargetIndex : Integer);
begin
   if (morphTargetIndex=0) and (MorphTargets.Count=0) then Exit;
   Assert(Cardinal(morphTargetIndex)<Cardinal(MorphTargets.Count));
   with MorphTargets[morphTargetIndex] do begin
      if Vertices.Count>0 then
         Self.Vertices.Assign(Vertices);
      if Normals.Count>0 then
         Self.Normals.Assign(Normals);
   end;
end;

// Lerp
//
{ Explicit uninstalled boundary. Engine entry004FB88C remains native.
  Failed compiler-equivalence prototypes are retained only in ignored storage. }
procedure TMorphableMeshObject.Lerp(morphTargetIndex1, morphTargetIndex2 : Integer;
                                    lerpFactor : Single);
begin
 raise Exception.Create('Native morph interpolation boundary004FB88C');
end;
end.
