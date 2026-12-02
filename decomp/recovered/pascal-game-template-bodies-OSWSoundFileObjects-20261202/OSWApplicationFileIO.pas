unit OSWApplicationFileIO;

{ The OSW fork's data file base class (GLScene ApplicationFileIO), as far as the source revision of the sound file
  loaders needs it: TDataFile (VMT 0x4C3060, size 0x0C, parent TPersistent; InitTable: the string at 8) with GLScene's
  fields FOwner (4) and FResourceName (8) and the abstract LoadFromStream. In the fork the file methods are virtual
  (GLScene 2004: dynamic), and the VMT slot of LoadFromStream holds System's abstract-error routine in TDataFile and
  TOSWSoundFile, overridden by the WAV, MP3 and OGG classes (0x513284, 0x5134F0, 0x5135C8; this layer implements the
  last two). The class's other methods (Create, CreateCopy, LoadFromFile, SaveToFile, ...) are not needed by these
  bodies and are not declared here. }

interface

uses
  Classes;

type
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;
    FResourceName: string;
  public
    procedure LoadFromStream(Stream: TStream); virtual; abstract;
  end;

implementation

end.
