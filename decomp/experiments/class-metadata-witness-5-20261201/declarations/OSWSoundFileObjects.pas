unit OSWSoundFileObjects;

{ Classes of the native unit OSWSoundFileObjects (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

type
  TOSWSoundFileFormatsList = class(TList);

type
  { Fifth route (class-metadata-witness-5): FOwner is evidenced by the installed GetOwner override (dynamic), the
    published fields by RTTI; names of the GLScene ancestor (TGLSoundSampling). }
  TOSWSoundSampling = class(TPersistent)
  private
    FOwner: TPersistent;
    FFrequency: Integer;
    FNbChannels: Integer;
    FBitsPerSample: Integer;
  published
    property Frequency: Integer read FFrequency write FFrequency default 22050;
    property NbChannels: Integer read FNbChannels write FNbChannels default 1;
    property BitsPerSample: Integer read FBitsPerSample write FBitsPerSample default 8;
  end;

implementation

end.
