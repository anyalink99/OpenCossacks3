unit XSound;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWPersistentClasses, OSWSerializer, OSWScene, OSWObjects, OSWSound, XSoundLibrary,
  OSWVectorTypes;

type
  TXSoundVolume = class;
  TXSoundVolumes = class;
  TXSoundItem = class;
  TXSoundCollection = class;
  TXAmbientThreadItem = class;
  TXAmbientThreadCollection = class;
  TXSoundManager = class;
  TXSoundInterface = (smiNone, smiFMOD, smiBASS, smiOpenAL);

  { InstanceSize 204 }
  TXSoundVolume = class(TOSWSphere)
  public
    FName: string; // +C8
    procedure Assign(Source: TPersistent); override; // @009AF934
    constructor Create(AOwner: TComponent); override; // @009AF890
    destructor Destroy; override; // @009AF90C
    function GetSoundLibrary: TXSoundLibrary; // @009AF4E4
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @009AF4F8
    function GetVolumeRadius: Single; // @009AF510
    procedure SetVolumeRadius(Value: Single); // @009AF528
    function GetMaxVolumeRadius: Single; // @009AF54C
    procedure SetMaxVolumeRadius(Value: Single); // @009AF564
    function GetSoundName: string; // @009AF588
    procedure SetSoundName(const Value: string); // @009AF5A4
    function GetPlaying: Boolean; // @009AF5DC
    procedure SetPlaying(Value: Boolean); // @009AF5F0
    function GetPriority: Integer; // @009AF60C
    procedure SetPriority(Value: Integer); // @009AF61C
    function GetVolume: Single; // @009AF634
    procedure SetVolume(Value: Single); // @009AF64C
    function GetMinDistance: Single; // @009AF668
    procedure SetMinDistance(Value: Single); // @009AF680
    function GetMaxDistance: Single; // @009AF69C
    procedure SetMaxDistance(Value: Single); // @009AF6B4
    function GetInsideConeAngle: Single; // @009AF6D0
    procedure SetInsideConeAngle(Value: Single); // @009AF6E8
    function GetOutsideConeAngle: Single; // @009AF704
    procedure SetOutsideConeAngle(Value: Single); // @009AF71C
    function GetConeOutsideVolume: Single; // @009AF738
    procedure SetConeOutsideVolume(Value: Single); // @009AF750
    function GetNbLoops: Integer; // @009AF76C
    procedure SetNbLoops(Value: Integer); // @009AF77C
    function GetFrequency: Integer; // @009AF794
    procedure SetFrequency(Value: Integer); // @009AF7A4
    function GetSoundEmitter: TOSWBSoundEmitter; // @009AF7BC
    function GetSoundSource: TOSWBaseSoundSource; // @009AF7D0
    function GetMute: Boolean; // @009AF7E0
    procedure SetMute(Value: Boolean); // @009AF7F0
    function GetKillSndOutOfRad: Boolean; // @009AF808
    procedure SetKillSndOutOfRad(Value: Boolean); // @009AF81C
    function GetPause: Boolean; // @009AF838
    procedure SetPause(Value: Boolean); // @009AF848
    function GetRandomOffset: Integer; // @009AF860
    procedure SetRandomOffset(Value: Integer); // @009AF874
    procedure SaveToBinStream(Stream: TStream); // @009AFAF0
    procedure LoadFromBinStream(Stream: TStream); // @009AFD80
    property Name: string read FName write FName;
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property SoundName: string read GetSoundName write SetSoundName;
    property Playing: Boolean read GetPlaying write SetPlaying;
    property Priority: Integer read GetPriority write SetPriority;
    property Volume: Single read GetVolume write SetVolume;
    property MinDistance: Single read GetMinDistance write SetMinDistance;
    property MaxDistance: Single read GetMaxDistance write SetMaxDistance;
    property VolumeRadius: Single read GetVolumeRadius write SetVolumeRadius;
    property MaxVolumeRadius: Single read GetMaxVolumeRadius write SetMaxVolumeRadius;
    property InsideConeAngle: Single read GetInsideConeAngle write SetInsideConeAngle;
    property OutsideConeAngle: Single read GetOutsideConeAngle write SetOutsideConeAngle;
    property ConeOutsideVolume: Single read GetConeOutsideVolume write SetConeOutsideVolume;
    property NbLoops: Integer read GetNbLoops write SetNbLoops;
    property Frequency: Integer read GetFrequency write SetFrequency;
    property SoundEmitter: TOSWBSoundEmitter read GetSoundEmitter;
    property SoundSource: TOSWBaseSoundSource read GetSoundSource;
    property Mute: Boolean read GetMute write SetMute;
    property Pause: Boolean read GetPause write SetPause;
    property RandomOffset: Integer read GetRandomOffset write SetRandomOffset;
    property KillSndOutOfRad: Boolean read GetKillSndOutOfRad write SetKillSndOutOfRad;
  end;

  { InstanceSize 168 }
  TXSoundVolumes = class(TOSWBaseSceneObject)
  public
    FSoundLibrary: TXSoundLibrary; // +A0
    FPlaying: Boolean; // +A4
    FMute: Boolean; // +A5
    FPause: Boolean; // +A6
    procedure Assign(Source: TPersistent); override; // @009B01D8
    constructor Create(AOwner: TComponent); override; // @009B0164
    destructor Destroy; override; // @009B01B0
    function GetSoundLibrary: TXSoundLibrary; // @009B0004
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @009B000C
    function GetPlaying: Boolean; // @009B005C
    procedure SetPlaying(Value: Boolean); // @009B0064
    function GetMute: Boolean; // @009B00B4
    procedure SetMute(Value: Boolean); // @009B00BC
    function GetPause: Boolean; // @009B010C
    procedure SetPause(Value: Boolean); // @009B0114
    function AddSoundVolume: TXSoundVolume; // @009B02A0
    procedure ClearSoundVolume; // @009B0330
    function GetSoundVolumeByIndex(Index: Integer): TXSoundVolume; // @009B0338
    procedure RemoveSoundVolume(Index: Integer); // @009B03AC
    function CountOfSoundVolume: Integer; // @009B0418
    procedure SaveToBinStream(Stream: TStream); // @009B0458
    procedure LoadFromBinStream(Stream: TStream); // @009B053C
    procedure SaveToBinFile(const FileName: string); // @009B0610
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary write SetSoundLibrary;
    property Playing: Boolean read GetPlaying write SetPlaying;
    property Mute: Boolean read GetMute write SetMute;
    property Pause: Boolean read GetPause write SetPause;
    property SoundVolumeByIndex[Index: Integer]: TXSoundVolume read GetSoundVolumeByIndex; // ?
  end;

  { InstanceSize 32 }
  TXSoundItem = class(TCollectionItem)
  public
    FChanges: TOSWSoundSourceChanges; // +C
    FSoundName: string; // +10
    FDelay: Single; // +14
    FVolume: Single; // +18
    FFrequency: Integer; // +1C
    procedure Assign(Source: TPersistent); override; // @009B07A8
    constructor Create(Collection: TCollection); override; // @009B0670
    destructor Destroy; override; // @009B06C0
    procedure SetDelay(Value: Single); // @009B06E8
    procedure SetFrequency(Value: Integer); // @009B072C
    procedure SetSoundName(const Value: string); // @009B074C
    procedure SetVolume(Value: Single); // @009B077C
    procedure LoadFromBinStream(Stream: TStream); // @009B07E4
    procedure SaveToBinStream(Stream: TStream); // @009B0868
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009B08B0
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009B098C
    property SoundName: string read FSoundName write SetSoundName;
    property Delay: Single read FDelay write SetDelay;
    property Volume: Single read FVolume write SetVolume;
    property Frequency: Integer read FFrequency write SetFrequency;
    property Changes: TOSWSoundSourceChanges read FChanges;
  end;

  { InstanceSize 40 }
  TXSoundCollection = class(TCollection)
  public
    FOnRemoveItem: TNotifyEvent; // +18
    FOnAddItem: TNotifyEvent; // +20
    destructor Destroy; override; // @009B0B54
    function GetItems(Index: Integer): TXSoundItem; // @009B0A20
    function GetItemByName(AName: string): TXSoundItem; // @009B0A48
    constructor Create; // @009B0B08
    function Add(AName: string): TXSoundItem; // @009B0B84
    procedure SaveToBinStream(Stream: TStream); // @009B0BE8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009B0C44
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009B0C8C
    procedure LoadFromBinStream(Stream: TStream); // @009B0CDC
    property Items[Index: Integer]: TXSoundItem read GetItems; default;
    property ItemByName[AName: string]: TXSoundItem read GetItemByName; // ?
    property OnAddItem: TNotifyEvent read FOnAddItem write FOnAddItem; // ?
    property OnRemoveItem: TNotifyEvent read FOnRemoveItem write FOnRemoveItem; // ?
  end;

  { InstanceSize 68 }
  TXAmbientThreadItem = class(TObject)
  public
    FName: string; // +4
    FSounds: TXSoundCollection; // +8
    FEmitter: TOSWBSoundEmitter; // +C
    FPlaying: Boolean; // +10
    FMute: Boolean; // +11
    FPause: Boolean; // +12
    FLoop: Boolean; // +13
    FPriority: Integer; // +14
    FField0273: Boolean; // +18
    FField0688: Double; // +20
    FActiveSound: TXSoundItem; // +28
    FOwner: TXAmbientThreadCollection; // +2C
    FField0435: Single; // +30
    FField0381: Single; // +34
    FUseRanges: Boolean; // +38
    FCurrentRange: Byte; // +39
    FFadeIn: Boolean; // +3A
    FFadeTime: Single; // +3C
    FDetached: Boolean; // +40
    constructor Create(AOwner: TXAmbientThreadCollection); virtual; // @009B1518
    destructor Destroy; override; // @009B1604
    function GetIndex: Integer; // @009B1658
    procedure DoProgress(DeltaTime: Double); // @009B1670
    procedure SetMute(Value: Boolean); // @009B198C
    procedure SetLoops(Value: Boolean); // @009B19A4
    procedure SetPause(Value: Boolean); // @009B1A18
    procedure SetPriority(Value: Integer); // @009B1A30
    procedure UpdateActiveSound; // @009B1A48
    function GetActiveSoundIndex: Integer; // @009B1B4C
    function GetActiveSoundName: string; // @009B1B60
    procedure SetActiveSound(Item: TXSoundItem); // @009B1B88
    procedure SetActiveSoundIndex(Index: Integer); // @009B1BA4
    procedure OnDelSound(Sender: TObject); // @009B1BDC
    procedure UpdateListener; // @009B1C84
    procedure UpdateSoundLibrary; // @009B1CD4
    procedure OnAddSound(Sender: TObject); // @009B2188
    procedure SetPlaying(Value, Fade: Boolean; FadeTime: Single); // @009B21AC
    procedure LoadFromBinStream(Stream: TStream); // @009B228C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009B2438
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009B26C8
    procedure SaveToBinStream(Stream: TStream); // @009B28B4
    procedure SetUseRange(Value: Boolean); // @009B298C
    procedure ResetDelay; // @009B29B4
    property Index: Integer read GetIndex; // ?
    property ActiveSoundIndex: Integer read GetActiveSoundIndex write SetActiveSoundIndex;
    property ActiveSoundName: string read GetActiveSoundName; // ?
    property ActiveSound: TXSoundItem read FActiveSound write SetActiveSound;
    property CurrentRange: Byte read FCurrentRange write FCurrentRange; // ?
    property Detached: Boolean read FDetached write FDetached; // ?
    property Emitter: TOSWBSoundEmitter read FEmitter write FEmitter; // ?
    property FadeIn: Boolean read FFadeIn write FFadeIn; // ?
    property FadeTime: Single read FFadeTime write FFadeTime; // ?
    property Loop: Boolean read FLoop write FLoop; // ?
    property Mute: Boolean read FMute write SetMute;
    property Name: string read FName write FName; // ?
    property Owner: TXAmbientThreadCollection read FOwner write FOwner; // ?
    property Pause: Boolean read FPause write SetPause;
    property Playing: Boolean read FPlaying write FPlaying; // ?
    property Priority: Integer read FPriority write SetPriority;
    property Sounds: TXSoundCollection read FSounds write FSounds; // ?
    property UseRanges: Boolean read FUseRanges write FUseRanges; // ?
    property Loops: Boolean write SetLoops; // ?
    property UseRange: Boolean write SetUseRange; // ?
  end;

  { InstanceSize 20 }
  TXAmbientThreadCollection = class(TObject)
  public
    FProject: TObject; // +4
    FClearing: Boolean; // +8
    FItems: TPersistentObjectList; // +C
    FLibrary: TXSoundLibrary; // +10
    procedure Assign(Value: TXAmbientThreadCollection); virtual; // @009B2014
    destructor Destroy; override; // @009B1D34
    constructor Create; // @009B1CEC
    function AddThread(AName: string): TXAmbientThreadItem; // @009B1D5C
    procedure Clear; // @009B1DE8
    procedure Delete(Index: Integer); // @009B1E18
    function GetItem(Index: Integer): TXAmbientThreadItem; // @009B1EFC
    function GetItemByName(AName: string): TXAmbientThreadItem; // @009B1F10
    function GetListener: TOSWBaseSceneObject; // @009B1F90
    procedure DoProgress(Sender: TObject; DeltaTime, NewTime: Double); // @009B1FA8
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @009B1FE0
    procedure LoadFromBinStream(Stream: TStream); // @009B2024
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009B2070
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009B20B8
    procedure SaveToBinStream(Stream: TStream); // @009B2118
    function GetCount: Integer; // @009B2180
    property Item[Index: Integer]: TXAmbientThreadItem read GetItem; // ?
    property ItemByName[AName: string]: TXAmbientThreadItem read GetItemByName; // ?
    property Listener: TOSWBaseSceneObject read GetListener; // ?
    property Count: Integer read GetCount; // ?
    property Clearing: Boolean read FClearing write FClearing; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property Project: TObject read FProject write FProject; // ?
    property SoundLibrary: TXSoundLibrary write SetSoundLibrary; // ?
  end;

  { InstanceSize 8 }
  TXSoundManager = class(TObject)
  public
    FSoundInterface: Byte; // +4
    destructor Destroy; override; // @009B1130
    procedure SetSoundInterface(P0: TXSoundInterface); // @009B0D28
    function GetSoundInterface: TXSoundInterface; // @009B0DA8
    procedure SetActive(Value: Boolean); // @009B0DE4
    function GetActive: Boolean; // @009B0E18
    function GetActiveManager: TOSWSoundManager; // @009B0E30
    procedure SetMaxChannels(Value: Integer); // @009B0E38
    function GetMaxChannels: Integer; // @009B0E54
    procedure SetMasterVolume(P0: Single); // @009B0E6C
    function GetMasterVolume: Single; // @009B0E8C
    procedure SetListener(P0: TOSWBaseSceneObject); // @009B0EB0
    function GetListener: TOSWBaseSceneObject; // @009B0ECC
    procedure SetSoundEnvironment(ASoundEnvironment: TOSWSoundEnvironment); // @009B0EE4
    function GetSoundEnvironment: TOSWSoundEnvironment; // @009B0F00
    function GetOutputFrequency: Integer; // @009B0F18
    procedure SetOutputFrequency(Value: Integer); // @009B0F30
    function GetUpdateFrequency: Single; // @009B0F4C
    procedure SetUpdateFrequency(Value: Single); // @009B0F70
    function GetDistanceFactor: Single; // @009B0F90
    procedure SetDistanceFactor(Value: Single); // @009B0FB4
    function GetRollOffFactor: Single; // @009B0FD4
    procedure SetRollOffFactor(Value: Single); // @009B0FF8
    function GetDopplerFactor: Single; // @009B1018
    procedure SetDopplerFactor(Value: Single); // @009B103C
    function GetHeightFactor: Single; // @009B105C
    procedure SetHeightFactor(Value: Single); // @009B1080
    function GetScaleFactor: Single; // @009B109C
    procedure SetScaleFactor(Value: Single); // @009B10C0
    constructor Create; // @009B10DC
    procedure SetSoundGroupInfo(Index: Integer; const Info: TOSWSoundGroupInfo); // @009B116C
    procedure DoProgress(const AValue: TProgressTimes); // @009B118C
    procedure LoadFromFile(const FileName: string); // @009B11A8
    property SoundInterface: TXSoundInterface read GetSoundInterface write SetSoundInterface;
    property Active: Boolean read GetActive write SetActive;
    property ActiveManager: TOSWSoundManager read GetActiveManager; // ?
    property MaxChannels: Integer read GetMaxChannels write SetMaxChannels;
    property MasterVolume: Single read GetMasterVolume write SetMasterVolume;
    property Listener: TOSWBaseSceneObject read GetListener write SetListener;
    property SoundEnvironment: TOSWSoundEnvironment read GetSoundEnvironment write SetSoundEnvironment;
    property OutputFrequency: Integer read GetOutputFrequency write SetOutputFrequency;
    property UpdateFrequency: Single read GetUpdateFrequency write SetUpdateFrequency;
    property DistanceFactor: Single read GetDistanceFactor write SetDistanceFactor;
    property RollOffFactor: Single read GetRollOffFactor write SetRollOffFactor;
    property DopplerFactor: Single read GetDopplerFactor write SetDopplerFactor;
    property HeightFactor: Single read GetHeightFactor write SetHeightFactor;
    property ScaleFactor: Single read GetScaleFactor write SetScaleFactor;
  end;

