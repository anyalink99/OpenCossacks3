unit XLanCommands;

interface

type
  TAuthenticationResult = (arOk, arInvClient, arBanned, arInvCDKey, arInvCoreVersion,
    arInvDataVersion, arInvData); // @size $01
  TLanEvent = (
    leFORSE_INTEGER = -1, leNone, leReady, leTerminated, leDisconnect, leConnect, leError, leParser, leClientInfo,
    leServerInfo, leLocalSrvList, leShutdown, leShellGetAuth, leShellValidEmail,
    leShellInvalidEmail, leShellLogged, leShellCoreVersionFailed, leShellDataVersionFailed,
    leShellAuthClientFailed, leShellAuthBannedFailed, leShellAuthCDKeyFailed,
    leShellRegClientFailed, leShellRegCDKeyFailed, leShellRegDataFailed, leShellMessage,
    leShellSessionMessage, leShellSessionCreate, leShellSessionJoin, leShellSessionLock,
    leShellSessionClose, leShellSessionLeave, leShellSessionInfo, leShellSessionKick,
    leShellClientInfo, leShellClientConnected, leShellClientDisconnected, leShellClientUpdateInfo,
    leShellUpdateTopList, leSessionParser, leShellServerInfo, leInvalidSynch, leGenerate,
    leLoaded, leSessionRecreate, leSessionRejoin, lePingInfo, leSelectFriends, leSelectChats,
    leSelectClans, leSelectMembers, leSelectAdmins, leSelectStats, leGetSessions,
    leChecksumFailed); // @size $01
  TServerClientState = (scsOnline, scsSession, scsMaster, scsPlayed); // @size $01
  TServerClientStates = set of TServerClientState; // @size $01

const
  cTServerClientState: array[TServerClientState] of AnsiString = ('scsOnline', 'scsSession', 'scsMaster', 'scsPlayed'); // @addr $8F719C @indirect $8FC054

  cLTSCommand: array[0..86] of AnsiString = ( // @addr $8F71AC
    'cLTS_SHELL_CONSOLE', 'cLTS_CMD_PING', 'cLTS_CMD_SERVER_CLIENTINFO',
    'cLTS_CMD_USER_CLIENTINFO', 'cLTS_CMD_SERVER_SESSION_MSG', 'cLTS_CMD_USER_SESSION_MSG',
    'cLTS_CMD_SERVER_MESSAGE', 'cLTS_CMD_USER_MESSAGE', 'cLTS_CMD_SERVER_REGISTER',
    'cLTS_CMD_USER_REGISTER', 'cLTS_CMD_SERVER_AUTHENTICATE', 'cLTS_CMD_USER_AUTHENTICATE',
    'cLTS_CMD_SERVER_SESSION_CREATE', 'cLTS_CMD_USER_SESSION_CREATE', 'cLTS_CMD_SERVER_SESSION_JOIN',
    'cLTS_CMD_USER_SESSION_JOIN', 'cLTS_CMD_SERVER_SESSION_LEAVE', 'cLTS_CMD_USER_SESSION_LEAVE',
    'cLTS_CMD_SERVER_SESSION_LOCK', 'cLTS_CMD_USER_SESSION_LOCK', 'cLTS_CMD_SERVER_SESSION_INFO',
    'cLTS_CMD_USER_SESSION_INFO', 'cLTS_CMD_USER_CONNECTED', 'cLTS_CMD_USER_DISCONNECTED',
    'cLTS_CMD_SERVER_USER_EXIST', 'cLTS_CMD_USER_USER_EXIST', 'cLTS_CMD_SERVER_SESSION_UPDATE',
    'cLTS_CMD_SERVER_SESSION_CLIENT_UPDATE', 'cLTS_CMD_USER_SESSION_CLIENT_UPDATE', 'cLTS_CMD_SERVER_VERSION_INFO',
    'cLTS_CMD_USER_VERSION_INFO', 'cLTS_CMD_SERVER_SESSION_CLOSE', 'cLTS_CMD_USER_SESSION_CLOSE',
    'cLTS_CMD_SERVER_GET_TOP_USERS', 'cLTS_CMD_USER_GET_TOP_USERS', 'cLTS_CMD_SERVER_UPDATE_INFO',
    'cLTS_CMD_USER_UPDATE_INFO', 'cLTS_CMD_SERVER_SESSION_KICK', 'cLTS_CMD_USER_SESSION_KICK',
    'cLTS_CMD_SERVER_SESSION_CLSCORE', 'cLTS_CMD_USER_SESSION_CLSCORE', 'cLTS_CMD_SERVER_FORGOT_PSW',
    'cLTS_CMD_SERVER_SESSION_WRONG_CLOSE', 'cLTS_CMD_SERVER_SESSION_PARSER', 'cLTS_CMD_USER_SESSION_PARSER',
    'cLTS_CMD_USER_SESSION_RECREATE', 'cLTS_CMD_USER_SESSION_REJOIN', 'cLTS_CMD_SERVER_PING_TEST',
    'cLTS_CMD_USER_PING_TEST', 'cLTS_CMD_SERVER_SESSION_REJOIN', 'cLTS_CMD_SERVER_SELECT_FRIENDS',
    'cLTS_CMD_USER_SELECT_FRIENDS', 'cLTS_CMD_SERVER_UPDATE_FRIENDS', 'cLTS_CMD_SERVER_DELETE_FRIENDS',
    'cLTS_CMD_SERVER_SELECT_CHATS', 'cLTS_CMD_USER_SELECT_CHATS', 'cLTS_CMD_SERVER_INSERT_CHATS',
    'cLTS_CMD_SERVER_UPDATE_CHATS', 'cLTS_CMD_SERVER_DELETE_CHATS', 'cLTS_CMD_SERVER_SELECT_CLANS',
    'cLTS_CMD_USER_SELECT_CLANS', 'cLTS_CMD_SERVER_INSERT_CLANS', 'cLTS_CMD_SERVER_UPDATE_CLANS',
    'cLTS_CMD_SERVER_DELETE_CLANS', 'cLTS_CMD_SERVER_SELECT_MEMBERS', 'cLTS_CMD_USER_SELECT_MEMBERS',
    'cLTS_CMD_SERVER_INSERT_MEMBERS', 'cLTS_CMD_SERVER_DELETE_MEMBERS', 'cLTS_CMD_SERVER_SELECT_ADMINS',
    'cLTS_CMD_USER_SELECT_ADMINS', 'cLTS_CMD_SERVER_UPDATE_ADMINS', 'cLTS_CMD_SERVER_DELETE_ADMINS',
    'cLTS_CMD_SERVER_BANNING_ADMINS', 'cLTS_CMD_SERVER_RESERV0_ADMINS', 'cLTS_CMD_SERVER_RESERV1_ADMINS',
    'cLTS_CMD_SERVER_RESERV2_ADMINS', 'cLTS_CMD_SERVER_SELECT_STATS', 'cLTS_CMD_USER_SELECT_STATS',
    'cLTS_CMD_SERVER_UPDATE_STATS', 'cLTS_CMD_SERVER_DELETE_STATS', 'cLTS_CMD_SERVER_GET_SESSIONS',
    'cLTS_CMD_USER_GET_SESSIONS', 'cLTS_CMD_SERVER_PING_LOCK', 'cLTS_CMD_SERVER_PING_UNLOCK',
    'cLTS_CMD_SERVER_CHECKSUM', 'cLTS_CMD_USER_CHECKSUM', 'cLTS_CMD_USER_CHECKSUM_FAILED');

