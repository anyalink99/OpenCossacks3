unit LanSelect;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TPublicServerView = class(TObject)
    procedure SelectChats(FriendId, Limit, Offset, Status: Integer);
    procedure SelectClans(ClanId, Limit, Offset, SortOrder: Integer);
    procedure SelectMembers(UserId, ClanId, Limit, Offset: Integer);
    procedure GetClientSocketHost(var Host: AnsiString);
    function GetClientSocketPort: Word;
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
procedure LanPublicServerSelectChats(FriendId, Limit, Offset, Status: Integer); stdcall;
procedure LanPublicServerSelectClans(ClanId, Limit, Offset, SortOrder: Integer); stdcall;
procedure LanPublicServerSelectMembers(UserId, ClanId, Limit, Offset: Integer); stdcall;
function LanPublicServerGetClientSocketHost: AnsiString; stdcall;
function LanPublicServerGetClientSocketPort: Integer; stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
procedure TPublicServerView.SelectChats(FriendId, Limit, Offset, Status: Integer);
begin raise Exception.Create('Retained native chat selection'); end;
procedure TPublicServerView.SelectClans(ClanId, Limit, Offset, SortOrder: Integer);
begin raise Exception.Create('Retained native clan selection'); end;
procedure TPublicServerView.SelectMembers(UserId, ClanId, Limit, Offset: Integer);
begin raise Exception.Create('Retained native member selection'); end;
procedure TPublicServerView.GetClientSocketHost(var Host: AnsiString);
begin raise Exception.Create('Retained native socket host'); end;
function TPublicServerView.GetClientSocketPort: Word;
begin raise Exception.Create('Retained native socket port'); end;

procedure LanPublicServerSelectChats(FriendId, Limit, Offset, Status: Integer); stdcall;
begin GetDMScriptRoot.SubManager.PublicServer.SelectChats(FriendId,Limit,Offset,Status); end;
procedure LanPublicServerSelectClans(ClanId, Limit, Offset, SortOrder: Integer); stdcall;
begin GetDMScriptRoot.SubManager.PublicServer.SelectClans(ClanId,Limit,Offset,SortOrder); end;
procedure LanPublicServerSelectMembers(UserId, ClanId, Limit, Offset: Integer); stdcall;
begin GetDMScriptRoot.SubManager.PublicServer.SelectMembers(UserId,ClanId,Limit,Offset); end;
function LanPublicServerGetClientSocketHost: AnsiString; stdcall;
begin GetDMScriptRoot.SubManager.PublicServer.GetClientSocketHost(Result); end;
function LanPublicServerGetClientSocketPort: Integer; stdcall;
begin Result:=GetDMScriptRoot.SubManager.PublicServer.GetClientSocketPort; end;
end.