function ValidateSoundInterface: TXSoundInterface; // @009AF4C8

implementation


function ValidateSoundInterface: TXSoundInterface; {@009AF4C8}
begin
end;

function TXSoundVolume.GetSoundLibrary: TXSoundLibrary; {@009AF4E4}
begin
end;

procedure TXSoundVolume.SetSoundLibrary(Value: TXSoundLibrary); {@009AF4F8}
begin
end;

function TXSoundVolume.GetVolumeRadius: Single; {@009AF510}
begin
end;

procedure TXSoundVolume.SetVolumeRadius(Value: Single); {@009AF528}
begin
end;

function TXSoundVolume.GetMaxVolumeRadius: Single; {@009AF54C}
begin
end;

procedure TXSoundVolume.SetMaxVolumeRadius(Value: Single); {@009AF564}
begin
end;

function TXSoundVolume.GetSoundName: string; {@009AF588}
begin
end;

procedure TXSoundVolume.SetSoundName(const Value: string); {@009AF5A4}
begin
end;

function TXSoundVolume.GetPlaying: Boolean; {@009AF5DC}
begin
end;

procedure TXSoundVolume.SetPlaying(Value: Boolean); {@009AF5F0}
begin
end;

function TXSoundVolume.GetPriority: Integer; {@009AF60C}
begin
end;

