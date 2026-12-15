unit typesmd2;

interface

uses OSWVectorTypes;

type
  TMD2VertexIndex = record // @size $24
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
  PMD2VertexIndex = ^TMD2VertexIndex;
  PMD2Vertex = ^TVector3f;
  PMD2Frames = ^PMD2Vertex;

  TMD2Triangle = packed record // @size $0C
    VertexIndex: TVector3s; // @offset $00
    TextureCoordIndex: TVector3s; // @offset $06
  end;
  TMD2TriangleVertex = packed record // @size $04
    V: array[0..2] of Byte; // @offset $00
    LightNormalIndex: Byte; // @offset $03
  end;
  PMD2AliasFrame = ^TMD2AliasFrame;
  TMD2AliasFrame = packed record // @size $2C
    Scale: TVector3f; // @offset $00
    Translate: TVector3f; // @offset $0C
    Name: array[0..15] of Char; // @offset $18
    Vertices: array[0..0] of TMD2TriangleVertex; // @offset $28
  end;
  TMD2Header = packed record // @size $44
    Ident: Integer; // @offset $00
    Version: Integer; // @offset $04
    SkinWidth: Integer; // @offset $08
    SkinHeight: Integer; // @offset $0C
    FrameSize: Integer; // @offset $10
    Num_Skins: Integer; // @offset $14
    Num_Vertices: Integer; // @offset $18
    Num_TextureCoords: Integer; // @offset $1C
    Num_VertexIndices: Integer; // @offset $20
    Num_GLCommands: Integer; // @offset $24
    Num_Frames: Integer; // @offset $28
    Offset_Skins: Integer; // @offset $2C
    Offset_ST: Integer; // @offset $30
    Offset_Tris: Integer; // @offset $34
    Offset_Frames: Integer; // @offset $38
    Offset_GLCommands: Integer; // @offset $3C
    Offset_End: Integer; // @offset $40
  end;

  MD2FrameList = array of PMD2Vertex;
  MD2IndexList = array of TMD2VertexIndex;
  MD2VertexList = array of TVector3f;

implementation

// @unit-initialization $54FB0C
// @unit-finalization $54FADC
initialization
finalization
end.
