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
  TDataFileCapability = (dfcRead, dfcWrite);
  TDataFileCapabilities = set of TDataFileCapability;

  { OSWSoundFileObjects revision of 2026-12-04: GLScene's TDataFile methods, which the fork made virtual, in their
    native slots of the class's VMT 0x4C3D0C..: Create 3 (0x4C3D2C), Capabilities 4 (0x4C3D90, returns [dfcRead]),
    CreateCopy 5 (0x4C3DA0), LoadFromFile 6 (0x4C3DC0), SaveToFile 7 (0x4C3E5C), LoadFromStream 8 and SaveToStream 9
    (abstract), and the GetOwner override (dynamic -1, 0x4C3D9C, returns FOwner); placeholders bound to the native
    bodies (owner decision V2). TOSWWAVFile.CreateCopy calls the inherited CreateCopy (targets.json). }
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;
    FResourceName: string;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(AOwner: TPersistent); virtual;
    class function Capabilities: TDataFileCapabilities; virtual;
    function CreateCopy(AOwner: TPersistent): TDataFile; virtual;
    procedure LoadFromFile(const FileName: string); virtual;
    procedure SaveToFile(const FileName: string); virtual;
    procedure LoadFromStream(Stream: TStream); virtual; abstract;
    procedure SaveToStream(Stream: TStream); virtual; abstract;
  end;

implementation

function TDataFile.GetOwner: TPersistent; begin Result := nil; end;
constructor TDataFile.Create(AOwner: TPersistent); begin end;
class function TDataFile.Capabilities: TDataFileCapabilities; begin Result := []; end;
function TDataFile.CreateCopy(AOwner: TPersistent): TDataFile; begin Result := nil; end;
procedure TDataFile.LoadFromFile(const FileName: string); begin end;
procedure TDataFile.SaveToFile(const FileName: string); begin end;

end.
