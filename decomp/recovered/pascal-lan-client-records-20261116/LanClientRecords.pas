unit LanClientRecords;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TClientRecordView = class(TObject)
    PlayerName, Name: AnsiString;
    Spec: Boolean;
    Gap00D: array[0..2] of Byte;
    ClientId: Integer;
  end;
  TClientRecordManagerView = class(TObject)
    function Count: Integer;
    function Item(Index: Integer): TClientRecordView;
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$67] of Byte;
    RecordManager: TClientRecordManagerView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;
function GetDMScriptRoot: TScriptRootView;
function LanGetClientHostByIndex(Index: Integer): AnsiString; stdcall;
function LanGetClientIDByIndex(Index: Integer): Integer; stdcall;
function LanGetClientNameByIndex(Index: Integer): AnsiString; stdcall;
function LanGetClientPlayerNameByIndex(Index: Integer): AnsiString; stdcall;
function LanGetClientSpecByIndex(Index: Integer): Boolean; stdcall;
procedure LanSetClientPlayerNameByIndex(Index: Integer; const Name: AnsiString); stdcall;
implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native root'); end;
function TClientRecordManagerView.Count: Integer;
begin raise Exception.Create('Retained native count'); end;
function TClientRecordManagerView.Item(Index: Integer): TClientRecordView;
begin raise Exception.Create('Retained native item lookup'); end;
function LanGetClientHostByIndex(Index: Integer): AnsiString; stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    Result:=GetDMScriptRoot.SubManager.RecordManager.Item(Index).Name
  else Result:='';
end;
function LanGetClientIDByIndex(Index: Integer): Integer; stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    Result:=GetDMScriptRoot.SubManager.RecordManager.Item(Index).ClientId
  else Result:=0;
end;
function LanGetClientNameByIndex(Index: Integer): AnsiString; stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    Result:=GetDMScriptRoot.SubManager.RecordManager.Item(Index).Name
  else Result:='';
end;
function LanGetClientPlayerNameByIndex(Index: Integer): AnsiString; stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    Result:=GetDMScriptRoot.SubManager.RecordManager.Item(Index).PlayerName
  else Result:='';
end;
function LanGetClientSpecByIndex(Index: Integer): Boolean; stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    Result:=GetDMScriptRoot.SubManager.RecordManager.Item(Index).Spec
  else Result:=False;
end;
procedure LanSetClientPlayerNameByIndex(Index: Integer; const Name: AnsiString); stdcall;
begin
  if Cardinal(Index)<GetDMScriptRoot.SubManager.RecordManager.Count then
    GetDMScriptRoot.SubManager.RecordManager.Item(Index).PlayerName:=Name;
end;
end.