procedure TXSoundVolume.SetPriority(Value: Integer); {@009AF61C}
begin
end;

function TXSoundVolume.GetVolume: Single; {@009AF634}
begin
end;

procedure TXSoundVolume.SetVolume(Value: Single); {@009AF64C}
begin
end;

function TXSoundVolume.GetMinDistance: Single; {@009AF668}
begin
end;

procedure TXSoundVolume.SetMinDistance(Value: Single); {@009AF680}
begin
end;

function TXSoundVolume.GetMaxDistance: Single; {@009AF69C}
begin
end;

procedure TXSoundVolume.SetMaxDistance(Value: Single); {@009AF6B4}
begin
end;

function TXSoundVolume.GetInsideConeAngle: Single; {@009AF6D0}
begin
end;

procedure TXSoundVolume.SetInsideConeAngle(Value: Single); {@009AF6E8}
begin
end;

function TXSoundVolume.GetOutsideConeAngle: Single; {@009AF704}
begin
end;

procedure TXSoundVolume.SetOutsideConeAngle(Value: Single); {@009AF71C}
begin
end;

function TXSoundVolume.GetConeOutsideVolume: Single; {@009AF738}
begin
end;

procedure TXSoundVolume.SetConeOutsideVolume(Value: Single); {@009AF750}
begin
end;

