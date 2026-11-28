unit GB004F2FDC;
interface
type
TOS = set of 0..7;
TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);
TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);
TGLStates = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TOS;
  Pad1: array[0..$150-$8D-1] of Byte;
  F150: Integer;
  F154: Integer;
  procedure dep_0088EF90(S: Byte);
  procedure dep_0088F0E0(S: Byte; B: Boolean);
  procedure dep_0088FC8C(A, B: Integer);
  procedure dep_0088F7BC;
end;
TRenderContextInfo = record
  Pad0: array[0..$63] of Byte;
  GLStates: TGLStates;
end;
TVertexList = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  Count: Integer;
  procedure dep_004F2CC0;
  procedure dep_004F2CF4;
  function dep_004F2C20: Pointer;
  function dep_004F2C18: Pointer;
  function dep_004F2C0C: Pointer;
  function dep_004F2C14: Pointer;
end;
TP = class(TObject)
  procedure BuildList(var rci: TRenderContextInfo); virtual;
end;
TGLMesh = class(TP)
  Pad0: array[0..$3C-5] of Byte;
  ObjectStyle: TOS;
  Pad1: array[0..$A8-$3D-1] of Byte;
  FVertices: TVertexList;
  FMode: TMeshMode;
  FVertexMode: TVertexMode;
  procedure BuildList(var rci: TRenderContextInfo); override;
end;
procedure dep_004AFD1C(format: Cardinal; stride: Integer; const pointer: Pointer); stdcall;
procedure dep_004AFB74(mode: Cardinal; first: Integer; count: Integer); stdcall;
implementation
procedure dep_004AFD1C(format: Cardinal; stride: Integer; const pointer: Pointer); begin end;
procedure dep_004AFB74(mode: Cardinal; first: Integer; count: Integer); begin end;
procedure TGLStates.dep_0088EF90(S: Byte); begin end;
procedure TGLStates.dep_0088F0E0(S: Byte; B: Boolean); begin end;
procedure TGLStates.dep_0088FC8C(A, B: Integer); begin end;
procedure TGLStates.dep_0088F7BC; begin end;
procedure TVertexList.dep_004F2CC0; begin end;
procedure TVertexList.dep_004F2CF4; begin end;
function TVertexList.dep_004F2C20: Pointer; begin Result := nil; end;
function TVertexList.dep_004F2C18: Pointer; begin Result := nil; end;
function TVertexList.dep_004F2C0C: Pointer; begin Result := nil; end;
function TVertexList.dep_004F2C14: Pointer; begin Result := nil; end;
procedure TP.BuildList(var rci: TRenderContextInfo); begin end;
procedure TGLMesh.BuildList(var rci: TRenderContextInfo);
var
  VertexCount: Integer;
  CMFace, CMMode: Integer;
  CMOn: Boolean;
begin
  inherited;
  if 0 in ObjectStyle then
    FVertices.dep_004F2CC0;
  case FVertexMode of
    vmV: dep_004AFD1C($2A21, $30, FVertices.dep_004F2C20);
    vmVN: dep_004AFD1C($2A25, $30, FVertices.dep_004F2C18);
    vmVNC: dep_004AFD1C($2A26, $30, FVertices.dep_004F2C0C);
    vmVNCT, vmVNT: dep_004AFD1C($2A2C, 0, FVertices.dep_004F2C14);
    vmVT: dep_004AFD1C($2A27, 0, FVertices.dep_004F2C14);
  end;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    CMFace := rci.GLStates.F150;
    CMMode := rci.GLStates.F154;
    CMOn := 3 in rci.GLStates.F8C;
    rci.GLStates.dep_0088EF90(3);
    rci.GLStates.dep_0088FC8C($408, $1602);
    rci.GLStates.dep_0088F7BC;
  end;
  VertexCount := FVertices.Count;
  case FMode of
    mmTriangleStrip: dep_004AFB74(5, 0, VertexCount);
    mmTriangleFan: dep_004AFB74(6, 0, VertexCount);
    mmTriangles: dep_004AFB74(4, 0, VertexCount);
    mmQuadStrip: dep_004AFB74(8, 0, VertexCount);
    mmQuads: dep_004AFB74(7, 0, VertexCount);
    mmPolygon: dep_004AFB74(9, 0, VertexCount);
  end;
  if FVertexMode in [vmVNC, vmVNCT] then
  begin
    rci.GLStates.dep_0088F0E0(3, CMOn);
    rci.GLStates.dep_0088FC8C(CMFace, CMMode);
    rci.GLStates.dep_0088F7BC;
  end;
  if 0 in ObjectStyle then
    FVertices.dep_004F2CF4;
end;
end.
