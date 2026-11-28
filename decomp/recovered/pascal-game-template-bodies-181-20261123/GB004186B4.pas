unit GB004186B4;
interface
const
  VAR_LOCALE_USER_DEFAULT = $400;
  VAR_NOTIMPL = HRESULT($80004001);
var
  dep_008F2FB4: array[Boolean] of HRESULT;
function dep_0040CB60(const S: string; out Value: Boolean): Boolean;
function BackupVarBoolFromStr(const strIn: WideString; LCID: Integer; dwFlags: Longint;
  out boolOut: WordBool): HRESULT; stdcall;
implementation
function dep_0040CB60(const S: string; out Value: Boolean): Boolean; begin Result := False; end;
function BackupVarBoolFromStr(const strIn: WideString; LCID: Integer; dwFlags: Longint;
  out boolOut: WordBool): HRESULT; stdcall;
var
  LBoolean: Boolean;
begin
  if LCID <> VAR_LOCALE_USER_DEFAULT then
    Result := VAR_NOTIMPL
  else
  begin
    Result := dep_008F2FB4[dep_0040CB60(strIn, LBoolean)];
    boolOut := LBoolean;
  end;
end;
end.
