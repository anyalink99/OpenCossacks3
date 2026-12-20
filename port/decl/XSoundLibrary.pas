unit XSoundLibrary;
{$I oc3.inc}

{ Classes of the native unit XSoundLibrary (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWSound;

type
  TXSoundLibraryCollection = class(TCollection);

type
  TXSoundLibrary = class(TOSWSoundLibrary)
  private
    FNameLibrary: String;
    FFileNameLibrary: String;
  published
    property NameLibrary: String read FNameLibrary write FNameLibrary;
    property FileNameLibrary: String read FFileNameLibrary write FFileNameLibrary;
  end;

  TXSoundLibraryItem = class(TCollectionItem)
  private
    FSoundLibrary: TXSoundLibrary;
    function dep_00861E94: String;
    procedure dep_00861EAC(Value: String);
    procedure dep_00861EC4(Value: TXSoundLibrary);
    function dep_00861ED0: String;
    procedure dep_00861EE8(Value: String);
  published
    property NameLibrary: String read dep_00861E94 write dep_00861EAC;
    property FileNameLibrary: String read dep_00861ED0 write dep_00861EE8;
    property SoundLibrary: TXSoundLibrary read FSoundLibrary write dep_00861EC4;
  end;

implementation

function TXSoundLibraryItem.dep_00861E94: String; begin end;
procedure TXSoundLibraryItem.dep_00861EAC(Value: String); begin end;
procedure TXSoundLibraryItem.dep_00861EC4(Value: TXSoundLibrary); begin end;
function TXSoundLibraryItem.dep_00861ED0: String; begin end;
procedure TXSoundLibraryItem.dep_00861EE8(Value: String); begin end;

end.
