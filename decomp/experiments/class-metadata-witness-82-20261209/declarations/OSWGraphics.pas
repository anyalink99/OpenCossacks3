unit OSWGraphics;

{ Classes of the native unit OSWGraphics declared by the seventieth class witness route
  (class-metadata-witness-70, META19, wave 14).
  The 32-bit bitmap of the OSW engine (GLScene GLGraphics fork).
  Only the layout and the published properties are described: the methods stay native
  (dep_<VA> boundaries of the installed accessors). }

interface

uses Classes;

type

  { Seventieth route (META19): the 32-bit RGBA bitmap (fork of GLScene TGLBitmap32). }
  TOSWBitmap32 = class(TPersistent)
  private
    FData: Pointer;                              { 04 }
    FWidth: Integer;                             { 08 }
    FHeight: Integer;                            { 0C }
    FDataSize: Integer;                          { 10 }
    FVerticalReverseOnAssignFromBitmap: Boolean; { 14 }
  end;

implementation

end.
