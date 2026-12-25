unit XSoundLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWSound, OSWVectorTypes;

type
  TXSoundLibrary = class;
  TXSoundLibraryItem = class;
  TXSoundLibraryCollection = class;

  { InstanceSize 60 }
  TXSoundLibrary = class(TOSWSoundLibrary)
  public
    FNameLibrary: string; // +34
    FFileNameLibrary: string; // +38
    constructor Create(AOwner: TComponent); override; // @009DF664
    destructor Destroy; override; // @009DF6AC
    function GetSoundSample(Index: Integer): TOSWSoundSample; // @009DF658
    procedure Clear; // @009DF6D4
    function Count: Integer; // @009DF6E0
    procedure LoadFromFile(const FileName: string); // @009DF6EC
    procedure LoadFromStream(Stream: TStream); // @009DF74C
    procedure SaveToFile(const S: string); // @009DFB28
    procedure SaveToStream(Stream: TStream); // @009DFB88
    property NameLibrary: string read FNameLibrary write FNameLibrary;
    property FileNameLibrary: string read FFileNameLibrary write FFileNameLibrary;
    property SoundSample[Index: Integer]: TOSWSoundSample read GetSoundSample; // ?
  end;

  { InstanceSize 16 }
  TXSoundLibraryItem = class(TCollectionItem)
  public
    FSoundLibrary: TXSoundLibrary; // +C
    procedure Assign(Source: TPersistent); override; // @009DFF54
    constructor Create(Collection: TCollection); override; // @009DFEDC
    destructor Destroy; override; // @009DFF24
    function GetNameLibrary: string; // @009DFFC4
    procedure SetNameLibrary(const Value: string); // @009DFFDC
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @009DFFF4
    function GetFileNameLibrary: string; // @009E0000
    procedure SetFileNameLibrary(const Value: string); // @009E0018
    property NameLibrary: string read GetNameLibrary write SetNameLibrary;
    property FileNameLibrary: string read GetFileNameLibrary write SetFileNameLibrary;
    property SoundLibrary: TXSoundLibrary read FSoundLibrary write SetSoundLibrary;
  end;

  { InstanceSize 24 }
  TXSoundLibraryCollection = class(TCollection)
  public
    destructor Destroy; override; // @009E0094
    function GetItems(Index: Integer): TXSoundLibraryItem; // @009E0030
    constructor Create; // @009E0058
    function Add: TXSoundLibraryItem; // @009E00C4
    function FindName(const Name: string): TXSoundLibraryItem; // @009E0160
    procedure LoadFromFile(const FileName: string); // @009E01F0
    procedure LoadFromStream(Stream: TStream); // @009E0250
    procedure SaveToFile(const S: string); // @009E037C
    procedure SaveToStream(Stream: TStream); // @009E03DC
    procedure UnRequest; // @009E04E4
    property Items[Index: Integer]: TXSoundLibraryItem read GetItems; default;
  end;


implementation

uses
  XMisc, OSWApplicationFileIO, OSWSerializer;


function TXSoundLibrary.GetSoundSample(Index: Integer): TOSWSoundSample; {@009DF658}
begin
end;

constructor TXSoundLibrary.Create(AOwner: TComponent); {@009DF664}
begin
end;

destructor TXSoundLibrary.Destroy; {@009DF6AC}
begin
end;

procedure TXSoundLibrary.Clear; {@009DF6D4}
begin
end;

function TXSoundLibrary.Count: Integer; {@009DF6E0}
begin
end;

procedure TXSoundLibrary.LoadFromFile(const FileName: string); {@009DF6EC}
begin
end;

procedure TXSoundLibrary.LoadFromStream(Stream: TStream); {@009DF74C}
begin
end;

