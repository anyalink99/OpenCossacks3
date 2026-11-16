unit LanClient;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TPublicClientListView = class(TObject)
    function FindIndexById(ClientId: Integer): Integer;
    function FindIndexByNick(const Nick: AnsiString): Integer;
  end;
  TPublicServerView = class(TObject)
    Gap004: array[0..$77] of Byte;
    Clients: TPublicClientListView;
    function IsReady: Boolean;
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$67] of Byte;
    PublicServer: TPublicServerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;

function GetDMScriptRoot: TScriptRootView;
function LanPublicServerGetClientIndexByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetClientIndexByClientNick(const Nick: AnsiString): Integer; stdcall;
function LanPublicServerGetClientGamesPlayedByIndex(ClientIndex: Integer): Integer; stdcall;
function LanPublicServerGetClientGamesWinByIndex(ClientIndex: Integer): Integer; stdcall;
function LanPublicServerGetClientScoreByIndex(ClientIndex: Integer): Integer; stdcall;
function LanPublicServerGetClientPingtimeByIndex(ClientIndex: Integer): Integer; stdcall;
function LanPublicServerGetClientCountryByIndex(ClientIndex: Integer): AnsiString; stdcall;
function LanPublicServerGetClientInfoByIndex(ClientIndex: Integer): AnsiString; stdcall;
function LanPublicServerGetClientLastGamePlayedByIndex(ClientIndex: Integer): AnsiString; stdcall;
function LanPublicServerGetClientNickByIndex(ClientIndex: Integer): AnsiString; stdcall;
function LanPublicServerGetClientInfoToParserByIndex(ClientIndex, ParserHandle: Integer): Boolean; stdcall;
function LanPublicServerGetSessionIndexByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetSessionInfoToParserByIndex(SessionIndex, ParserHandle: Integer): Boolean; stdcall;
procedure LanPublicServerGetClientStatesByIndex(ClientIndex: Integer; var Online, Session, Master, Played: Boolean); stdcall;
function LanPublicServerGetClientGamesPlayedByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetClientGamesWinByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetClientScoreByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetClientPingtimeByClientID(ClientId: Integer): Integer; stdcall;
function LanPublicServerGetClientCountryByClientID(ClientId: Integer): AnsiString; stdcall;
function LanPublicServerGetClientInfoByClientID(ClientId: Integer): AnsiString; stdcall;
function LanPublicServerGetClientInfoToParserByClientID(ClientId, ParserHandle: Integer): Boolean; stdcall;
function LanPublicServerGetClientLastGamePlayedByClientID(ClientId: Integer): AnsiString; stdcall;
function LanPublicServerGetClientNickByClientID(ClientId: Integer): AnsiString; stdcall;
function LanPublicServerGetSessionInfoToParserByClientID(ClientId, ParserHandle: Integer): Boolean; stdcall;
procedure LanPublicServerGetClientStatesByClientID(ClientId: Integer; var Online, Session, Master, Played: Boolean); stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
function TPublicClientListView.FindIndexById(ClientId: Integer): Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TPublicClientListView.FindIndexByNick(const Nick: AnsiString): Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TPublicServerView.IsReady: Boolean;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientGamesPlayedByIndex(ClientIndex: Integer): Integer; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientGamesWinByIndex(ClientIndex: Integer): Integer; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientScoreByIndex(ClientIndex: Integer): Integer; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientPingtimeByIndex(ClientIndex: Integer): Integer; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientCountryByIndex(ClientIndex: Integer): AnsiString; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientInfoByIndex(ClientIndex: Integer): AnsiString; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientLastGamePlayedByIndex(ClientIndex: Integer): AnsiString; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientNickByIndex(ClientIndex: Integer): AnsiString; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetClientInfoToParserByIndex(ClientIndex, ParserHandle: Integer): Boolean; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetSessionIndexByClientID(ClientId: Integer): Integer; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
function LanPublicServerGetSessionInfoToParserByIndex(SessionIndex, ParserHandle: Integer): Boolean; stdcall;
begin raise Exception.Create('Retained native boundary'); end;
procedure LanPublicServerGetClientStatesByIndex(ClientIndex: Integer; var Online, Session, Master, Played: Boolean); stdcall;
begin raise Exception.Create('Retained native boundary'); end;

function LanPublicServerGetClientIndexByClientID(ClientId: Integer): Integer; stdcall;
begin
  if GetDMScriptRoot.SubManager.PublicServer.IsReady then
    Result:=GetDMScriptRoot.SubManager.PublicServer.Clients.FindIndexById(ClientId)
  else Result:=-1;
end;

function LanPublicServerGetClientIndexByClientNick(const Nick: AnsiString): Integer; stdcall;
begin
  if GetDMScriptRoot.SubManager.PublicServer.IsReady then
    Result:=GetDMScriptRoot.SubManager.PublicServer.Clients.FindIndexByNick(Nick)
  else Result:=-1;
end;

function LanPublicServerGetClientGamesPlayedByClientID(ClientId: Integer): Integer; stdcall;
begin Result:=LanPublicServerGetClientGamesPlayedByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientGamesWinByClientID(ClientId: Integer): Integer; stdcall;
begin Result:=LanPublicServerGetClientGamesWinByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientScoreByClientID(ClientId: Integer): Integer; stdcall;
begin Result:=LanPublicServerGetClientScoreByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientPingtimeByClientID(ClientId: Integer): Integer; stdcall;
begin Result:=LanPublicServerGetClientPingtimeByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientCountryByClientID(ClientId: Integer): AnsiString; stdcall;
begin Result:=LanPublicServerGetClientCountryByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientInfoByClientID(ClientId: Integer): AnsiString; stdcall;
begin Result:=LanPublicServerGetClientInfoByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientInfoToParserByClientID(ClientId, ParserHandle: Integer): Boolean; stdcall;
begin Result:=LanPublicServerGetClientInfoToParserByIndex(LanPublicServerGetClientIndexByClientID(ClientId),ParserHandle); end;
function LanPublicServerGetClientLastGamePlayedByClientID(ClientId: Integer): AnsiString; stdcall;
begin Result:=LanPublicServerGetClientLastGamePlayedByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetClientNickByClientID(ClientId: Integer): AnsiString; stdcall;
begin Result:=LanPublicServerGetClientNickByIndex(LanPublicServerGetClientIndexByClientID(ClientId)); end;
function LanPublicServerGetSessionInfoToParserByClientID(ClientId, ParserHandle: Integer): Boolean; stdcall;
begin Result:=LanPublicServerGetSessionInfoToParserByIndex(LanPublicServerGetSessionIndexByClientID(ClientId),ParserHandle); end;
procedure LanPublicServerGetClientStatesByClientID(ClientId: Integer; var Online, Session, Master, Played: Boolean); stdcall;
begin LanPublicServerGetClientStatesByIndex(LanPublicServerGetClientIndexByClientID(ClientId),Online,Session,Master,Played); end;
end.