function TXSoundVolume.GetNbLoops: Integer; {@009AF76C}
begin
end;

procedure TXSoundVolume.SetNbLoops(Value: Integer); {@009AF77C}
begin
end;

function TXSoundVolume.GetFrequency: Integer; {@009AF794}
begin
end;

procedure TXSoundVolume.SetFrequency(Value: Integer); {@009AF7A4}
begin
end;

function TXSoundVolume.GetSoundEmitter: TOSWBSoundEmitter; {@009AF7BC}
begin
end;

function TXSoundVolume.GetSoundSource: TOSWBaseSoundSource; {@009AF7D0}
begin
end;

function TXSoundVolume.GetMute: Boolean; {@009AF7E0}
begin
end;

procedure TXSoundVolume.SetMute(Value: Boolean); {@009AF7F0}
begin
end;

function TXSoundVolume.GetKillSndOutOfRad: Boolean; {@009AF808}
begin
end;

procedure TXSoundVolume.SetKillSndOutOfRad(Value: Boolean); {@009AF81C}
begin
end;

function TXSoundVolume.GetPause: Boolean; {@009AF838}
begin
end;

procedure TXSoundVolume.SetPause(Value: Boolean); {@009AF848}
begin
end;

function TXSoundVolume.GetRandomOffset: Integer; {@009AF860}
begin
end;

