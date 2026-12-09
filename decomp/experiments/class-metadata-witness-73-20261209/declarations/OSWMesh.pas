unit OSWMesh;

{ Classes of the native unit OSWMesh declared by the eightieth class witness route
  (class-metadata-witness-80, FREE20, wave 14).
  The mesh scene object of the OSW engine (GLScene GLMesh fork).
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes, OSWVectorTypes, OSWMisc, OSWScene;

type

  { Eightieth route (FREE20): the mesh scene object (GLScene TGLMesh): vertex list, published Mode / VertexMode,
    cached dimensions. }
  TOSWMesh = class(TOSWSceneObject)
  private
    FVertices: TOSWUpdateAbleObject;             { A8 TVertexList; identifier not evidenced; role from code }
    FMode: TMeshMode;                            { AC }
    FVertexMode: TVertexMode;                    { AD }
    FAxisAlignedDimensions: TAffineVector;       { B0; identifier not evidenced; role from code }
    FUnknownBC: Integer;                         { BC: no access in any build; type not evidenced; owner decision 2026-12-07 }
    procedure dep_004F31C0(Value: TMeshMode);
    procedure dep_004F31D8(Value: TVertexMode);
  published
    property Mode: TMeshMode read FMode write dep_004F31C0;
    property VertexMode: TVertexMode read FVertexMode write dep_004F31D8 default vmVNCT;
  end;

implementation

procedure TOSWMesh.dep_004F31C0(Value: TMeshMode); begin end;
procedure TOSWMesh.dep_004F31D8(Value: TVertexMode); begin end;

end.
