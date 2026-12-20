unit OSWSoundFileObjects;
{$I oc3.inc}

{ Classes of the native unit OSWSoundFileObjects (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, MMSystem, OSWApplicationFileIO;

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

type
  { Sixth route (class-metadata-witness-6): the sound file root, a descendant of the OSW fork's TDataFile (owner
    decision B3). FSampling is evidenced by the installed constructor, which creates the TOSWSoundSampling into it;
    name of the GLScene ancestor (TGLSoundFile.FSampling). }
  TOSWSoundFile = class(TDataFile)
  private
    FSampling: TOSWSoundSampling;
  end;

type
  { Seventh route (class-metadata-witness-7): the sound file formats of the OSW fork (GLScene TGLWAVFile, TGLMP3File
    and the fork's OGG reader). waveFormat (word accesses of LoadFromStream), pcmOffset and FPCMDataLength are
    evidenced by the installed methods; each data buffer is an anonymous dynamic array of Byte that the native
    InitTable lists (anonymous TypeInfo bound by its element type, owner decision V3) and the installed methods
    read. Names of the GLScene ancestors (GLScene SoundFileObjects TGLWAVFile, GLFileMP3 TGLMP3File). }
  TOSWWAVFile = class(TOSWSoundFile)
  private
    waveFormat: TWaveFormatEx;
    pcmOffset: Integer;
    FPCMDataLength: Integer;
    data: array of Byte;
  end;

  TOSWMP3File = class(TOSWSoundFile)
  private
    data: array of Byte;
  end;

  TOSWOGGFile = class(TOSWSoundFile)
  private
    data: array of Byte;
  end;

implementation

end.
