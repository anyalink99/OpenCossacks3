unit XConfig;

interface

uses OSWSerializer;

type
  TXConfig = class(TObject) // @size $10
  public
    FParser: TOSWParserEx; // @offset $04
    ProfileName: AnsiString; // @offset $08
    UseGameDirectory: Boolean; // @offset $0C
    constructor Create; virtual; // @addr $8E7E74 @slot $00
    destructor Destroy; override; // @addr $8E7EB0
    function GenerateEngineFile(EngineFile, GameFile: AnsiString): Boolean; // @addr $8E7EE0
    function GenerateResourceFile(FileName: AnsiString): Boolean; // @addr $8E8034
    function LoadConfig(const FileName: AnsiString): Boolean; // @addr $8E8104
    function GetGameCount: Integer; // @addr $8E8110
    function GetGameStructByIndex(Index: Integer): TOSWParserStruct; // @addr $8E8314
    function GetFormVisibleCount: Integer; // @addr $8E815C
    function GetFormClickCount: Integer; // @unbound
    function GetFormVisibleStructByIndex(Index: Integer): TOSWParserStruct; // @addr $8E8254
    function GetFormClickStructByIndex(Index: Integer): TOSWParserStruct; // @unbound
    function GetEngineCount: Integer; // @addr $8E81B4
    function GetEngineStructByIndex(Index: Integer): TOSWParserStruct; // @addr $8E82B8
    function GetResourceCount: Integer; // @addr $8E8204
    function GetResourceStructByIndex(Index: Integer): TOSWParserStruct; // @addr $8E836C
    function DataFileName: AnsiString; // @addr $8E83C8
    function EngineFileName: AnsiString; // @addr $8E84A4
    function ResourceFileName: AnsiString; // @addr $8E8580
    function FormWidth: Integer; // @addr $8E8630
    function FormHeight: Integer; // @addr $8E8668
    function GetUltraMinLevel: Integer; // @addr $8E86E4
    function GetUltraMinVideoPoint: Integer; // @addr $8E8730
    function GetUltraMinVideoPointSM20: Integer; // @addr $8E8780
    function GetHighMinLevel: Integer; // @addr $8E87D4
    function GetHighMinVideoPoint: Integer; // @addr $8E8820
    function GetHighMinVideoPointSM20: Integer; // @addr $8E8870
    function GetMediumMinLevel: Integer; // @addr $8E88C4
    function GetMediumMinVideoPoint: Integer; // @addr $8E8910
    function GetMediumMinVideoPointSM20: Integer; // @addr $8E8960
    function FormLocale: AnsiString; // @addr $8E86A4
    function GetLowMinLevel: Integer; // @unbound
    function GetLowMinVideoPoint: Integer; // @unbound
    function GetLowMinVideoPointSM20: Integer; // @unbound
    procedure ApplyProperty(const Name, Value: AnsiString); // @addr $8E89B4
    procedure ApplyEngineProperty(const Name, Value, Suffix: AnsiString); // @addr $8E89E4
    procedure ApplyGameProperty(const Name, Value: AnsiString); // @addr $8E8C04
    procedure ApplyResourceProperty(const Name, Value: AnsiString); // @addr $8E8E10
    function GetFormClick: TOSWParserStruct; // @addr $8E9020
    function GetFormVisible: TOSWParserStruct; // @unbound
    function GetEngineStatic: TOSWParserStruct; // @addr $8E906C
    function GetGameStatic: TOSWParserStruct; // @addr $8E90B4
    function GetGameLocale: TOSWParserStruct; // @addr $8E90F8
    function GetResourceStatic: TOSWParserStruct; // @addr $8E913C
  end;

implementation

uses OSWCrossPlatform, SysUtils;

const
{$IFDEF LINUX}
  LocalProfilesRoot = 'data/profiles/';
{$ELSE}
  LocalProfilesRoot = '.\data\profiles\';
{$ENDIF}

{ @routine $8E7E74 TXConfig_Create }
constructor TXConfig.Create;
begin
  FParser := TOSWParserEx.Create;
end;
{ @end $8E7E74 }

{ @routine $8E7EB0 TXConfig_Destroy }
destructor TXConfig.Destroy;
begin
  FParser.Free;
  inherited Destroy;
end;
{ @end $8E7EB0 }

{ @routine $8E7EE0 TXConfig_GenerateEngineFile }
function TXConfig.GenerateEngineFile(EngineFile, GameFile: AnsiString): Boolean;
var
  Document: TOSWParserEx;
