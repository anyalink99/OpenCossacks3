//
// This unit is part of the GLScene Project, http://glscene.org
//
{: FileMD2<p>

	MD2 file loader<p>

	<b>Historique : </b><font size=-1><ul>
      <li>25/08/03 - Php - Added FreeLists & degibbered LoadFromStream
      <li>21/07/00 - Egg - Added frame names (Roger Cao/Carlos A. Rivero)
      <li>07/06/00 - Egg - Added Header, reduced dependencies,
                           LoadFromFile replaced with LoadFromStream,
                           some cleanup & optimizations
	</ul></font>
}
unit C3MD2Reader;

interface

{$C-}{$R-}

uses Classes,C3MD2Types;

type
  // TFileMD2
  //
  TFileMD2 = class
  private
    FiFrames: longint;
    FiVertices: longint;
    FiTriangles: longint;
  public
    BufferOwner:Pointer;
    m_index_list: PMD2VertexIndex;
    m_frame_list: PMD2Frames;

    procedure FreeLists;
    constructor Create; virtual;
    destructor Destroy; override;
    procedure LoadFromStream(aStream : TStream);
    property iFrames: longInt read FiFrames;
    property iVertices: longInt read FiVertices;
    property iTriangles: longInt read FiTriangles;
  end;

// ------------------------------------------------------------------
// ------------------------------------------------------------------
// ------------------------------------------------------------------
implementation
// ------------------------------------------------------------------
// ------------------------------------------------------------------
// ------------------------------------------------------------------

uses SysUtils,C3MeshNative;

// ------------------
// ------------------ TFileMD2 ------------------
// ------------------

// Create
//
constructor TFileMD2.Create;
begin
  m_index_list := nil;
  m_frame_list := nil;
  FiFrames := 0;
  FiVertices := 0;
  FiTriangles := 0;

end;

// Destroy
//
destructor TFileMD2.Destroy;
begin
  FreeLists;

  inherited;
end;

procedure TFileMD2.FreeLists;
begin
 if Assigned(BufferOwner)then begin FreeMem(BufferOwner);BufferOwner:=nil;end;
end;

// LoadFromStream
//
procedure TFileMD2.LoadFromStream(aStream : TStream);
var
  Header: TMD2Header;
  Triangle: TMD2Triangle;
  Skins: array[0..MAX_MD2_SKINS - 1, 0..63] of char;
  Buffer: array[0..262144] of byte;
  TextureCoords: array[0..MAX_MD2_VERTICES - 1] of TVector2s;
  I: integer;
  J: integer;
  Frame: PMD2AliasFrame;
  FrameName : String;
  IndexBytes,FrameBytes,VertexBytes:Integer;

begin
  FreeLists;
  // read the modelinfo
  aStream.Read(Header, SizeOf(Header));
  FiFrames := Header.Num_Frames;
  FiVertices := Header.Num_Vertices;
  FiTriangles := Header.Num_VertexIndices;
  IndexBytes:=SizeOf(TMD2VertexIndex)*Header.Num_VertexIndices;
  FrameBytes:=SizeOf(TMD2Frames)*Header.Num_Frames;
  VertexBytes:=SizeOf(TAffineVector)*Header.Num_Vertices;
  GetMem(BufferOwner,IndexBytes+FrameBytes+VertexBytes*Header.Num_Frames);
  m_index_list:=BufferOwner;
  m_frame_list:=Pointer(Integer(BufferOwner)+IndexBytes);
  for I:=0 to Header.Num_Frames-1 do
    FrameList(m_frame_list)[I]:=Pointer(Integer(BufferOwner)+IndexBytes+FrameBytes+I*VertexBytes);
  // get the skins...
  aStream.Read(Skins, Header.Num_Skins * MAX_MD2_SKINNAME);
  // ...and the texcoords
  aStream.Read(TextureCoords, Header.Num_TextureCoords * SizeOf(TVector2s));
  for I := 0 to Header.Num_VertexIndices - 1 do begin
    aStream.Read(Triangle, SizeOf(TMD2Triangle));
    with IndexList(m_index_list)[I] do begin
      A := Triangle.VertexIndex[2];
      B := Triangle.VertexIndex[1];
      C := Triangle.VertexIndex[0];
      A_S := TextureCoords[Triangle.TextureCoordIndex[2]][0] / Header.SkinWidth;
      A_T := TextureCoords[Triangle.TextureCoordIndex[2]][1] / Header.SkinHeight;
      B_S := TextureCoords[Triangle.TextureCoordIndex[1]][0] / Header.SkinWidth;
      B_T := TextureCoords[Triangle.TextureCoordIndex[1]][1] / Header.SkinHeight;
      C_S := TextureCoords[Triangle.TextureCoordIndex[0]][0] / Header.SkinWidth;
      C_T := TextureCoords[Triangle.TextureCoordIndex[0]][1] / Header.SkinHeight;
    end;
  end;
  for I := 0 to Header.Num_Frames - 1 do begin
    Frame := PMD2AliasFrame(@Buffer);
    // read animation / frame info
    aStream.Read(Frame^, Header.FrameSize);
    FrameName := Trim(Frame^.Name);
    if Copy(FrameName, Length(FrameName) - 1, 1)[1] in ['0'..'9'] then
      FrameName := Copy(FrameName, 1, Length(FrameName) - 2)
    else
      FrameName := Copy(FrameName, 1, Length(FrameName) - 1);

    // fill the vertices list
    for J := 0 to Header.Num_Vertices - 1 do begin
      VertexList(FrameList(m_frame_list)[I])[J][0] := Frame^.Vertices[J].V[0] * Frame^.Scale[0] + Frame^.Translate[0];
      VertexList(FrameList(m_frame_list)[I])[J][1] := Frame^.Vertices[J].V[1] * Frame^.Scale[1] + Frame^.Translate[1];
      VertexList(FrameList(m_frame_list)[I])[J][2] := Frame^.Vertices[J].V[2] * Frame^.Scale[2] + Frame^.Translate[2];
    end;
  end;
end;

end.
