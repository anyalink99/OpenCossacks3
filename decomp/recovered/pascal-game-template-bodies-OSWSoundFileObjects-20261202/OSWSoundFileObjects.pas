unit OSWSoundFileObjects;

{ Source revision of two template bodies (rounds 96 and 142): the LoadFromStream overrides of the MP3 and OGG sound
  files in the real unit OSWSoundFileObjects (the OSW fork of GLScene's GLSoundFileObjects) with the unit's first five
  classes in their native order (VMTs 0x512A14, 0x512B30, 0x512C2C, 0x512D38, 0x512E44): TOSWSoundSampling (size
  0x14, parent TPersistent; published Frequency/NbChannels/BitsPerSample read and written directly with the defaults
  22050/1/8 of its native class RTTI 0x512A3C), TOSWSoundFile (0x10, parent TDataFile), TOSWWAVFile (0x30),
  TOSWMP3File (0x14) and TOSWOGGFile (0x14). The field layouts follow the classes' InitTables (the data arrays at
  0x2C, 0x10 and 0x10) and the accepted view of round 294 (TOSWWAVFile: wave format at 0x10, PCM offset and size at
  0x24/0x28). TOSWWAVFile's methods are not declared: its LoadFromStream (0x513284) is round 294's only row, which a
  source revision may not take (the revised layer must keep a row), and its CreateCopy calls the fork's
  TDataFile.CreateCopy, a virtual method this layer does not declare.

  Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
  one number before its fields, so the sampling class is `.1`, the sound file `.2`, the WAV file `.3` and its data
  array `.4` (0x512BB4), the MP3 file `.5` and its data `.6` (0x512CC0), the OGG file `.7` and its data `.8`
  (0x512DCC), all with unit OSWSoundFileObjects.

  The Ogg page header view (THdr) has no TypeInfo; its name is invented and does not reach the image (owner decision
  2026-12-01). }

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
  end;

  TOSWMP3File = class(TOSWSoundFile)
  private
    Data: array of Byte;                                    { 10 }
  public
    procedure LoadFromStream(Stream: TStream); override;
  end;

  TOSWOGGFile = class(TOSWSoundFile)
  private
    Data: array of Byte;                                    { 10 }
  public
    procedure LoadFromStream(Stream: TStream); override;
  end;

implementation

type
  THdr = packed record
    B: array[0..11] of Char;
    V: Integer;
  end;
  PHdr = ^THdr;

procedure TOSWMP3File.LoadFromStream(Stream: TStream);
begin
  SetLength(Data, Stream.Size);
  if Length(Data) > 0 then
    Stream.Read(Data[0], Length(Data));
end;

procedure TOSWOGGFile.LoadFromStream(Stream: TStream);
var
  Ofs, I, D: Integer;
  P: PChar;
  C: Char;
begin
  SetLength(Data, Stream.Size);
  if Length(Data) <= 0 then Exit;
  Stream.Read(Pointer(Data)^, Length(Data));
  P := PChar(Data);
  Ofs := $1C;
  for I := Ord(P[$1A]) - 1 downto 0 do
  begin
    D := I;
    P := @Data[Ofs];
    C := P[0];
    if C = #3 then
      Inc(Ofs, 0)
    else if C = #1 then
    begin
      if (P[1] = 'v') and (P[2] = 'o') and (P[3] = 'r') and (P[4] = 'b') and (P[5] = 'i') and (P[6] = 's') then
      begin
        Ofs := Ord(P[$B]);
        Sampling.NbChannels := Ofs;
        Sampling.Frequency := PHdr(P)^.V;
        Break;
      end
      else if (P[1] = 't') and (P[2] = 'e') and (P[3] = 'x') and (P[4] = 't') then
        Inc(Ofs, 0)
      else if (P[1] = 'v') and (P[2] = 'i') and (P[3] = 'd') and (P[4] = 'e') and (P[5] = 'e') then
        Inc(Ofs, 0);
    end;
  end;
end;

end.