function LocalIPAddress: Cardinal; // @addr $5A3D98
function LocalHost: AnsiString; // @addr $5A3DA0

implementation

uses SysUtils, {$IFDEF LINUX}Sockets{$ELSE}WinSock{$ENDIF};

var
  LocalHostAddress: Cardinal; // @addr $903DD8
  LocalHostName: AnsiString; // @addr $903DDC
  {$IFNDEF LINUX}
  HostSocketData: TWSAData; // @addr $903DE0
  ResolvedAddress: TSockAddrIn; // @addr $903F70
  {$ENDIF}

{ @routine $5A3D98 LocalIPAddress }
function LocalIPAddress: Cardinal;
begin
  Result := LocalHostAddress;
end;
{ @end $5A3D98 }

{ @routine $5A3DA0 LocalHost }
function LocalHost: AnsiString;
begin
  Result := LocalHostName;
end;
{ @end $5A3DA0 }

// @unit-initialization $5A3E18
// @unit-finalization $5A3DB4
initialization
  {$IFDEF LINUX}
  LocalHostName := '127.0.0.1';
  LocalHostAddress := StrToHostAddr(LocalHostName).s_addr;
  {$ELSE}
  if WSAStartup($0101, HostSocketData) = 0 then
  begin
    LocalHostName := 'localhost';
    SetLength(LocalHostName, 255);
    LocalHostAddress := 0;
    if gethostname(@LocalHostName[1], Length(LocalHostName)) = 0 then
    begin
      LocalHostName := Copy(LocalHostName, 1, StrLen(PChar(LocalHostName)));
      with gethostbyname(PChar(LocalHostName))^ do
        if @h_name <> nil then
        begin
          ResolvedAddress.sin_addr.S_addr := PInteger(h_addr_list^)^;
          LocalHostAddress := ResolvedAddress.sin_addr.S_addr;
        end;
    end;
    WSACleanup;
  end;
  {$ENDIF}
finalization
end.