procedure TXSoundLibrary.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXSoundLibrary.SaveToStream(Stream: TStream);
var
  Text: string;
  FloatValue: Single;
  BoolValue: Boolean;
  I, IntValue: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  Sample: TOSWSoundSample;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    Sample := GetSoundSample(I);
    Section := Parser.AddSection(nil, '', '', '');
    Text := Sample.FName;
    Section.DoAsString(Text, 'Name');
    Text := Sample.FPath;
    Section.DoAsString(Text, 'Path');
    IntValue := Sample.FDefSoundGroup;
    Section.DoAsInteger(IntValue, 'DefSoundGroup');
    IntValue := Sample.FDefPriority;
    Section.DoAsInteger(IntValue, 'DefPriority');
    FloatValue := Sample.FDefVolume;
    Section.DoAsSingle(FloatValue, 'DefVolume');
    FloatValue := Sample.FDefMinDistance;
    Section.DoAsSingle(FloatValue, 'DefMinDistance');
    FloatValue := Sample.FDefMaxDistance;
    Section.DoAsSingle(FloatValue, 'DefMaxDistance');
    FloatValue := Sample.FDefInsideConeAngle;
    Section.DoAsSingle(FloatValue, 'DefInsideConeAngle');
    FloatValue := Sample.FDefOutsideConeAngle;
    Section.DoAsSingle(FloatValue, 'DefOutsideConeAngle');
    FloatValue := Sample.FDefConeOutsideVolume;
    Section.DoAsSingle(FloatValue, 'DefConeOutsideVolume');
    IntValue := Sample.FDefNbLoops;
    Section.DoAsInteger(IntValue, 'DefNbLoops');
    IntValue := Sample.FDefFrequency;
    Section.DoAsInteger(IntValue, 'DefFrequency');
    IntValue := Sample.FDefRandomOffset;
    Section.DoAsInteger(IntValue, 'DefRandomOffset');
    BoolValue := Sample.FDefKillSndOutOfRad;
    Section.DoAsBoolean(BoolValue, 'DefKillSndOutOfRad');
    Section.WriteAsString('VolumeGroup', cOSWSoundVolumeGroupNames[Sample.FVolumeGroup]);
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

constructor TXSoundLibraryItem.Create(Collection: TCollection); {@009DFEDC}
begin
end;

destructor TXSoundLibraryItem.Destroy; {@009DFF24}
begin
end;

procedure TXSoundLibraryItem.Assign(Source: TPersistent); {@009DFF54}
begin
end;

function TXSoundLibraryItem.GetNameLibrary: string; {@009DFFC4}
begin
end;

procedure TXSoundLibraryItem.SetNameLibrary(const Value: string); {@009DFFDC}
begin
end;

procedure TXSoundLibraryItem.SetSoundLibrary(Value: TXSoundLibrary); {@009DFFF4}
begin
end;

function TXSoundLibraryItem.GetFileNameLibrary: string; {@009E0000}
begin
end;

procedure TXSoundLibraryItem.SetFileNameLibrary(const Value: string); {@009E0018}
begin
end;

function TXSoundLibraryCollection.GetItems(Index: Integer): TXSoundLibraryItem; {@009E0030}
begin
end;

constructor TXSoundLibraryCollection.Create; {@009E0058}
begin
end;

destructor TXSoundLibraryCollection.Destroy; {@009E0094}
begin
end;

function TXSoundLibraryCollection.Add: TXSoundLibraryItem; {@009E00C4}
begin
end;

function TXSoundLibraryCollection.FindName(const Name: string): TXSoundLibraryItem; {@009E0160}
begin
end;

procedure TXSoundLibraryCollection.LoadFromFile(const FileName: string); {@009E01F0}
begin
end;

procedure TXSoundLibraryCollection.LoadFromStream(Stream: TStream); {@009E0250}
begin
end;

procedure TXSoundLibraryCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXSoundLibraryCollection.SaveToStream(Stream: TStream);
var
  Text: string;
  I: Integer;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  SoundLibrary: TXSoundLibrary;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
  begin
    SoundLibrary := GetItems(I).FSoundLibrary;
    Section := Parser.AddSection(nil, '', '', '');
    Text := SoundLibrary.FNameLibrary;
    Section.DoAsString(Text, 'NameLibrary');
    Text := SoundLibrary.FFileNameLibrary;
    Section.DoAsString(Text, 'FileNameLibrary');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXSoundLibraryCollection.UnRequest; {@009E04E4}
begin
end;

end.
