unit GB006ECEB8_P4;
{ _Unit403 (the Steam achievements bridge, see accepted GB006ECCA0): the list of
  achievement ids is parsed from a delimited string and handed to the loaded DLL. }
interface
type
  TSteamAchievementsProc = function(Count: Integer; Ids: PInteger): Integer; stdcall;
  TIntegerList = class(TObject)
  public
    F4: Integer;
    FCount: Integer;
    FC: array[$C..$23] of Byte;
    FList: PInteger;
    procedure dep_004A96C4;              { Clear }
    procedure dep_004AA56C(Item: Integer); { Add }
  end;
var
  dep_0090493C: TIntegerList;
  dep_00904944: TSteamAchievementsProc;  { SteamTriggerAchievements }
  dep_00904948: TSteamAchievementsProc;  { SteamClearAchievements }
function dep_006ECE58: Boolean;          { Steam library loaded }
function dep_00848484(const S: string): Boolean;   { all digits }
function dep_0040C9B4(const S: string; Default: Integer): Integer;  { StrToIntDef }
function dep_0089AF80(const S: string; C: Char): Boolean;
function dep_0089AFC0(const S: string; C, Q: Char): Integer;
function dep_0089B0B8(const S: string; C, Q: Char; I: Integer): string;
function TriggerAchievements(Ids: string; Delim, Quote: Char): Integer;
implementation
procedure TIntegerList.dep_004A96C4; begin end;
procedure TIntegerList.dep_004AA56C(Item: Integer); begin end;
function dep_006ECE58: Boolean; begin Result := False; end;
function dep_00848484(const S: string): Boolean; begin Result := False; end;
function dep_0040C9B4(const S: string; Default: Integer): Integer; begin Result := 0; end;
function dep_0089AF80(const S: string; C: Char): Boolean; begin Result := False; end;
function dep_0089AFC0(const S: string; C, Q: Char): Integer; begin Result := 0; end;
function dep_0089B0B8(const S: string; C, Q: Char; I: Integer): string; begin Result := ''; end;
function TriggerAchievements(Ids: string; Delim, Quote: Char): Integer;
var
  I, Count: Integer;
  S: string;
begin
  try
    if dep_006ECE58 and Assigned(dep_00904944) then
    begin
      dep_0090493C.dep_004A96C4;
      if dep_00848484(Ids) then
        dep_0090493C.dep_004AA56C(dep_0040C9B4(Ids, 0))
      else if dep_0089AF80(Ids, Delim) then
        for I := 0 to dep_0089AFC0(Ids, Delim, Quote) - 1 do
        begin
          S := dep_0089B0B8(Ids, Delim, Quote, I);
          dep_0090493C.dep_004AA56C(dep_0040C9B4(S, 0));
        end;
      Count := dep_0090493C.FCount;
      if Count > 0 then
        Result := dep_00904944(Count, dep_0090493C.FList)
      else
        Result := Count;
    end
    else
      Result := -1;
  except
    Result := -1;
  end;
end;
end.
