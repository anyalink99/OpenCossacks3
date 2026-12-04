unit OSWVectorFileObjects;

{ TFGVertexIndexList.TriangleCount (0x506734) in the real unit OSWVectorFileObjects (RTTI unit name), the OSW fork of
  GLScene's VectorFileObjects. The text is GLScene's TFGVertexIndexList.TriangleCount with the fgmmQuads branch of the
  later GLScene versions (two triangles per four indices); the native jump table (0x506747, five entries) maps the
  mesh modes in GLScene's order: Triangles/FlatTriangles -> Count div 3, TriangleStrip/TriangleFan -> Count - 2 (not
  below 0), Quads -> Count div 2, anything else 0. The assertion of the else branch is compiled out ($C-).

  Layout (GLScene names and field order, native evidence): TFaceGroup (VMT 0x4F65F4, InstanceSize $1C, parent
  TPersistentObject) holds FOwner 08, FMaterialName 0C, FMaterialCache 10, FLightMapIndex 14 and FRenderGroupID 18;
  TFGVertexIndexList (VMT 0x4F6708, InstanceSize $24) adds FVertexIndices 1C and FMode 20 (this body reads both).
  TriangleCount is a virtual method in the fork (slot $4C: _AbstractError in TFaceGroup's VMT, 0x506734 in
  TFGVertexIndexList's and both descendants'), where GLScene declares it dynamic. The material cache is the fork's
  TOSWLibMaterial (unit OSWTexture, a TCollectionItem), declared with that nearest declarable ancestor (owner
  decision B2). TFaceGroups is GLScene's owner list (RTTI: parent TPersistentObjectList, unit OSWVectorFileObjects).
  The face groups' other methods are outside this description.

  Source absorption v1 (owner decision Q-EXECC-1, 2026-12-04): this body contains the accepted fragment row
  GB0050675B.TX.sub_0050675B (round 168, 0x50675B, 15 bytes: the Triangles/FlatTriangles branch written with gap-array
  views), which it absorbs. }

interface

uses
  Classes, OSWPersistentClasses, OSWVectorLists;

type
  TFaceGroups = class;

  TFaceGroup = class(TPersistentObject)
  private
    FOwner: TFaceGroups;
    FMaterialName: String;
    FMaterialCache: TCollectionItem;
    FLightMapIndex: Integer;
    FRenderGroupID: Integer;
  public
    function TriangleCount: Integer; virtual; abstract;
    property Owner: TFaceGroups read FOwner write FOwner;
    property MaterialName: String read FMaterialName write FMaterialName;
    property LightMapIndex: Integer read FLightMapIndex write FLightMapIndex;
  end;

  TFaceGroupMeshMode = (fgmmTriangles, fgmmTriangleStrip, fgmmFlatTriangles,
                        fgmmTriangleFan, fgmmQuads);

  TFGVertexIndexList = class(TFaceGroup)
  private
    FVertexIndices: TIntegerList;
    FMode: TFaceGroupMeshMode;
  public
    function TriangleCount: Integer; override;
    property Mode: TFaceGroupMeshMode read FMode write FMode;
    property VertexIndices: TIntegerList read FVertexIndices;
  end;

  TFaceGroups = class(TPersistentObjectList);

implementation

function TFGVertexIndexList.TriangleCount: Integer;
begin
  case Mode of
    fgmmTriangles, fgmmFlatTriangles:
      Result := VertexIndices.Count div 3;
    fgmmTriangleFan, fgmmTriangleStrip:
    begin
      Result := VertexIndices.Count - 2;
      if Result < 0 then
        Result := 0;
    end;
    fgmmQuads:
      Result := VertexIndices.Count div 2;
  else
    Result := 0;
    Assert(False);
  end;
end;

end.
