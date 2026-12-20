unit XUserProfile;
{$I oc3.inc}

{ Player profiles (native unit XUserProfile): TXUserProfile (size 0x24, parent TObject). A profile is a folder under
  the profiles path with profile.cfg (engine options) and profile.dat (script variables and the user structure),
  written by the OSWSerializer parser exactly as in the game, plus saves\*.map, replays\*.rep and customs\*.map.
  Translated from this repository's decomp/ recovery and checked against the disassembly of the game binary. }

interface

uses
  Classes, SysUtils, OSWSerializer, XStateMachine;

type
  TXUserProfile = class(TObject)
  public
    FField04: AnsiString;                        { 04 current profile name }
    FOwner: TObject;                             { 08 TXProject }
    FMaps: TStringList;                          { 0C saves\*.map }
    FReplays: TStringList;                       { 10 replays\*.rep }
    FCustoms: TStringList;                       { 14 customs\*.map }
    FProfiles: TStringList;                      { 18 profile folders }
    FStateMachine: TXStateMachine;               { 1C profile variables (FStack) }
    FUserStruct: TOSWParserStruct;               { 20 }
    constructor Create(AOwner: TObject);                                       { 0x737250 }
    destructor Destroy; override;                                              { 0x73732C }
    procedure Sub_00737384(const Name: AnsiString; var R: AnsiString);         { normalized name }
    function Sub_00737424(const Name: AnsiString): Boolean;                    { valid name }
    function Sub_00737498: AnsiString;                                         { profiles path }
    function Sub_00737548(const Name: AnsiString): Boolean;                    { create a profile }
    procedure Sub_007375EC(SaveConfig, SaveData: Boolean);                     { save }
    function Sub_007377E4(const Name: AnsiString): Boolean;                    { remove a profile }
    function Sub_00737844(const Name: AnsiString): Boolean;                    { rename the current profile }
    function Sub_0073791C(const Name: AnsiString): Boolean;                    { load a profile }
    function Sub_00737CC0: Integer;                                            { replay count }
    function Sub_00737CCC(const Name: AnsiString): Integer;                    { replay index }
    function Sub_00737D78(Index: Integer): AnsiString;                         { replay name }
    function Sub_00737E3C: Integer;                                            { custom map count }
    function Sub_00737E48(const Name: AnsiString): Integer;                    { custom map index }
    function Sub_00737EF4(Index: Integer): AnsiString;                         { custom map name }
    function Sub_00737FB8(Index: Integer): AnsiString;                         { saved map name }
    function Sub_0073807C(const Name: AnsiString): Integer;                    { saved map index }
    function Sub_00738128: Integer;                                            { saved map count }
    procedure Sub_00738134;                                                    { refresh saved maps }
    procedure Sub_00738260;                                                    { refresh replays }
    procedure Sub_00738390;                                                    { refresh custom maps }
    function Sub_007384AC(Index: Integer): AnsiString;                         { profile name }
    function Sub_007384E0(const Name: AnsiString): Integer;                    { profile index }
    function Sub_00738538: Integer;                                            { profile count }
    procedure Sub_00738544;                                                    { refresh profiles }
    function Sub_00738764(const Name: AnsiString): AnsiString;                 { saved map file }
    function Sub_00738834(const Name: AnsiString): AnsiString;                 { replay file }
    function Sub_00738908(const Name: AnsiString): AnsiString;                 { custom map file }
  end;

const
  G008FA520: AnsiString = '\customs\';           { 0x8FA520 }

implementation

uses
  OSWApplicationFileIO, OSWCrossPlatform, XProject;

{ 0x737250 }
constructor TXUserProfile.Create(AOwner: TObject);
begin
  inherited Create;
  FOwner := AOwner;
  FStateMachine := TXStateMachine.Create;
  FMaps := TStringList.Create;
  FMaps.CaseSensitive := False;
  FReplays := TStringList.Create;
  FReplays.CaseSensitive := False;
  FCustoms := TStringList.Create;
  FCustoms.CaseSensitive := False;
  FProfiles := TStringList.Create;
  FProfiles.CaseSensitive := False;
  FUserStruct := TOSWParserStruct.Create(nil);
  Sub_00737548('player0');
end;

{ 0x73732C }
destructor TXUserProfile.Destroy;
begin
  FMaps.Free;
  FReplays.Free;
  FCustoms.Free;
  FProfiles.Free;
  FStateMachine.Free;
  FUserStruct.Free;
  inherited Destroy;
end;

{ 0x737384: drops  "'*./:<>?\ and spaces, then trims }
procedure TXUserProfile.Sub_00737384(const Name: AnsiString; var R: AnsiString);
var
  I: Integer;
begin
  R := Name;
  for I := Length(R) downto 1 do
    if R[I] in [' ', '"', '''', '*', '.', '/', ':', '<', '>', '?', '\'] then
      Delete(R, I, 1);
  R := Trim(R);
end;

{ 0x737424 }
function TXUserProfile.Sub_00737424(const Name: AnsiString): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  Sub_00737384(Name, S);
  if Pos('..', S) <= 0 then
    Result := S <> '';
end;

{ 0x737498 }
function TXUserProfile.Sub_00737498: AnsiString;
begin
  if TXProject(FOwner).FSaveToGameRoot then
    Result := '.\data\profiles\'
  else
    Result := Sub_00891EE0 + 'profiles' + '\';
end;

{ 0x737548 }
function TXUserProfile.Sub_00737548(const Name: AnsiString): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if Sub_00737424(Name) then
  begin
    Sub_00738544;
    Sub_00737384(Name, S);
    if Sub_007384E0(S) < 0 then
    begin
      FField04 := S;
      FStateMachine.FStack.Sub_00865314;
      FUserStruct.Sub_00895878;
      Sub_00738134;
      Sub_00738260;
      Sub_00738390;
      Result := True;
    end;
  end;
end;

{ 0x7375EC }
procedure TXUserProfile.Sub_007375EC(SaveConfig, SaveData: Boolean);
var
  X: TOSWParserEx;
  N: TOSWParserStruct;
begin
  if Sub_004C322C(Sub_00737498 + FField04 + '\') then
  begin
    X := TOSWParserEx.Create;
    try
      N := X.Sub_00899DBC(nil, '', '', '');
      if SaveConfig then
      begin
        TXProject(FOwner).Sub_00711C38(N.Sub_00895430('Engine'));
        X.Sub_0089940C(Sub_00737498 + FField04 + '\' + 'profile.cfg');
        N.Sub_00895878;
      end;
      if SaveData then
      begin
        FStateMachine.FStack.Sub_00866078(N.Sub_00895430('Variables'));
        N.Sub_00895430('UserStruct').Sub_00898270(FUserStruct, True);
        X.Sub_0089940C(Sub_00737498 + FField04 + '\' + 'profile.dat');
      end;
    finally
      X.Free;
    end;
  end;
end;

{ 0x7377E4 }
function TXUserProfile.Sub_007377E4(const Name: AnsiString): Boolean;
begin
  Result := True;
  Sub_008911AC(Sub_00737498 + Name);
end;

{ 0x737844 }
function TXUserProfile.Sub_00737844(const Name: AnsiString): Boolean;
var
  OldPath, S: AnsiString;
begin
  Result := False;
  if Sub_00737424(Name) then
  begin
    Sub_00737384(Name, S);
    if not SameText(FField04, S) then
    begin
      Sub_00738544;
      if Sub_007384E0(Name) <> -1 then Exit;
      OldPath := Sub_00737498 + FField04;
      Sub_00737384(Name, S);
      FField04 := S;
      Sub_004C3180(OldPath, Sub_00737498 + FField04);
    end;
    Result := True;
  end;
end;

{ 0x73791C: answers True when the profile was loaded (or created from the defaults) }
function TXUserProfile.Sub_0073791C(const Name: AnsiString): Boolean;
var
  S: AnsiString;
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if Sub_00737424(Name) then
  begin
    Sub_00737384(Name, S);
    if S <> '' then
    begin
      Doc := TOSWParserEx.Create;
      try
        if (not Doc.Sub_008990CC(Sub_00737498 + S + '\' + 'profile.cfg')) or (Doc.Sub_0089909C = 0) then
        begin
          Sub_00737548(S);
          Doc.Sub_008990CC('.\data\resources\config.res');
          FField04 := S;
          N := Doc.Sub_008990A4(0);
          TXProject(FOwner).Sub_00711518(N.Sub_008959F8('Engine.static'));
          FStateMachine.FStack.Sub_00865F30(N.Sub_008959F8('Game.static'));
          FUserStruct.Sub_00895878;
          Result := True;
        end
        else
        begin
          FField04 := S;
          N := Doc.Sub_008990A4(0);
          TXProject(FOwner).Sub_00711518(N.Sub_008959F8('Engine'));
          FStateMachine.FStack.Sub_00865F30(N.Sub_008959F8('Variables'));
          FUserStruct.Sub_00895878;
          FUserStruct.Sub_00898270(N.Sub_008959F8('UserStruct'), True);
          Result := False;
        end;
        if (not Doc.Sub_008990CC(Sub_00737498 + S + '\' + 'profile.dat')) or (Doc.Sub_0089909C = 0) then
          Result := True
        else
        begin
          N := Doc.Sub_008990A4(0);
          FStateMachine.FStack.Sub_00865F30(N.Sub_008959F8('Variables'));
          FUserStruct.Sub_00895878;
          FUserStruct.Sub_00898270(N.Sub_008959F8('UserStruct'), True);
        end;
        if Result then
          Sub_007375EC(True, True);
      finally
        Doc.Free;
      end;
      Sub_00738134;
      Sub_00738260;
      Sub_00738390;
      Sub_00738544;
      I := FProfiles.IndexOf(FField04);
      if I >= 0 then
        FField04 := FProfiles[I];
      Result := True;
    end;
  end;
end;

{ 0x737CC0 }
function TXUserProfile.Sub_00737CC0: Integer;
begin
  Result := FReplays.Count;
end;

{ 0x737CCC }
function TXUserProfile.Sub_00737CCC(const Name: AnsiString): Integer;
var
  F: AnsiString;
begin
  if not SameText('.rep', Copy(Name, Length(Name) - 3, 4)) then
    F := Name + '.rep'
  else
    F := Name;
  Result := FReplays.IndexOf(F);
end;

{ 0x737D78 }
function TXUserProfile.Sub_00737D78(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= FReplays.Count) then
    Result := ''
  else
    Result := FReplays[Index];
  if SameText('.rep', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;

{ 0x737E3C }
function TXUserProfile.Sub_00737E3C: Integer;
begin
  Result := FCustoms.Count;
end;

{ 0x737E48 }
function TXUserProfile.Sub_00737E48(const Name: AnsiString): Integer;
var
  F: AnsiString;
begin
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    F := Name + '.map'
  else
    F := Name;
  Result := FCustoms.IndexOf(F);
end;

{ 0x737EF4 }
function TXUserProfile.Sub_00737EF4(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= FCustoms.Count) then
    Result := ''
  else
    Result := FCustoms[Index];
  if SameText('.map', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;

{ 0x737FB8 }
function TXUserProfile.Sub_00737FB8(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= FMaps.Count) then
    Result := ''
  else
    Result := FMaps[Index];
  if SameText('.map', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;

{ 0x73807C }
function TXUserProfile.Sub_0073807C(const Name: AnsiString): Integer;
var
  F: AnsiString;
begin
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    F := Name + '.map'
  else
    F := Name;
  Result := FMaps.IndexOf(F);
end;

{ 0x738128 }
function TXUserProfile.Sub_00738128: Integer;
begin
  Result := FMaps.Count;
end;

procedure FillFiles(L: TStringList; const Mask: AnsiString);
var
  SR: TSearchRec;
begin
  L.Clear;
  if Sub_004C3198(Mask, $3F, SR)   { Delphi 7 faAnyFile } = 0 then
  begin
    repeat
      if (SR.Attr and faDirectory) <> faDirectory then
        L.Add(SR.Name);
    until Sub_004C31C4(SR) <> 0;
    Sub_004C31CC(SR);
  end;
end;

{ 0x738134 }
procedure TXUserProfile.Sub_00738134;
begin
  FillFiles(FMaps, Sub_00737498 + FField04 + '\saves\' + '*.map');
end;

{ 0x738260 }
procedure TXUserProfile.Sub_00738260;
begin
  FillFiles(FReplays, Sub_00737498 + FField04 + '\replays\' + '*.rep');
end;

{ 0x738390 }
procedure TXUserProfile.Sub_00738390;
begin
  FillFiles(FCustoms, Sub_00737498 + FField04 + G008FA520 + '*.map');
end;

{ 0x7384AC }
function TXUserProfile.Sub_007384AC(Index: Integer): AnsiString;
begin
  if (Index < 0) or (Index >= FProfiles.Count) then
    Result := ''
  else
    Result := FProfiles[Index];
end;

{ 0x7384E0 }
function TXUserProfile.Sub_007384E0(const Name: AnsiString): Integer;
var
  S: AnsiString;
begin
  Sub_00737384(Name, S);
  Result := FProfiles.IndexOf(S);
end;

{ 0x738538 }
function TXUserProfile.Sub_00738538: Integer;
begin
  Result := FProfiles.Count;
end;

{ 0x738544 }
procedure TXUserProfile.Sub_00738544;
var
  SR: TSearchRec;
begin
  FProfiles.Clear;
  if Sub_004C3198(Sub_00737498 + '*', faDirectory, SR) = 0 then
  begin
    repeat
      if ((SR.Attr and faDirectory) = faDirectory) and (SR.Name <> '.') and (SR.Name <> '..') and
        (Sub_004C3618(Sub_00737498 + SR.Name + '\' + 'profile.cfg') or
         Sub_004C3618(Sub_00737498 + SR.Name + '\' + 'profile.dat')) then
        FProfiles.Add(SR.Name);
    until Sub_004C31C4(SR) <> 0;
    Sub_004C31CC(SR);
  end;
end;

{ 0x738764 }
function TXUserProfile.Sub_00738764(const Name: AnsiString): AnsiString;
begin
  Result := Trim(Sub_00737498 + FField04 + '\saves\' + Name);
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.map';
end;

{ 0x738834 }
function TXUserProfile.Sub_00738834(const Name: AnsiString): AnsiString;
begin
  Result := Trim(Sub_00737498 + FField04 + '\replays\' + Name);
  if not SameText('.rep', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.rep';
end;

{ 0x738908 }
function TXUserProfile.Sub_00738908(const Name: AnsiString): AnsiString;
begin
  Result := Trim(Sub_00737498 + FField04 + G008FA520 + Name);
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.map';
end;

end.