procedure TXSoundVolume.SetRandomOffset(Value: Integer); {@009AF874}
begin
end;

constructor TXSoundVolume.Create(AOwner: TComponent); {@009AF890}
begin
end;

destructor TXSoundVolume.Destroy; {@009AF90C}
begin
end;

procedure TXSoundVolume.Assign(Source: TPersistent); {@009AF934}
begin
end;

procedure TXSoundVolume.SaveToBinStream(Stream: TStream); {@009AFAF0}
begin
end;

procedure TXSoundVolume.LoadFromBinStream(Stream: TStream); {@009AFD80}
begin
end;

function TXSoundVolumes.GetSoundLibrary: TXSoundLibrary; {@009B0004}
begin
end;

procedure TXSoundVolumes.SetSoundLibrary(Value: TXSoundLibrary); {@009B000C}
begin
end;

function TXSoundVolumes.GetPlaying: Boolean; {@009B005C}
begin
end;

procedure TXSoundVolumes.SetPlaying(Value: Boolean); {@009B0064}
begin
end;

function TXSoundVolumes.GetMute: Boolean; {@009B00B4}
begin
end;

procedure TXSoundVolumes.SetMute(Value: Boolean); {@009B00BC}
begin
end;

function TXSoundVolumes.GetPause: Boolean; {@009B010C}
begin
end;

