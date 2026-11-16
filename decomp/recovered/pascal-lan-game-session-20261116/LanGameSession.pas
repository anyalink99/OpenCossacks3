unit LanGameSession;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TGameInfoView = class(TObject)
    Name, Map: AnsiString;
    MaxPlayers: Integer;
    Gap010: array[0..$17] of Byte;
    SessionId: Integer;
  end;
  TSessionManagerView = class(TObject)
    Gap004: array[0..$1f] of Byte;
    GameInfo: TGameInfoView;
    procedure CreateGame(const Password: AnsiString);
    procedure JoinGame(const Password, Host: AnsiString; Spec: Boolean);
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$67] of Byte;
    RecordManager: TSessionManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
procedure LanCreateGame(const GamePsw, GameName, Map: AnsiString; MaxPlayers: Integer); stdcall;
procedure LanRecreateGame(const GamePsw, GameName, Map: AnsiString; MaxPlayers, SessionId: Integer); stdcall;
procedure LanJoinGame(const Password, Host: AnsiString; Spec: Boolean); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Native root'); end;
procedure TSessionManagerView.CreateGame(const Password: AnsiString);
begin raise Exception.Create('Native create'); end;
procedure TSessionManagerView.JoinGame(const Password, Host: AnsiString; Spec: Boolean);
begin raise Exception.Create('Native join'); end;
procedure LanCreateGame(const GamePsw, GameName, Map: AnsiString; MaxPlayers: Integer); stdcall;
begin
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.MaxPlayers:=MaxPlayers;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.Map:=Map;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.Name:=GameName;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.SessionId:=0;
  GetDMScriptRoot.SubManager.RecordManager.CreateGame(GamePsw);
end;
procedure LanRecreateGame(const GamePsw, GameName, Map: AnsiString; MaxPlayers, SessionId: Integer); stdcall;
begin
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.MaxPlayers:=MaxPlayers;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.Map:=Map;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.Name:=GameName;
  GetDMScriptRoot.SubManager.RecordManager.GameInfo.SessionId:=-SessionId;
  GetDMScriptRoot.SubManager.RecordManager.CreateGame(GamePsw);
end;
procedure LanJoinGame(const Password, Host: AnsiString; Spec: Boolean); stdcall;
begin GetDMScriptRoot.SubManager.RecordManager.JoinGame(Password,Host,Spec); end;
end.
