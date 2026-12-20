unit XSound;
{$I oc3.inc}

{ Declarations of the native unit XSound (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes, OSWSound, OSWScene, XSoundLibrary, OSWPersistentClasses;

type
  TXSoundItem = class(TCollectionItem)
  private
    FChanges: TOSWSoundSourceChanges;
    FSoundName: String;
    FDelay: Single;
    FVolume: Single;
    FFrequency: Integer;
    procedure dep_00834B68(Value: Single);
    procedure dep_00834BAC(Value: Integer);
    procedure dep_00834BCC(Value: String);
    procedure dep_00834BFC(Value: Single);
  published
    property SoundName: String read FSoundName write dep_00834BCC;
    property Delay: Single read FDelay write dep_00834B68;
    property Volume: Single read FVolume write dep_00834BFC;
    property Frequency: Integer read FFrequency write dep_00834BAC;
    property Changes: TOSWSoundSourceChanges read FChanges;
  end;

type
  { Eighth route (class-metadata-witness-8): IDR method prefix XSound; SetSoundInterface stores the one-byte
    sound interface kind. Methods are outside this description. }
  TXSoundManager = class(TObject)
  private
    FSoundInterface: Byte;
  end;

  { Eighth route: the two item events Notify calls (before removing, after adding an item). }
  TXSoundCollection = class(TCollection)
  private
    FOnRemoveItem: TNotifyEvent;
    FOnAddItem: TNotifyEvent;
  end;

type
  TXAmbientThreadCollection = class;

  { Tenth route (class-metadata-witness-10): the scene object that plays the volume sounds of a sound library. Its
    four published properties have installed static accessors (dep_<VA> boundaries); each field is named F + the
    property whose installed getter reads it. }
  TXSoundVolumes = class(TOSWBaseSceneObject)
  private
    FSoundLibrary: TXSoundLibrary;
    FPlaying: Boolean;
    FMute: Boolean;
    FPause: Boolean;
    function dep_00834564: TXSoundLibrary;
    procedure dep_0083456C(Value: TXSoundLibrary);
    function dep_008345BC: Boolean;
    procedure dep_008345C4(Value: Boolean);
    function dep_00834614: Boolean;
    procedure dep_0083461C(Value: Boolean);
    function dep_0083466C: Boolean;
    procedure dep_00834674(Value: Boolean);
  published
    property SoundLibrary: TXSoundLibrary read dep_00834564 write dep_0083456C;
    property Playing: Boolean read dep_008345BC write dep_008345C4;
    property Mute: Boolean read dep_00834614 write dep_0083461C;
    property Pause: Boolean read dep_0083466C write dep_00834674;
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXAmbientThreadItem = class(TObject)
  private
    FName: String; { 04 }
    FSounds: TXSoundCollection; { 08 }
    FEmitter: TOSWBSoundEmitter; { 0C }
    FPlaying: Boolean; { 10 }
    FMute: Boolean; { 11 }
    FPause: Boolean; { 12 }
    FLoop: Boolean; { 13 }
    FPriority: Integer; { 14 }
    FField0273: Boolean; { 18 }
    FField0688: Double; { 20 }
    FActiveSound: TXSoundItem; { 28 }
    FOwner: TXAmbientThreadCollection; { 2C }
    FField0435: Single; { 30 }
    FField0381: Single; { 34 }
    FUseRanges: Boolean; { 38 }
    FCurrentRange: Byte; { 39 }
    FFadeIn: Boolean; { 3A }
    FFadeTime: Single; { 3C }
    FDetached: Boolean; { 40 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXAmbientThreadCollection = class(TObject)
  private
    FProject: TObject; { 04 }
    FClearing: Boolean; { 08 }
    FItems: TPersistentObjectList; { 0C }
    FLibrary: TXSoundLibrary; { 10 }
  end;


implementation

procedure TXSoundItem.dep_00834B68(Value: Single); begin end;
procedure TXSoundItem.dep_00834BAC(Value: Integer); begin end;
procedure TXSoundItem.dep_00834BCC(Value: String); begin end;
procedure TXSoundItem.dep_00834BFC(Value: Single); begin end;
function TXSoundVolumes.dep_00834564: TXSoundLibrary; begin Result := nil; end;
procedure TXSoundVolumes.dep_0083456C(Value: TXSoundLibrary); begin end;
function TXSoundVolumes.dep_008345BC: Boolean; begin Result := False; end;
procedure TXSoundVolumes.dep_008345C4(Value: Boolean); begin end;
function TXSoundVolumes.dep_00834614: Boolean; begin Result := False; end;
procedure TXSoundVolumes.dep_0083461C(Value: Boolean); begin end;
function TXSoundVolumes.dep_0083466C: Boolean; begin Result := False; end;
procedure TXSoundVolumes.dep_00834674(Value: Boolean); begin end;

end.
