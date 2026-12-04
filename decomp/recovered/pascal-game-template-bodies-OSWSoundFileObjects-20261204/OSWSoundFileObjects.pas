unit OSWSoundFileObjects;

{ Source revision of round 203's GB0051323C: TOSWWAVFile.CreateCopy in the real unit OSWSoundFileObjects (the OSW fork
  of GLScene's GLSoundFileObjects; GLScene's TGLWAVFile.CreateCopy). The declarations are those of the earlier
  OSWSoundFileObjects revision (game-template-bodies-OSWSoundFileObjects-20261202, owner decision V1): the unit's first
  five classes in their native order (VMTs 0x512A14, 0x512B30, 0x512C2C, 0x512D38, 0x512E44): TOSWSoundSampling (size
  0x14, parent TPersistent; published Frequency/NbChannels/BitsPerSample with the defaults 22050/1/8 of its native class
  RTTI 0x512A3C), TOSWSoundFile (0x10, parent TDataFile), TOSWWAVFile (0x30), TOSWMP3File (0x14) and TOSWOGGFile
  (0x14), the field layouts from the InitTables (data arrays at 0x2C, 0x10, 0x10) and round 294's view (TOSWWAVFile:
  wave format 0x10, PCM offset and size 0x24/0x28). This layer adds TOSWWAVFile's CreateCopy override (VMT slot 5,
  0x51323C) and the fork's TDataFile virtual methods it needs (OSWApplicationFileIO); the MP3/OGG loaders stay in the
  earlier revision's layer and are not declared here; WAV LoadFromStream (0x513284) stays round 294's only row.

  Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
  one number before its fields, so the sampling class is `.1`, the sound file `.2`, the WAV file `.3` and its data
  array `.4` (0x512BB4, referenced by this body's dynamic-array copy), the MP3 file `.5` and its data `.6`, the OGG
  file `.7` and its data `.8`, all with unit OSWSoundFileObjects. }

interface

uses
  MMSystem, Classes, OSWApplicationFileIO;

type
  TOSWSoundSampling = class(TPersistent)
  private
    FOwner: TPersistent;                                    { 04 }
    FFrequency: Integer;                                    { 08 }
    FNbChannels: Integer;                                   { 0C }
    FBitsPerSample: Integer;                                { 10 }
  published
    property Frequency: Integer read FFrequency write FFrequency default 22050;
    property NbChannels: Integer read FNbChannels write FNbChannels default 1;
    property BitsPerSample: Integer read FBitsPerSample write FBitsPerSample default 8;
  end;

  TOSWSoundFile = class(TDataFile)
  private
    FSampling: TOSWSoundSampling;                           { 0C }
  public
    property Sampling: TOSWSoundSampling read FSampling;
  end;

  TOSWWAVFile = class(TOSWSoundFile)
  private
    WaveFormat: TWaveFormatEx;                              { 10 }
    PcmOffset: Integer;                                     { 24 }
    PcmSize: Integer;                                       { 28 }
    Data: array of Byte;                                    { 2C }
  public
    function CreateCopy(AOwner: TPersistent): TDataFile; override;
  end;

  TOSWMP3File = class(TOSWSoundFile)
  private
    Data: array of Byte;                                    { 10 }
  end;

  TOSWOGGFile = class(TOSWSoundFile)
  private
    Data: array of Byte;                                    { 10 }
  end;

implementation

function TOSWWAVFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  Result := inherited CreateCopy(AOwner);
  if Assigned(Result) then
  begin
    TOSWWAVFile(Result).WaveFormat := WaveFormat;
    TOSWWAVFile(Result).Data := Copy(Data);
  end;
end;

end.
