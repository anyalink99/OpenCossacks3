unit XUserProfile;

interface

uses Classes;

type
  TXUserProfile = class(TObject)
  public
    FProfileName: AnsiString;
    FProject: TObject;
    FSaves: TStringList;
    FReplays: TStringList;
    FCustoms: TStringList;
    FProfiles: TStringList;
    FStateMachine: TObject;
    FParserSelectUser: TObject;
  end;

implementation

end.
