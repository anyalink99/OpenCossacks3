unit XConfig;
{$I oc3.inc}

{ The game configuration (native 0x008E7E74..0x008E91BB): the description file parser (engine/game/resource
  sections, form layout, benchmark thresholds) and the per-profile configuration files. Translated from this
  repository's decomp/ recovery and checked against the disassembly of the game binary. }

interface

uses
  SysUtils, OSWSerializer;

type
  TXConfig = class(TObject)
  private
    FParser: TOSWParserEx;                       { 04 }
    FProfileName: AnsiString;                    { 08 }
    FLocalProfiles: Boolean;                     { 0C }
  public
    constructor Create;                                                   { 0x008E7E74 }
    destructor Destroy; override;                                         { 0x008E7EB0 }
    function Sub_008E7EE0(EngineFile, GameFile: AnsiString): Boolean;     { save the profile files }
    function Sub_008E8034(FileName: AnsiString): Boolean;                 { save the resource file }
    function Sub_008E8104(const FileName: AnsiString): Boolean;           { load the description }
    function Sub_008E8110: Integer;                                       { game.config count }
    function Sub_008E815C: Integer;                                       { resource.form.visible count }
    function Sub_008E81B4: Integer;                                       { engine.config count }
    function Sub_008E8204: Integer;                                       { resource.config count }
    function Sub_008E8254(Index: Integer): TOSWParserStruct;              { resource.form.visible item }
    function Sub_008E82B8(Index: Integer): TOSWParserStruct;              { engine.config item }
    function Sub_008E8314(Index: Integer): TOSWParserStruct;              { game.config item }
    function Sub_008E836C(Index: Integer): TOSWParserStruct;              { resource.config item }
    function Sub_008E83C8: AnsiString;                                    { profile.dat path }
    function Sub_008E84A4: AnsiString;                                    { profile.cfg path }
    function Sub_008E8580: AnsiString;                                    { resource.default path }
    function Sub_008E8630: Integer;                                       { resource.form.width }
    function Sub_008E8668: Integer;                                       { resource.form.height }
    function Sub_008E86A4: AnsiString;                                    { resource.form.locale }
    function Sub_008E86E4: Integer;
    function Sub_008E8730: Integer;
    function Sub_008E8780: Integer;
    function Sub_008E87D4: Integer;
    function Sub_008E8820: Integer;
    function Sub_008E8870: Integer;
    function Sub_008E88C4: Integer;
    function Sub_008E8910: Integer;
    function Sub_008E8960: Integer;
    procedure Sub_008E89B4(const Name, Key: AnsiString);                  { set a static value in all sections }
    procedure Sub_008E89E4(const Name, Key: AnsiString; const Suffix: AnsiString);
    procedure Sub_008E8C04(const Name, Key: AnsiString);
    procedure Sub_008E8E10(const Name, Key: AnsiString);
    function Sub_008E9020: TOSWParserStruct;                              { resource.form.click }
    function Sub_008E906C: TOSWParserStruct;                              { engine.static }
    function Sub_008E90B4: TOSWParserStruct;                              { game.static }
    function Sub_008E90F8: TOSWParserStruct;                              { game.locale }
    function Sub_008E913C: TOSWParserStruct;                              { resource.static }
    property Parser: TOSWParserEx read FParser;
    property ProfileName: AnsiString read FProfileName write FProfileName;
    property LocalProfiles: Boolean read FLocalProfiles write FLocalProfiles;
  end;

implementation

uses OSWCrossPlatform;

constructor TXConfig.Create;
begin
  inherited Create;
  FParser := TOSWParserEx.Create;
end;

destructor TXConfig.Destroy;
begin
  FParser.Free;
  inherited Destroy;
end;

function TXConfig.Sub_008E7EE0(EngineFile, GameFile: AnsiString): Boolean;
var
  L: TOSWParserEx;
begin
  if EngineFile = '' then
    EngineFile := Sub_008E84A4;
  if GameFile = '' then
    GameFile := Sub_008E83C8;
  L := TOSWParserEx.Create;
  if not L.Sub_008990CC(EngineFile) then
    L.Sub_00899DBC(nil, '', '', '');
  L.Sub_008990A4(0).Sub_00895430('Engine').Sub_00898270(Sub_008E906C, True);
  L.Sub_0089940C(EngineFile);
  L.Sub_00898698;
  if not L.Sub_008990CC(GameFile) then
    L.Sub_00899DBC(nil, '', '', '');
  L.Sub_008990A4(0).Sub_00895430('Variables').Sub_00898270(Sub_008E90B4, True);
  L.Sub_0089940C(GameFile);
  L.Free;
  Result := True;
end;

function TXConfig.Sub_008E8034(FileName: AnsiString): Boolean;
var
  L: TOSWParserEx;
begin
  if FileName = '' then
    FileName := Sub_008E8580;
  L := TOSWParserEx.Create;
  L.Sub_00899DBC(nil, '', '', '');
  L.Sub_008990A4(0).Sub_00898270(Sub_008E913C, True);
  L.Sub_008990A4(0).Sub_008971C4('ProfileName', FProfileName);
  if FileName <> '' then
    L.Sub_0089940C(FileName);
  L.Free;
  Result := True;
end;

function TXConfig.Sub_008E8104(const FileName: AnsiString): Boolean;
begin
  Result := FParser.Sub_008990CC(FileName);
end;

function TXConfig.Sub_008E8110: Integer;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if FParser.Sub_0089909C <> 0 then
  begin
    N := FParser.Sub_008990A4(0).Sub_008959F8('game.config');
    if N <> nil then
      Result := N.Sub_008959B0;
  end;
end;

function TXConfig.Sub_008E815C: Integer;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if FParser.Sub_0089909C <> 0 then
  begin
    N := FParser.Sub_008990A4(0).Sub_008959F8('resource.form.visible');
    if N <> nil then
      Result := N.Sub_008959B0;
  end;
end;

function TXConfig.Sub_008E81B4: Integer;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if FParser.Sub_0089909C <> 0 then
  begin
    N := FParser.Sub_008990A4(0).Sub_008959F8('engine.config');
    if N <> nil then
      Result := N.Sub_008959B0;
  end;
end;

function TXConfig.Sub_008E8204: Integer;
var
  N: TOSWParserStruct;
begin
  Result := 0;
  if FParser.Sub_0089909C <> 0 then
  begin
    N := FParser.Sub_008990A4(0).Sub_008959F8('resource.config');
    if N <> nil then
      Result := N.Sub_008959B0;
  end;
end;

function TXConfig.Sub_008E8254(Index: Integer): TOSWParserStruct;
var
  N: TOSWParserStruct;
begin
  Result := nil;
  N := FParser.Sub_008990A4(0).Sub_008959F8('resource.form.visible');
  if (N <> nil) and (Index < N.Sub_008959B0) and (Index >= 0) then
    Result := N.Sub_00895D5C(Index);
end;

function TXConfig.Sub_008E82B8(Index: Integer): TOSWParserStruct;
var
  N: TOSWParserStruct;
begin
  Result := nil;
  N := FParser.Sub_008990A4(0).Sub_008959F8('engine.config');
  if (N <> nil) and (Index < N.Sub_008959B0) and (Index >= 0) then
    Result := N.Sub_00895D5C(Index);
end;

function TXConfig.Sub_008E8314(Index: Integer): TOSWParserStruct;
var
  N: TOSWParserStruct;
begin
  Result := nil;
  N := FParser.Sub_008990A4(0).Sub_008959F8('game.config');
  if (N <> nil) and (Index < N.Sub_008959B0) and (Index >= 0) then
    Result := N.Sub_00895D5C(Index);
end;

function TXConfig.Sub_008E836C(Index: Integer): TOSWParserStruct;
var
  N: TOSWParserStruct;
begin
  Result := nil;
  N := FParser.Sub_008990A4(0).Sub_008959F8('resource.config');
  if (N <> nil) and (Index < N.Sub_008959B0) and (Index >= 0) then
    Result := N.Sub_00895D5C(Index);
end;

function TXConfig.Sub_008E83C8: AnsiString;
begin
  if FLocalProfiles then
    Result := '.\data\profiles\' + FProfileName + '\' + 'profile.dat'
  else
    Result := Sub_00891EE0 + 'profiles\' + FProfileName + '\' + 'profile.dat';
end;

function TXConfig.Sub_008E84A4: AnsiString;
begin
  if FLocalProfiles then
    Result := '.\data\profiles\' + FProfileName + '\' + 'profile.cfg'
  else
    Result := Sub_00891EE0 + 'profiles\' + FProfileName + '\' + 'profile.cfg';
end;

function TXConfig.Sub_008E8580: AnsiString;
begin
  Result := '';
  if FParser.Sub_0089909C <> 0 then
  begin
    Result := FParser.Sub_008990A4(0).Sub_00896BAC('resource.default', '');
    if not FLocalProfiles then
      Result := Sub_00891EE0 + ExtractFileName(Result);
  end;
end;

function TXConfig.Sub_008E8630: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.form.width', -1);
end;

function TXConfig.Sub_008E8668: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.form.height', -1);
end;

function TXConfig.Sub_008E86A4: AnsiString;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896BAC('resource.form.locale', '');
end;

function TXConfig.Sub_008E86E4: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.ultra.minlevel', 1);
end;

function TXConfig.Sub_008E8730: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.ultra.minvideopoint', 18000);
end;

function TXConfig.Sub_008E8780: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.ultra.minvideopointsm20', 6000);
end;

function TXConfig.Sub_008E87D4: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.high.minlevel', 1);
end;

function TXConfig.Sub_008E8820: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.high.minvideopoint', 8000);
end;

function TXConfig.Sub_008E8870: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.high.minvideopointsm20', 2000);
end;

function TXConfig.Sub_008E88C4: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.medium.minlevel', 1);
end;

function TXConfig.Sub_008E8910: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.medium.minvideopoint', 6000);
end;

function TXConfig.Sub_008E8960: Integer;
begin
  Result := FParser.Sub_008990A4(0).Sub_00896A8C('resource.benchmark.medium.minvideopointsm20', 2000);
end;

procedure TXConfig.Sub_008E89B4(const Name, Key: AnsiString);
begin
  Sub_008E89E4(Name, Key, '');
  Sub_008E8E10(Name, Key);
  Sub_008E8C04(Name, Key);
end;

{ The first entry of that name decides; the value of a 'list' entry is looked up by its key. }
procedure TXConfig.Sub_008E89E4(const Name, Key: AnsiString; const Suffix: AnsiString);
var
  I, J: Integer;
  Item, Values: TOSWParserStruct;
begin
  for I := 0 to Sub_008E81B4 - 1 do
  begin
    Item := Sub_008E82B8(I);
    if SameText(Item.Sub_00896BAC('name', ''), Name) then
    begin
      if SameText(Item.Sub_00896BAC('gui.class', ''), 'list') then
      begin
        Values := Item.Sub_008959F8('values');
        for J := 0 to Values.Sub_008959B0 - 1 do
          if SameText(Values.Sub_00895D5C(J).Sub_00896BAC('Key', ''), Key) then
          begin
            FParser.Sub_008990A4(0).Sub_008971C4('engine.static.' + Name + Suffix,
              Values.Sub_00895D5C(J).Sub_00896BAC('value', ''));
            Exit;
          end;
      end
      else
        FParser.Sub_008990A4(0).Sub_008971C4('engine.static.' + Name + Suffix, Key);
      Exit;
    end;
  end;
end;

procedure TXConfig.Sub_008E8C04(const Name, Key: AnsiString);
var
  I, J: Integer;
  Item, Values: TOSWParserStruct;
begin
  for I := 0 to Sub_008E8110 - 1 do
  begin
    Item := Sub_008E8314(I);
    if SameText(Item.Sub_00896BAC('name', ''), Name) then
    begin
      if SameText(Item.Sub_00896BAC('gui.class', ''), 'list') then
      begin
        Values := Item.Sub_008959F8('values');
        for J := 0 to Values.Sub_008959B0 - 1 do
          if SameText(Values.Sub_00895D5C(J).Sub_00896BAC('Key', ''), Key) then
          begin
            FParser.Sub_008990A4(0).Sub_008971C4('game.static.' + Name,
              Values.Sub_00895D5C(J).Sub_00896BAC('value', ''));
            Exit;
          end;
      end
      else
        FParser.Sub_008990A4(0).Sub_008971C4('game.static.' + Name, Key);
      Exit;
    end;
  end;
end;

procedure TXConfig.Sub_008E8E10(const Name, Key: AnsiString);
var
  I, J: Integer;
  Item, Values: TOSWParserStruct;
begin
  for I := 0 to Sub_008E8204 - 1 do
  begin
    Item := Sub_008E836C(I);
    if SameText(Item.Sub_00896BAC('name', ''), Name) then
    begin
      if SameText(Item.Sub_00896BAC('gui.class', ''), 'list') then
      begin
        Values := Item.Sub_008959F8('values');
        for J := 0 to Values.Sub_008959B0 - 1 do
          if SameText(Values.Sub_00895D5C(J).Sub_00896BAC('Key', ''), Key) then
          begin
            FParser.Sub_008990A4(0).Sub_008971C4('resource.static.' + Name,
              Values.Sub_00895D5C(J).Sub_00896BAC('value', ''));
            Exit;
          end;
      end
      else
        FParser.Sub_008990A4(0).Sub_008971C4('resource.static.' + Name, Key);
      Exit;
    end;
  end;
end;

function TXConfig.Sub_008E9020: TOSWParserStruct;
begin
  Result := nil;
  if FParser.Sub_0089909C <> 0 then
    Result := FParser.Sub_008990A4(0).Sub_008959F8('resource.form.click');
end;

function TXConfig.Sub_008E906C: TOSWParserStruct;
begin
  Result := nil;
  if FParser.Sub_0089909C <> 0 then
    Result := FParser.Sub_008990A4(0).Sub_008959F8('engine.static');
end;

function TXConfig.Sub_008E90B4: TOSWParserStruct;
begin
  Result := nil;
  if FParser.Sub_0089909C <> 0 then
    Result := FParser.Sub_008990A4(0).Sub_008959F8('game.static');
end;

function TXConfig.Sub_008E90F8: TOSWParserStruct;
begin
  Result := nil;
  if FParser.Sub_0089909C <> 0 then
    Result := FParser.Sub_008990A4(0).Sub_008959F8('game.locale');
end;

function TXConfig.Sub_008E913C: TOSWParserStruct;
begin
  Result := nil;
  if FParser.Sub_0089909C <> 0 then
    Result := FParser.Sub_008990A4(0).Sub_008959F8('resource.static');
end;

end.
