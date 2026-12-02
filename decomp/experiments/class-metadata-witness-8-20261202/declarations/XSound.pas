unit XSound;

{ Declarations of the native unit XSound (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes, OSWSound;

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

implementation

procedure TXSoundItem.dep_00834B68(Value: Single); begin end;
procedure TXSoundItem.dep_00834BAC(Value: Integer); begin end;
procedure TXSoundItem.dep_00834BCC(Value: String); begin end;
procedure TXSoundItem.dep_00834BFC(Value: Single); begin end;

end.
