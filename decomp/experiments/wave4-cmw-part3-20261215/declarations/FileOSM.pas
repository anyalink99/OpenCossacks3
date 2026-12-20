unit FileOSM;

interface

type
  TFileOSM = class(TObject)
  public
    FrameCount: Integer;                         { $04 }
    VertexCount: Integer;                        { $08 }
    TriangleCount: Integer;                      { $0C }
    FField0477: Pointer;                         { $10 }
    FAllocated: Integer;                         { $14 }
    Colors: TObject;                             { $18 TVectorList }
    Frames: Pointer;                             { $1C POSMFrames }
    Triangles: Pointer;                          { $20 POSMVertexIndex }
  end;

implementation

end.
