unit OSWApplicationFileIO;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the data file root of the native unit OSWApplicationFileIO (RTTI unit
  name), a GLScene-named class of the OSW fork (owner decision B3). FOwner is evidenced by the installed constructor
  and GetOwner, FResourceName by the native InitTable (a String at offset 8); names of the GLScene ancestor
  (ApplicationFileIO.TDataFile). Methods are outside this description. }

interface

uses Classes;

type
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;
    FResourceName: String;
  end;

implementation

end.