begin
  if EngineFile = '' then EngineFile := EngineFileName;
  if GameFile = '' then GameFile := DataFileName;
  Document := TOSWParserEx.Create;
  if not Document.LoadFromFile(EngineFile) then Document.AddSection(nil, '', '', '');
  Document.GetSection(0).AddChild('Engine').Assign(GetEngineStatic, True);
  Document.SaveToFile(EngineFile);
  Document.Clear;
  if not Document.LoadFromFile(GameFile) then Document.AddSection(nil, '', '', '');
  Document.GetSection(0).AddChild('Variables').Assign(GetGameStatic, True);
  Document.SaveToFile(GameFile);
  Document.Free;
  Result := True;
end;
{ @end $8E7EE0 }

{ @routine $8E8034 TXConfig_GenerateResourceFile }
function TXConfig.GenerateResourceFile(FileName: AnsiString): Boolean;
var
  Document: TOSWParserEx;
begin
  if FileName = '' then FileName := ResourceFileName;
  Document := TOSWParserEx.Create;
  Document.AddSection(nil, '', '', '');
  Document.GetSection(0).Assign(GetResourceStatic, True);
  Document.GetSection(0).WriteAsString('ProfileName', ProfileName);
  if FileName <> '' then Document.SaveToFile(FileName);
  Document.Free;
  Result := True;
end;
{ @end $8E8034 }

{ @routine $8E8104 TXConfig_LoadConfig }
function TXConfig.LoadConfig(const FileName: AnsiString): Boolean;
begin
  Result := FParser.LoadFromFile(FileName);
end;
{ @end $8E8104 }

{ @routine $8E8110 TXConfig_GetGameCount }
function TXConfig.GetGameCount: Integer;
var
  Group: TOSWParserStruct;
begin
  Result := 0;
  if FParser.GetCount <> 0 then
  begin
    Group := FParser.GetSection(0).GetChild('game.config');
    if Group <> nil then Result := Group.GetCount;
  end;
end;
{ @end $8E8110 }

{ @routine $8E815C TXConfig_GetFormVisibleCount }
function TXConfig.GetFormVisibleCount: Integer;
var
  Group: TOSWParserStruct;
begin
  Result := 0;
  if FParser.GetCount <> 0 then
  begin
    Group := FParser.GetSection(0).GetChild('resource.form.visible');
    if Group <> nil then Result := Group.GetCount;
  end;
end;
{ @end $8E815C }

function TXConfig.GetFormClickCount: Integer;
var
  Group: TOSWParserStruct;
begin
  Result := 0;
  if FParser.GetCount <> 0 then
  begin
    Group := FParser.GetSection(0).GetChild('resource.form.click');
    if Group <> nil then Result := Group.GetCount;
  end;
end;

{ @routine $8E81B4 TXConfig_GetEngineCount }
function TXConfig.GetEngineCount: Integer;
var
  Group: TOSWParserStruct;
begin
  Result := 0;
  if FParser.GetCount <> 0 then
  begin
    Group := FParser.GetSection(0).GetChild('engine.config');
    if Group <> nil then Result := Group.GetCount;
  end;
end;
{ @end $8E81B4 }

{ @routine $8E8204 TXConfig_GetResourceCount }
function TXConfig.GetResourceCount: Integer;
var
  Group: TOSWParserStruct;
begin
  Result := 0;
  if FParser.GetCount <> 0 then
  begin
    Group := FParser.GetSection(0).GetChild('resource.config');
    if Group <> nil then Result := Group.GetCount;
  end;
end;
{ @end $8E8204 }

{ @routine $8E8254 TXConfig_GetFormVisibleStructByIndex }
function TXConfig.GetFormVisibleStructByIndex(Index: Integer): TOSWParserStruct;
var
  Group: TOSWParserStruct;
begin
  Result := nil;
  Group := FParser.GetSection(0).GetChild('resource.form.visible');
  if (Group <> nil) and (Index < Group.GetCount) and (Index >= 0) then
    Result := Group.GetChildByIndex(Index);
end;
{ @end $8E8254 }

function TXConfig.GetFormClickStructByIndex(Index: Integer): TOSWParserStruct;
var
  Group: TOSWParserStruct;
begin
  Result := nil;
  Group := FParser.GetSection(0).GetChild('resource.form.click');
  if (Group <> nil) and (Index < Group.GetCount) and (Index >= 0) then
    Result := Group.GetChildByIndex(Index);
end;

{ @routine $8E82B8 TXConfig_GetEngineStructByIndex }
function TXConfig.GetEngineStructByIndex(Index: Integer): TOSWParserStruct;
var
  Group: TOSWParserStruct;
begin
  Result := nil;
  Group := FParser.GetSection(0).GetChild('engine.config');
  if (Group <> nil) and (Index < Group.GetCount) and (Index >= 0) then
    Result := Group.GetChildByIndex(Index);
end;
{ @end $8E82B8 }

{ @routine $8E8314 TXConfig_GetGameStructByIndex }
function TXConfig.GetGameStructByIndex(Index: Integer): TOSWParserStruct;
var
  Group: TOSWParserStruct;