procedure TXSoundVolumes.SetPause(Value: Boolean); {@009B0114}
begin
end;

constructor TXSoundVolumes.Create(AOwner: TComponent); {@009B0164}
begin
end;

destructor TXSoundVolumes.Destroy; {@009B01B0}
begin
end;

procedure TXSoundVolumes.Assign(Source: TPersistent); {@009B01D8}
begin
end;

function TXSoundVolumes.AddSoundVolume: TXSoundVolume; {@009B02A0}
begin
end;

procedure TXSoundVolumes.ClearSoundVolume; {@009B0330}
begin
end;

function TXSoundVolumes.GetSoundVolumeByIndex(Index: Integer): TXSoundVolume;
var
  I, N: Integer;
begin
  N := 0;
  Result := nil;
  if (Index >= 0) and (Index < CountOfSoundVolume) then
    for I := 0 to Count - 1 do
      if Get(I) is TXSoundVolume then
      begin
        if N = Index then
        begin
          Result := TXSoundVolume(Get(I));
          Break;
        end;
        Inc(N);
      end;
end;

procedure TXSoundVolumes.RemoveSoundVolume(Index: Integer);
var
  I, N: Integer;
begin
  N := 0;
  if (Index >= 0) and (Index < CountOfSoundVolume) then
    for I := 0 to Count - 1 do
      if Get(I) is TXSoundVolume then
      begin
        if N = Index then
        begin
          Get(I).Destroy;
          Break;
        end;
        Inc(N);
      end;
end;

function TXSoundVolumes.CountOfSoundVolume: Integer; {@009B0418}
begin
end;

procedure TXSoundVolumes.SaveToBinStream(Stream: TStream); {@009B0458}
begin
end;

procedure TXSoundVolumes.LoadFromBinStream(Stream: TStream); {@009B053C}
begin
end;

procedure TXSoundVolumes.SaveToBinFile(const FileName: string); {@009B0610}
begin
end;

constructor TXSoundItem.Create(Collection: TCollection); {@009B0670}
begin
end;

destructor TXSoundItem.Destroy; {@009B06C0}
begin
end;

procedure TXSoundItem.SetDelay(Value: Single); {@009B06E8}
begin
end;

procedure TXSoundItem.SetFrequency(Value: Integer); {@009B072C}
begin
end;

procedure TXSoundItem.SetSoundName(const Value: string); {@009B074C}
begin
end;

procedure TXSoundItem.SetVolume(Value: Single); {@009B077C}
begin
end;

procedure TXSoundItem.Assign(Source: TPersistent); {@009B07A8}
begin
end;

procedure TXSoundItem.LoadFromBinStream(Stream: TStream); {@009B07E4}
begin
end;

procedure TXSoundItem.SaveToBinStream(Stream: TStream); {@009B0868}
begin
end;

procedure TXSoundItem.LoadFromStruct(Node: TOSWParserStruct); {@009B08B0}
begin
end;

procedure TXSoundItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('SoundName', FSoundName);
    AParserStruct.WriteAsSingle('Delay', FDelay);
    AParserStruct.WriteAsSingle('Volume', FVolume);
    AParserStruct.WriteAsInteger('Frequency', FFrequency);
  end;
end;

function TXSoundCollection.GetItems(Index: Integer): TXSoundItem; {@009B0A20}
begin
end;

function TXSoundCollection.GetItemByName(AName: string): TXSoundItem; {@009B0A48}
begin
end;

constructor TXSoundCollection.Create; {@009B0B08}
begin
end;

destructor TXSoundCollection.Destroy; {@009B0B54}
begin
end;

function TXSoundCollection.Add(AName: string): TXSoundItem; {@009B0B84}
begin
end;

procedure TXSoundCollection.SaveToBinStream(Stream: TStream); {@009B0BE8}
begin
end;

procedure TXSoundCollection.LoadFromStruct(Node: TOSWParserStruct); {@009B0C44}
begin
end;

procedure TXSoundCollection.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
    for I := 0 to Count - 1 do
      GetItems(I).SaveToStruct(AParserStruct.AddChild('*'));
end;

