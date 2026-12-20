unit OSWWin32Context;
{$I oc3.inc}

{ The OSW fork's Win32 rendering context (GLScene TGLWin32Context), declared by the thirty-fourth class
  witness route (class-metadata-witness-34, CORE14). Unit OSWWin32Context: the anonymous TypeInfo
  records of its IDR segment _Unit227 name it (Q-META12-1). Names of the accepted OSWWin32Context
  revision (pascal-game-template-bodies-OSWWin32Context-20261202); FInDoCreateContext is a descriptive name (declarations.json:
  name_evidence). The own field block starts at $48: under $A8 the method pointer field of the
  ancestor aligns it to 8. Only the layout is described: the methods stay native. }

interface

uses
  Windows, OSWContext;

type
  TOSWWin32Context = class(TOSWContext)
  private
    FRC: HGLRC;                                  { 48 }
    FDC: HDC;                                    { 4C }
    FShareContext: TOSWWin32Context;             { 50 }
    FHPBuffer: Integer;                          { 54 }
    FiAttribs: array of Integer;                 { 58 }
    FfAttribs: array of Single;                  { 5C }
    FPAttribs: array of Integer;                 { 60 }
    FInDoCreateContext: Boolean;                 { 64 }
  end;

implementation

end.