begin
  Result := nil;
  Group := FParser.GetSection(0).GetChild('game.config');
  if (Group <> nil) and (Index < Group.GetCount) and (Index >= 0) then
    Result := Group.GetChildByIndex(Index);
end;
{ @end $8E8314 }

{ @routine $8E836C TXConfig_GetResourceStructByIndex }
function TXConfig.GetResourceStructByIndex(Index: Integer): TOSWParserStruct;
var
  Group: TOSWParserStruct;
begin
  Result := nil;
  Group := FParser.GetSection(0).GetChild('resource.config');
  if (Group <> nil) and (Index < Group.GetCount) and (Index >= 0) then
    Result := Group.GetChildByIndex(Index);
end;
{ @end $8E836C }

{ @routine $8E83C8 TXConfig_DataFileName }
function TXConfig.DataFileName: AnsiString;
begin
  if UseGameDirectory then
    Result := LocalProfilesRoot + ProfileName + '\' + 'profile.dat'
  else
    Result := OSWGetAppSaveDirectoryPath + 'profiles\' + ProfileName + '\' + 'profile.dat';
end;
{ @end $8E83C8 }

{ @routine $8E84A4 TXConfig_EngineFileName }
function TXConfig.EngineFileName: AnsiString;
begin
  if UseGameDirectory then
    Result := LocalProfilesRoot + ProfileName + '\' + 'profile.cfg'
  else
    Result := OSWGetAppSaveDirectoryPath + 'profiles\' + ProfileName + '\' + 'profile.cfg';
end;
{ @end $8E84A4 }

{ @routine $8E8580 TXConfig_ResourceFileName }
function TXConfig.ResourceFileName: AnsiString;
begin
  Result := '';
  if FParser.GetCount <> 0 then
  begin
    Result := FParser.GetSection(0).ReadAsString('resource.default', '');
    if not UseGameDirectory then Result := OSWGetAppSaveDirectoryPath + ExtractFileName(Result);
  end;
end;
{ @end $8E8580 }

{ @routine $8E8630 TXConfig_FormWidth }
function TXConfig.FormWidth: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.form.width', -1);
end;
{ @end $8E8630 }

{ @routine $8E8668 TXConfig_FormHeight }
function TXConfig.FormHeight: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.form.height', -1);
end;
{ @end $8E8668 }

{ @routine $8E86A4 TXConfig_FormLocale }
function TXConfig.FormLocale: AnsiString;
begin
  Result := FParser.GetSection(0).ReadAsString('resource.form.locale', '');
end;
{ @end $8E86A4 }

{ @routine $8E86E4 TXConfig_GetUltraMinLevel }
function TXConfig.GetUltraMinLevel: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.ultra.minlevel', 1);
end;
{ @end $8E86E4 }

{ @routine $8E8730 TXConfig_GetUltraMinVideoPoint }
function TXConfig.GetUltraMinVideoPoint: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.ultra.minvideopoint', 18000);
end;
{ @end $8E8730 }

{ @routine $8E8780 TXConfig_GetUltraMinVideoPointSM20 }
function TXConfig.GetUltraMinVideoPointSM20: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.ultra.minvideopointsm20', 6000);
end;
{ @end $8E8780 }

{ @routine $8E87D4 TXConfig_GetHighMinLevel }
function TXConfig.GetHighMinLevel: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.high.minlevel', 1);
end;
{ @end $8E87D4 }

{ @routine $8E8820 TXConfig_GetHighMinVideoPoint }
function TXConfig.GetHighMinVideoPoint: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.high.minvideopoint', 8000);
end;
{ @end $8E8820 }

{ @routine $8E8870 TXConfig_GetHighMinVideoPointSM20 }
function TXConfig.GetHighMinVideoPointSM20: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.high.minvideopointsm20', 2000);
end;
{ @end $8E8870 }

{ @routine $8E88C4 TXConfig_GetMediumMinLevel }
function TXConfig.GetMediumMinLevel: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.medium.minlevel', 1);
end;
{ @end $8E88C4 }

{ @routine $8E8910 TXConfig_GetMediumMinVideoPoint }
function TXConfig.GetMediumMinVideoPoint: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.medium.minvideopoint', 6000);
end;
{ @end $8E8910 }

{ @routine $8E8960 TXConfig_GetMediumMinVideoPointSM20 }
function TXConfig.GetMediumMinVideoPointSM20: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.medium.minvideopointsm20', 2000);
end;
{ @end $8E8960 }

function TXConfig.GetLowMinLevel: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.low.minlevel', 0);
end;

function TXConfig.GetLowMinVideoPoint: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.low.minvideopoint', 0);
end;