procedure TXSoundCollection.LoadFromBinStream(Stream: TStream); {@009B0CDC}
begin
end;

procedure TXSoundManager.SetSoundInterface(P0: TXSoundInterface); {@009B0D28}
begin
end;

function TXSoundManager.GetSoundInterface: TXSoundInterface; {@009B0DA8}
begin
end;

procedure TXSoundManager.SetActive(Value: Boolean); {@009B0DE4}
begin
end;

function TXSoundManager.GetActive: Boolean; {@009B0E18}
begin
end;

function TXSoundManager.GetActiveManager: TOSWSoundManager; {@009B0E30}
begin
end;

procedure TXSoundManager.SetMaxChannels(Value: Integer); {@009B0E38}
begin
end;

function TXSoundManager.GetMaxChannels: Integer; {@009B0E54}
begin
end;

procedure TXSoundManager.SetMasterVolume(P0: Single); {@009B0E6C}
begin
end;

function TXSoundManager.GetMasterVolume: Single; {@009B0E8C}
begin
end;

procedure TXSoundManager.SetListener(P0: TOSWBaseSceneObject); {@009B0EB0}
begin
end;

function TXSoundManager.GetListener: TOSWBaseSceneObject; {@009B0ECC}
begin
end;

procedure TXSoundManager.SetSoundEnvironment(ASoundEnvironment: TOSWSoundEnvironment); {@009B0EE4}
begin
end;

function TXSoundManager.GetSoundEnvironment: TOSWSoundEnvironment; {@009B0F00}
begin
end;

function TXSoundManager.GetOutputFrequency: Integer; {@009B0F18}
begin
end;

procedure TXSoundManager.SetOutputFrequency(Value: Integer); {@009B0F30}
begin
end;

function TXSoundManager.GetUpdateFrequency: Single; {@009B0F4C}
begin
end;

procedure TXSoundManager.SetUpdateFrequency(Value: Single); {@009B0F70}
begin
end;

function TXSoundManager.GetDistanceFactor: Single; {@009B0F90}
begin
end;

procedure TXSoundManager.SetDistanceFactor(Value: Single); {@009B0FB4}
begin
end;

function TXSoundManager.GetRollOffFactor: Single; {@009B0FD4}
begin
end;

procedure TXSoundManager.SetRollOffFactor(Value: Single); {@009B0FF8}
begin
end;

function TXSoundManager.GetDopplerFactor: Single; {@009B1018}
begin
end;

procedure TXSoundManager.SetDopplerFactor(Value: Single); {@009B103C}
begin
end;

function TXSoundManager.GetHeightFactor: Single; {@009B105C}
begin
end;

procedure TXSoundManager.SetHeightFactor(Value: Single); {@009B1080}
begin
end;

function TXSoundManager.GetScaleFactor: Single; {@009B109C}
begin
end;

procedure TXSoundManager.SetScaleFactor(Value: Single); {@009B10C0}
begin
end;

constructor TXSoundManager.Create; {@009B10DC}
begin
end;

destructor TXSoundManager.Destroy; {@009B1130}
begin
end;

procedure TXSoundManager.SetSoundGroupInfo(Index: Integer; const Info: TOSWSoundGroupInfo); {@009B116C}
begin
end;

procedure TXSoundManager.DoProgress(const AValue: TProgressTimes); {@009B118C}
begin
end;

procedure TXSoundManager.LoadFromFile(const FileName: string); {@009B11A8}
begin
end;

constructor TXAmbientThreadItem.Create(AOwner: TXAmbientThreadCollection); {@009B1518}
begin
end;

destructor TXAmbientThreadItem.Destroy; {@009B1604}
begin
end;

function TXAmbientThreadItem.GetIndex: Integer;
begin
  if FOwner <> nil then
    Result := FOwner.FItems.IndexOf(Self)
  else
    Result := -1;
end;

procedure TXAmbientThreadItem.DoProgress(DeltaTime: Double); {@009B1670}
begin
end;

procedure TXAmbientThreadItem.SetMute(Value: Boolean); {@009B198C}
begin
end;

procedure TXAmbientThreadItem.SetLoops(Value: Boolean); {@009B19A4}
begin
end;

procedure TXAmbientThreadItem.SetPause(Value: Boolean); {@009B1A18}
begin
end;

procedure TXAmbientThreadItem.SetPriority(Value: Integer); {@009B1A30}
begin
end;

procedure TXAmbientThreadItem.UpdateActiveSound; {@009B1A48}
begin
end;

function TXAmbientThreadItem.GetActiveSoundIndex: Integer; {@009B1B4C}
begin
end;

