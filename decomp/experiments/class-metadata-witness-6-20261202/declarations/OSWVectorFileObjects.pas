unit OSWVectorFileObjects;

{ Sixth route (class-metadata-witness-6): the vector file root of the native unit OSWVectorFileObjects (RTTI unit
  name), a GLScene-named class of the OSW fork (owner decision B3). FNormalsOrientation (GLScene name, written by the
  installed virtual SetNormalsOrientation) and the fork's Integer at offset $10 (set to 1 by the installed
  constructor; descriptive name) are evidenced by installed code. Methods are outside this description. }

interface

uses OSWApplicationFileIO;

type
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);

  TVectorFile = class(TDataFile)
  private
    FNormalsOrientation: TMeshNormalsOrientation;
    FDefaultModeValue: Integer;
  end;

implementation

end.