function TXConfig.GetLowMinVideoPointSM20: Integer;
begin
  Result := FParser.GetSection(0).ReadAsInteger('resource.benchmark.low.minvideopointsm20', 0);
end;

{ @routine $8E89B4 TXConfig_ApplyProperty }
procedure TXConfig.ApplyProperty(const Name, Value: AnsiString);
begin
  ApplyEngineProperty(Name, Value, '');
  ApplyResourceProperty(Name, Value);
  ApplyGameProperty(Name, Value);
end;
{ @end $8E89B4 }

{ @routine $8E89E4 TXConfig_ApplyEngineProperty }
procedure TXConfig.ApplyEngineProperty(const Name, Value, Suffix: AnsiString);
var
  I, J: Integer;
  Option, Values: TOSWParserStruct;
begin
  for I := 0 to GetEngineCount - 1 do
  begin
    Option := GetEngineStructByIndex(I);
    if SameText(Option.ReadAsString('name', ''), Name) then
    begin
      if SameText(Option.ReadAsString('gui.class', ''), 'list') then
      begin
        Values := Option.GetChild('values');
        for J := 0 to Values.GetCount - 1 do
          if SameText(Values.GetChildByIndex(J).ReadAsString('Key', ''), Value) then
          begin
            FParser.GetSection(0).WriteAsString('engine.static.' + Name + Suffix, Values.GetChildByIndex(J).ReadAsString('value', ''));
            Break;
          end;
      end
      else
        FParser.GetSection(0).WriteAsString('engine.static.' + Name + Suffix, Value);
      Break;
    end;
  end;
end;
{ @end $8E89E4 }

{ @routine $8E8C04 TXConfig_ApplyGameProperty }
procedure TXConfig.ApplyGameProperty(const Name, Value: AnsiString);
var
  I, J: Integer;
  Option, Values: TOSWParserStruct;
begin
  for I := 0 to GetGameCount - 1 do
  begin
    Option := GetGameStructByIndex(I);
    if SameText(Option.ReadAsString('name', ''), Name) then
    begin
      if SameText(Option.ReadAsString('gui.class', ''), 'list') then
      begin
        Values := Option.GetChild('values');
        for J := 0 to Values.GetCount - 1 do
          if SameText(Values.GetChildByIndex(J).ReadAsString('Key', ''), Value) then
          begin
            FParser.GetSection(0).WriteAsString('game.static.' + Name, Values.GetChildByIndex(J).ReadAsString('value', ''));
            Break;
          end;
      end
      else
        FParser.GetSection(0).WriteAsString('game.static.' + Name, Value);
      Break;
    end;
  end;
end;
{ @end $8E8C04 }

{ @routine $8E8E10 TXConfig_ApplyResourceProperty }
procedure TXConfig.ApplyResourceProperty(const Name, Value: AnsiString);
var
  I, J: Integer;
  Option, Values: TOSWParserStruct;
begin
  for I := 0 to GetResourceCount - 1 do
  begin
    Option := GetResourceStructByIndex(I);
    if SameText(Option.ReadAsString('name', ''), Name) then
    begin
      if SameText(Option.ReadAsString('gui.class', ''), 'list') then
      begin
        Values := Option.GetChild('values');
        for J := 0 to Values.GetCount - 1 do
          if SameText(Values.GetChildByIndex(J).ReadAsString('Key', ''), Value) then
          begin
            FParser.GetSection(0).WriteAsString('resource.static.' + Name, Values.GetChildByIndex(J).ReadAsString('value', ''));
            Break;
          end;
      end
      else
        FParser.GetSection(0).WriteAsString('resource.static.' + Name, Value);
      Break;
    end;
  end;
end;
{ @end $8E8E10 }

function TXConfig.GetFormVisible: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('resource.form.visible');
end;

{ @routine $8E9020 TXConfig_GetFormClick }
function TXConfig.GetFormClick: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('resource.form.click');
end;
{ @end $8E9020 }

{ @routine $8E906C TXConfig_GetEngineStatic }
function TXConfig.GetEngineStatic: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('engine.static');
end;
{ @end $8E906C }

{ @routine $8E90B4 TXConfig_GetGameStatic }
function TXConfig.GetGameStatic: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('game.static');
end;
{ @end $8E90B4 }

{ @routine $8E90F8 TXConfig_GetGameLocale }
function TXConfig.GetGameLocale: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('game.locale');
end;
{ @end $8E90F8 }

{ @routine $8E913C TXConfig_GetResourceStatic }
function TXConfig.GetResourceStatic: TOSWParserStruct;
begin
  Result := nil;
  if FParser.GetCount <> 0 then
    Result := FParser.GetSection(0).GetChild('resource.static');
end;
{ @end $8E913C }

// @unit-initialization $8E91B4
// @unit-finalization $8E9184
initialization
finalization
end.
