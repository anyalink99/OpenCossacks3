unit GB00607758;
{$G+}
interface
uses SysUtils, Windows, GC00607758;
type
TRegistry = class(TObject)
  FCurrentKey: HKEY;
  FRootKey: HKEY;
  FLazyWrite: Boolean;
  constructor dep_00449F3C(AAccess: LongWord);
  procedure dep_00449FA4;
  procedure dep_00449FD4(Value: HKEY);
  function dep_0044A038(const Key: string; CanCreate: Boolean): Boolean;
  property LazyWrite: Boolean read FLazyWrite write FLazyWrite;
  property RootKey: HKEY read FRootKey write dep_00449FD4;
end;
TRegClass = class of TRegistry;
procedure dep_006074EC(Reg: TRegistry; const Name: string; var Value: string);
function dep_006075A8(Reg: TRegistry; const Name, Value: string): Boolean;
function sub_00607758(FileName: string): Boolean;
implementation
var dep_00449DF8: TRegClass;
constructor TRegistry.dep_00449F3C(AAccess: LongWord); begin end;
procedure TRegistry.dep_00449FA4; begin end;
procedure TRegistry.dep_00449FD4(Value: HKEY); begin end;
function TRegistry.dep_0044A038(const Key: string; CanCreate: Boolean): Boolean; begin Result := False; end;
procedure dep_006074EC(Reg: TRegistry; const Name: string; var Value: string); begin end;
function dep_006075A8(Reg: TRegistry; const Name, Value: string): Boolean; begin Result := False; end;
function sub_00607758(FileName: string): Boolean;
var
  Reg: TRegistry;
  Value, Key, Path: string;
  Opened: Boolean;
begin
  Result := False;
  Reg := dep_00449DF8.dep_00449F3C(KEY_READ or KEY_WRITE or $100);
  try
    if FileName = '' then
      Path := dep_00900034.ExeName
    else
      Path := FileName;
    Reg.LazyWrite := False;
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    Key := '\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers';
    Opened := Reg.dep_0044A038(Key, True);
    if Opened then
    begin
      dep_006074EC(Reg, Path, Value);
      if not SameText(Value, 'DisableNXShowUI') then
        Result := dep_006075A8(Reg, Path, 'DisableNXShowUI');
    end;
    Reg.dep_00449FA4;
  finally
    Reg.Free;
  end;
end;
end.
