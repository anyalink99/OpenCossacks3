unit typesosm;

interface

uses OSWVectorTypes;

type
  TOSMVertexIndex = record // @size $24
    A: Integer; // @offset $00
    B: Integer; // @offset $04
    C: Integer; // @offset $08
    A_S: Single; // @offset $0C
    A_T: Single; // @offset $10
    B_S: Single; // @offset $14
    B_T: Single; // @offset $18
    C_S: Single; // @offset $1C
    C_T: Single; // @offset $20
  end;
  POSMVertexIndex = ^TOSMVertexIndex;
  POSMVertex = ^TVector3f;
  POSMFrames = ^POSMVertex;

  TOSMTriangle = packed record // @size $18
    VertexIndex: TVector3i; // @offset $00
    TexCoordIndex: TVector3i; // @offset $0C
  end;
  TOSMTriangleVertex = packed record // @size $10
    Position: TVector3f; // @offset $00
    Index: Integer; // @offset $0C
  end;
  POSMAliasFrame = ^TOSMAliasFrame;
  TOSMAliasFrame = packed record // @size $20
    Name: array[0..15] of Char; // @offset $00
    Vertices: array[0..0] of TOSMTriangleVertex; // @offset $10
  end;
  TOSMHeader = packed record // @size $44
    Ident: Integer; // @offset $00
    Version: Integer; // @offset $04
    SkinWidth: Integer; // @offset $08
    SkinHeight: Integer; // @offset $0C
    FrameSize: Integer; // @offset $10
    NumSkins: Integer; // @offset $14
    NumVertices: Integer; // @offset $18
    NumTexCoords: Integer; // @offset $1C
    NumTriangles: Integer; // @offset $20
    NumGLCommands: Integer; // @offset $24
    NumFrames: Integer; // @offset $28
    OffsetSkins: Integer; // @offset $2C
    OffsetTexCoords: Integer; // @offset $30
    OffsetTriangles: Integer; // @offset $34
    OffsetFrames: Integer; // @offset $38
    OffsetGLCommands: Integer; // @offset $3C
    OffsetEnd: Integer; // @offset $40
  end;

  OSMFrameList = array of POSMVertex;
  OSMIndexList = array of TOSMVertexIndex;
  OSMVertexList = array of TVector3f;

implementation

// @unit-initialization $55031C
// @unit-finalization $5502EC
initialization
finalization
end.
