unit OSWFileMD2;
{$I oc3.inc}

{ The MD2 vector file format (native unit OSWFileMD2, code 0x550058..0x5502B4): loads the frames of an MD2 model as
  morph targets of one face-group mesh. The game does not register this format at initialization. Ported from the
  disassembly of decomp/game-g/cossacks.exe. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWVectorLists, OSWApplicationFileIO, OSWVectorFileObjects;

type
  { adds no fields to TVectorFile }
  TOSWMD2VectorFile = class(TVectorFile)
  public
    class function Capabilities: TDataFileCapabilities; override;     { 0x550058 }
    procedure LoadFromStream(Stream: TStream); override;               { 0x550064 }
  end;

implementation

uses FileMD2;

{ 0x550058: the constant byte 1 }
class function TOSWMD2VectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;

{ 0x550064: the file is read before the try block, as in the original }
procedure TOSWMD2VectorFile.LoadFromStream(Stream: TStream);
var
  MD2File: TFileMD2;
  M: TMorphableMeshObject;
  G: TFGIndexTexCoordList;
  F: TMeshMorphTarget;
  I, J: Integer;
begin
  MD2File := TFileMD2.Create;
  MD2File.Sub_0054FBEC(Stream);
  try
    M := TMorphableMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
    M.FMode := momFaceGroups;
    G := TFGIndexTexCoordList.CreateOwned(M.FFaceGroups);
    G.FMaterialName := '';
    G.FVertexIndices.SetCapacity(MD2File.FiTriangles * 3);
    G.FTexCoords.SetCapacity(MD2File.FiTriangles * 3);
    for I := 0 to MD2File.FiTriangles - 1 do
      with MD2File.m_index_list^[I] do
      begin
        G.Sub_00508954(A, A_S, -A_T);
        G.Sub_00508954(B, B_S, -B_T);
        G.Sub_00508954(C, C_S, -C_T);
      end;
    for I := 0 to MD2File.FiFrames - 1 do
    begin
      F := TMeshMorphTarget.CreateOwned(M.FMorphTargets);
      F.FName := IntToStr(I);
      F.FVertices.SetCapacity(MD2File.FiVertices);
      for J := 0 to MD2File.FiVertices - 1 do
        F.FVertices.Sub_004A9C10(MD2File.m_frame_list^[I]^[J]);
      F.Sub_004F75BC(G.FVertexIndices, momTriangles, nil);
    end;
    if M.FMorphTargets.Count > 0 then
      M.Sub_004FB848(0);
  finally
    MD2File.Free;
  end;
end;

end.