function TXAmbientThreadItem.GetActiveSoundName: string; {@009B1B60}
begin
end;

procedure TXAmbientThreadItem.SetActiveSound(Item: TXSoundItem); {@009B1B88}
begin
end;

procedure TXAmbientThreadItem.SetActiveSoundIndex(Index: Integer); {@009B1BA4}
begin
end;

procedure TXAmbientThreadItem.OnDelSound(Sender: TObject); {@009B1BDC}
begin
end;

procedure TXAmbientThreadItem.UpdateListener; {@009B1C84}
begin
end;

procedure TXAmbientThreadItem.UpdateSoundLibrary; {@009B1CD4}
begin
end;

constructor TXAmbientThreadCollection.Create; {@009B1CEC}
begin
end;

destructor TXAmbientThreadCollection.Destroy; {@009B1D34}
begin
end;

function TXAmbientThreadCollection.AddThread(AName: string): TXAmbientThreadItem; {@009B1D5C}
begin
end;

procedure TXAmbientThreadCollection.Clear; {@009B1DE8}
begin
end;

procedure TXAmbientThreadCollection.Delete(Index: Integer); {@009B1E18}
begin
end;

function TXAmbientThreadCollection.GetItem(Index: Integer): TXAmbientThreadItem; {@009B1EFC}
begin
end;

function TXAmbientThreadCollection.GetItemByName(AName: string): TXAmbientThreadItem; {@009B1F10}
begin
end;

function TXAmbientThreadCollection.GetListener: TOSWBaseSceneObject; {@009B1F90}
begin
end;

procedure TXAmbientThreadCollection.DoProgress(Sender: TObject; DeltaTime, NewTime: Double); {@009B1FA8}
begin
end;

procedure TXAmbientThreadCollection.SetSoundLibrary(Value: TXSoundLibrary); {@009B1FE0}
begin
end;

procedure TXAmbientThreadCollection.Assign(Value: TXAmbientThreadCollection); {@009B2014}
begin
end;

procedure TXAmbientThreadCollection.LoadFromBinStream(Stream: TStream); {@009B2024}
begin
end;

procedure TXAmbientThreadCollection.LoadFromStruct(Node: TOSWParserStruct); {@009B2070}
begin
end;

procedure TXAmbientThreadCollection.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
    for I := 0 to GetCount - 1 do
      if not GetItem(I).FDetached then
        GetItem(I).SaveToStruct(AParserStruct.AddChild('*'));
end;

procedure TXAmbientThreadCollection.SaveToBinStream(Stream: TStream); {@009B2118}
begin
end;

function TXAmbientThreadCollection.GetCount: Integer; {@009B2180}
begin
end;

procedure TXAmbientThreadItem.OnAddSound(Sender: TObject); {@009B2188}
begin
end;

procedure TXAmbientThreadItem.SetPlaying(Value, Fade: Boolean; FadeTime: Single); {@009B21AC}
begin
end;

procedure TXAmbientThreadItem.LoadFromBinStream(Stream: TStream); {@009B228C}
begin
end;

procedure TXAmbientThreadItem.LoadFromStruct(Node: TOSWParserStruct); {@009B2438}
begin
end;

procedure TXAmbientThreadItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FSounds.SaveToStruct(AParserStruct.AddChild('SoundCollection'));
    AParserStruct.WriteAsInteger('ActiveSoundIndex', GetActiveSoundIndex);
    AParserStruct.WriteAsString('ThreadName', FName);
    AParserStruct.WriteAsBoolean('Mute', FMute);
    AParserStruct.WriteAsBoolean('Pause', FPause);
    AParserStruct.WriteAsInteger('Priority', FPriority);
    AParserStruct.WriteAsBoolean('Loops', FLoop);
    AParserStruct.WriteAsBoolean('Playing', FPlaying);
    AParserStruct.WriteAsBoolean('DeferredDestroying', FField0273);
    AParserStruct.WriteAsSingle('RangeLow', FField0435);
    AParserStruct.WriteAsSingle('RangeHigh', FField0381);
    AParserStruct.WriteAsBoolean('RangeUse', FUseRanges);
    AParserStruct.WriteAsByte('RangeVolume', FCurrentRange);
  end;
end;

procedure TXAmbientThreadItem.SaveToBinStream(Stream: TStream); {@009B28B4}
begin
end;

procedure TXAmbientThreadItem.SetUseRange(Value: Boolean); {@009B298C}
begin
end;

procedure TXAmbientThreadItem.ResetDelay; {@009B29B4}
begin
end;

end.
