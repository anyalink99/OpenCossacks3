unit OSWFileObj;
{$I oc3.inc}

{ Classes of the native unit OSWFileObj (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWVectorFileObjects, OSWVectorLists;

type
  TOSWMTLFile = class(TStringList);

type
  { Sixth route (class-metadata-witness-6): the Wavefront OBJ reader of the OSW fork, a descendant of the GLScene-named
    TVectorFile (owner decision B3). The layout is GLScene's TGLOBJVectorFile: FBuffer and FLine are the two Strings
    of the native InitTable ($18, $1C), FSourceStream, FLineNo and FEof are set by the installed LoadFromStream
    (VMT), FBufPos by the OSWFileObj unit routine that fills the buffer; names of the GLScene ancestor. }
  TOSWOBJVectorFile = class(TVectorFile)
  private
    FSourceStream: TStream;
    FBuffer: String;
    FLine: String;
    FLineNo: Integer;
    FEof: Boolean;
    FBufPos: Integer;
  end;

  TOBJFGMode = (objfgmmPolygons, objfgmmTriangleStrip);

  TOBJFGVertexNormalTexIndexList = class(TFGVertexNormalTexIndexList)
  private
    FMode: TOBJFGMode;                           { 2C }
    FName: String;                               { 30 }
    FPolygonVertices: TIntegerList;              { 34 }
    FCurrentVertexCount: Integer;                { 38 }
    FShowNormals: Boolean;                       { 3C }
  end;

implementation

end.
