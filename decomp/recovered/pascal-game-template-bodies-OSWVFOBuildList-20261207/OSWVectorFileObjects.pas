unit OSWVectorFileObjects;

{ Source revision of GB004FA860 (game-template-bodies-146-20261123): TMeshObject.BuildList (0x4FA860), the routine
  that renders a mesh object, in the real unit OSWVectorFileObjects (RTTI unit name; the OSW fork of GLScene's
  VectorFileObjects) with the unit's classes in their native order and the mesh classes' real field types.

  Classes, in the order of their VMTs (game image 0x4F5844..0x4F7080; the C3 editor has the same list):
  TBaseMeshObject, TSkeletonFrame, TSkeletonFrameList, TSkeletonBoneList, TSkeletonRootBoneList, TSkeletonBone,
  TSkeletonColliderList, TSkeleton, TMeshObject, TMeshObjectList, TMeshMorphTarget, TMeshMorphTargetList,
  TMorphableMeshObject, TSkinnedMeshObject, TFaceGroup, TFGVertexIndexList, TFGVertexNormalTexIndexList,
  TFGIndexTexCoordList, TFaceGroups, TVectorFile, TOSWBaseMesh, TVectorFileFormat, TVectorFileFormatsList,
  EInvalidVectorFile. Eight more classes of the unit are not linked by the game or the C3 editor and are declared
  from the sibling builds of the same unit (owner decisions Q-ANONE-1 / Q-ANONL-2: unlinked classes kept for the
  numbering), each with its VMT in the Real Warfare editor (C:/games/Real Warfare/editor.exe; the Real Warfare
  engine and the XIII Century editor list the same classes in the same order): TSkeletonCollider 0x524250 (between
  TSkeletonBone and TSkeletonColliderList), TSkeletonMeshObject 0x524B04 (after TSkinnedMeshObject), TOSWFreeForm
  0x5253C8, TActorAnimation 0x52570C, TActorAnimations 0x525860, TOSWBaseAnimationControler 0x525928,
  TOSWAnimationControler 0x525A4C and TOSWActor 0x525C80 (after TOSWBaseMesh). Every class except the ones BuildList
  reads is a member-less type stub with its native parent (owner decision Q-META6-1 A).

  Layouts (BuildList reads them):
  * TBaseMeshObject / TMeshObject: the accepted mesh-geometry layer's layout (decomp/recovered/pascal-mesh-geometry,
    contract-checked 48-byte base mesh and 96-byte mesh; its 56 installed bodies read these fields): FName +08,
    FVertices +0C, FNormals +10, FVisible +14, the cached bounds FMin +18 / FMax +24; FOwner +30, FTexCoords +34,
    FLightMapTexCoords +38, FColors +3C, FFaceGroups +40, FMode +44, FRenderingOptions +45, FArraysDeclared +46,
    FLightMapArrayEnabled +47, FLastLightMapIndex +48, the extra texture-coordinate lists +4C, the two UV channel
    indices +50/+54 and the mapping cache +58 (the field after it, +5C, is outside this description). Names of
    GLScene 2004 (pascal-fast-script-98ac/GLVectorFileObjects.pas) where it has the field, otherwise the accepted
    layer's names.
  * TFaceGroup: the round-353 revision's fields (FOwner +08, FMaterialName +0C, FMaterialCache +10, FLightMapIndex +14,
    FRenderGroupID +18; the material cache with its nearest declarable ancestor, owner decision B2) and its virtual
    slots after TPersistentObject's +0C..+3C (OSWPersistentClasses): +40 GLScene's CreateOwned (0x5060A0, the same entry
    in all four face group VMTs; the loaders call it as a constructor with the class, dl = 1 and the mesh's face group
    list, e.g. TOSWOSSVectorFile.LoadFromStream at 0x5581D6) as a placeholder bound to the native body (owner decision
    V2), +44 GLScene's BuildList (abstract in
    TFaceGroup's VMT, overridden by its three descendants), which TMeshObject.BuildList calls through +44.
  * TFaceGroups: GLScene's owner list; GetFaceGroup is the boundary dep_00509074.
  The render context, the state cache and the library material are borrowed views of other units (companion
  GB004FA860, see there why the render context stays a view).

  Anonymous TypeInfo (DCC32 numbering: one number per class declaration, one for the implementation section, then
  the routine locals in source order): the 32 classes `.1`-`.32`, the implementation section `.33`, the unexplained
  ordinal `.34` (Gap below) and BuildList's local `array of Boolean` `.35` with unit name OSWVectorFileObjects: the
  native record 0x4FA834 (name '.53', DCC32 writes the digits reversed). GLScene 2004's unit with the same local added
  numbers it `.34` (lab oracle: 32 classes and the implementation section, no other anonymous type before it).

  BuildList is GLScene's TMeshObject.BuildList of the later GLScene versions (the extra texture-coordinate lists and
  their per-list flags gotTexCoordsEx, the multitexture entry point, the reset of the mapping cache), on the fork's
  fields; the GL calls are the boundaries of companion GC004FA860 (round 146's). }

{$G+}

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWApplicationFileIO, OSWScene,
  GB004FA860, GC004FA860;

type
  TMeshObjectList = class;
  TFaceGroups = class;

  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);

  TBaseMeshObject = class(TPersistentObject)
  private
    FName: String;
    FVertices: TAffineVectorList;
    FNormals: TAffineVectorList;
    FVisible: Boolean;
    FMin, FMax: TAffineVector;
  end;

  TSkeletonFrame = class(TPersistentObject)
  end;

  TSkeletonFrameList = class(TPersistentObjectList)
  end;

  TSkeletonBoneList = class(TPersistentObjectList)
  end;

  TSkeletonRootBoneList = class(TSkeletonBoneList)
  end;

  TSkeletonBone = class(TSkeletonBoneList)
  end;

  TSkeletonCollider = class(TPersistentObject)
  end;

  TSkeletonColliderList = class(TPersistentObjectList)
  end;

  TSkeleton = class(TPersistentObject)
  end;

  TMeshObjectRenderingOption = (moroGroupByMaterial);
  TMeshObjectRenderingOptions = set of TMeshObjectRenderingOption;

  TMeshObject = class(TBaseMeshObject)
  private
    FOwner: TMeshObjectList;
    FTexCoords: TAffineVectorList;
    FLightMapTexCoords: TTexPointList;
    FColors: TVectorList;
    FFaceGroups: TFaceGroups;
    FMode: TMeshObjectMode;
    FRenderingOptions: TMeshObjectRenderingOptions;
    FArraysDeclared: Boolean;
    FLightMapArrayEnabled: Boolean;
    FLastLightMapIndex: Integer;
    FExtraTexCoords: TList;
    FPrimaryUV, FSecondaryUV: Integer;
    FCachedFrame: Integer;
  public
    function dep_004F9398(Index: Integer): TAffineVectorList;          { the extra texture-coordinate list Index }
    procedure dep_004FA3E4(var mrci: TRCI; EvenIfAlreadyDeclared: Boolean); { DeclareArraysToOpenGL }
    procedure dep_004FA650(var mrci: TRCI);                            { DisableOpenGLArrays }
    { virtual in the native class (TMeshObject's VMT +6C); the slots before it are outside this description }
    procedure BuildList(var mrci: TRCI); virtual;
  end;

  TMeshObjectList = class(TPersistentObjectList)
  end;

  TMeshMorphTarget = class(TBaseMeshObject)
  end;

  TMeshMorphTargetList = class(TPersistentObjectList)
  end;

  TMorphableMeshObject = class(TMeshObject)
  end;

  TSkinnedMeshObject = class(TMeshObject)
  end;

  TSkeletonMeshObject = class(TMorphableMeshObject)
  end;

  TFaceGroup = class(TPersistentObject)
  private
    FOwner: TFaceGroups;
    FMaterialName: String;
    FMaterialCache: TCollectionItem;
    FLightMapIndex: Integer;
    FRenderGroupID: Integer;
  public
    constructor dep_005060A0(AOwner: TFaceGroups); virtual;            { CreateOwned }
    procedure BuildList(var mrci: TRCI); virtual; abstract;
  end;

  TFGVertexIndexList = class(TFaceGroup)
  end;

  TFGVertexNormalTexIndexList = class(TFGVertexIndexList)
  end;

  TFGIndexTexCoordList = class(TFGVertexIndexList)
  end;

  TFaceGroups = class(TPersistentObjectList)
  public
    function dep_00509074(Index: Integer): TFaceGroup;                 { GetFaceGroup }
    property Items[Index: Integer]: TFaceGroup read dep_00509074; default;
  end;

  TVectorFile = class(TDataFile)
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  end;

  TOSWFreeForm = class(TOSWBaseMesh)
  end;

  TActorAnimation = class(TCollectionItem)
  end;

  TActorAnimations = class(TCollection)
  end;

  TOSWBaseAnimationControler = class(TComponent)
  end;

  TOSWAnimationControler = class(TOSWBaseAnimationControler)
  end;

  TOSWActor = class(TOSWBaseMesh)
  end;

  TVectorFileFormat = class(TObject)
  end;

  TVectorFileFormatsList = class(TPersistentObjectList)
  end;

  EInvalidVectorFile = class(Exception);

var
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. (Its position before BuildList's local is not
    known; GLScene 2004 has no such entity, and the Real Warfare and XIII Century builds number BuildList's local
    `.35` as well.) }
  Gap: record end;

implementation

var
  dep_008F5C8C: Integer;   { GLScene's vNextRenderGroupID }

constructor TFaceGroup.dep_005060A0(AOwner: TFaceGroups); begin end;
function TFaceGroups.dep_00509074(Index: Integer): TFaceGroup; begin Result := nil; end;
function TMeshObject.dep_004F9398(Index: Integer): TAffineVectorList; begin Result := nil; end;
procedure TMeshObject.dep_004FA3E4(var mrci: TRCI; EvenIfAlreadyDeclared: Boolean); begin end;
procedure TMeshObject.dep_004FA650(var mrci: TRCI); begin end;

procedure TMeshObject.BuildList(var mrci: TRCI);
var
  i, j, groupID, nbGroups: Integer;
  gotNormals, gotTexCoords, gotColor: Boolean;
  gotTexCoordsEx: array of Boolean;
  libMat: TLibMat;
  fg: TFaceGroup;
begin
  FArraysDeclared := False;
  FCachedFrame := 0;
  gotColor := (FVertices.Count = FColors.Count);
  case FMode of
    momTriangles, momTriangleStrip:
      if FVertices.Count > 0 then begin
        dep_004FA3E4(mrci, False);
        gotNormals := (FVertices.Count = FNormals.Count);
        gotTexCoords := (FVertices.Count = FTexCoords.Count);
        SetLength(gotTexCoordsEx, FExtraTexCoords.Count);
        for i := 0 to FExtraTexCoords.Count - 1 do
          gotTexCoordsEx[i] := (dep_004F9398(i).Count > 0) and dep_00901B35;
        if FMode = momTriangles then dep_004AFC6C(4) else dep_004AFC6C(5);
        for i := 0 to FVertices.Count - 1 do begin
          if gotNormals then dep_004AFD94(@FNormals.List[i]);
          if gotColor then dep_004AFCA4(@FColors.List[i]);
          if FExtraTexCoords.Count > 0 then begin
            if gotTexCoordsEx[0] then dep_009021C4($84C0, @dep_004F9398(0).List[i])
            else if gotTexCoords then dep_00902E0C(@FTexCoords.List[i]);
            for j := 1 to FExtraTexCoords.Count - 1 do
              if gotTexCoordsEx[j] then dep_009021C4($84C0 + j, @dep_004F9398(j).List[i]);
          end else if gotTexCoords then dep_00902E0C(@FTexCoords.List[i]);
          dep_004AFE9C(@FVertices.List[i]);
        end;
        dep_004AFCD4;
      end;
    momFaceGroups:
      if Assigned(mrci.materialLibrary) then begin
        if moroGroupByMaterial in FRenderingOptions then begin
          groupID := dep_008F5C8C;
          Inc(dep_008F5C8C);
          for i := 0 to FFaceGroups.Count - 1 do begin
            if FFaceGroups[i].FRenderGroupID <> groupID then begin
              libMat := TLibMat(FFaceGroups[i].FMaterialCache);
              if Assigned(libMat) then libMat.dep_004F00DC(mrci);
              repeat
                for j := i to FFaceGroups.Count - 1 do with FFaceGroups[j] do
                  if (FRenderGroupID <> groupID) and (FMaterialCache = libMat) then begin
                    FRenderGroupID := groupID;
                    BuildList(mrci);
                  end;
              until (not Assigned(libMat)) or (not libMat.dep_004F025C(mrci));
            end;
          end;
        end else begin
          i := 0;
          nbGroups := FFaceGroups.Count;
          while i < nbGroups do begin
            libMat := TLibMat(FFaceGroups[i].FMaterialCache);
            if Assigned(libMat) then begin
              libMat.dep_004F00DC(mrci);
              repeat
                j := i;
                while j < nbGroups do begin
                  fg := FFaceGroups[j];
                  if fg.FMaterialCache <> libMat then Break;
                  fg.BuildList(mrci);
                  Inc(j);
                end;
              until not libMat.dep_004F025C(mrci);
              i := j;
            end else begin
              FFaceGroups[i].BuildList(mrci);
              Inc(i);
            end;
          end;
        end;
        if stCullFace in mrci.GLStates.States then begin
          if not mrci.bufferFaceCull then mrci.GLStates.dep_0088F148(stCullFace);
        end else begin
          if mrci.bufferFaceCull then mrci.GLStates.dep_0088F0F0(stCullFace);
        end;
      end else
        for i := 0 to FFaceGroups.Count - 1 do
          FFaceGroups[i].BuildList(mrci);
  end;
  dep_004FA650(mrci);
end;

end.
