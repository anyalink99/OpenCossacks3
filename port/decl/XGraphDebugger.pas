unit XGraphDebugger;
{$I oc3.inc}

{ Classes of the native unit XGraphDebugger (RTTI unit name) declared by the tenth class witness route
  (class-metadata-witness-10): the scene object that draws debug lines and markers of the path graph. Its three
  own fields are the vector lists its installed constructor creates (TAffineVectorList.Create) and its destructor
  frees; the render routine draws FLineStarts[i]..FLineEnds[i] as GL_LINES and a small cross at every point of
  FMarkers. The names are descriptive (no name reaches the image). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWVectorLists;

type
  TXGraphDebugger = class(TOSWBaseSceneObject)
  private
    FLineStarts: TAffineVectorList;
    FLineEnds: TAffineVectorList;
    FMarkers: TAffineVectorList;
  end;

implementation

end.
