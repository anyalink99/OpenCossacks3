unit GB00628BEC;
{$G+}
interface
uses GC00628BEC;
type
TW2 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: AnsiString;
end;
TW1 = class(TObject)
  F4: TW2;
end;
TV00628BEC = class(TObject)
  procedure dep_00629C8C(const S: AnsiString; const R: TR00628BEC);
  function dep_00629DF8(const S: AnsiString): Integer;
  procedure dep_00629D00(I: Integer);
  procedure dep_00629D4C(I: Integer);
  procedure dep_00629D24;
  procedure dep_00629D7C;
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): TW1;
  procedure sub_00628BEC(const Name: AnsiString; Value: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TV00628BEC.dep_00629C8C(const S: AnsiString; const R: TR00628BEC); begin end;
function TV00628BEC.dep_00629DF8(const S: AnsiString): Integer; begin Result := 0; end;
procedure TV00628BEC.dep_00629D00(I: Integer); begin end;
procedure TV00628BEC.dep_00629D4C(I: Integer); begin end;
procedure TV00628BEC.dep_00629D24; begin end;
procedure TV00628BEC.dep_00629D7C; begin end;
function TV00628BEC.dep_00629F00: Integer; begin Result := 0; end;
function TV00628BEC.dep_00629E8C(I: Integer): TW1; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TV00628BEC.sub_00628BEC(const Name: AnsiString; Value: AnsiString);
var S1, S2: AnsiString; I: Integer; O: TW1;
begin
  if dep_0040BE30(Name, 'AddNewDecal') then
    dep_00629C8C(Value, dep_008F4A98)
  else if dep_0040BE30(Name, 'Remove') or dep_0040BE30(Name, 'Delete') then
    dep_00629D00(dep_00629DF8(Value))
  else if dep_0040BE30(Name, 'RemoveAndDestroy') or dep_0040BE30(Name, 'DeleteAndDestroy') then
    dep_00629D4C(dep_00629DF8(Value))
  else if dep_0040BE30(Name, 'Clear') then
    dep_00629D24
  else if dep_0040BE30(Name, 'Clean') then
    dep_00629D7C
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_00629F00) then begin
      O := dep_00629E8C(I);
      if (O <> nil) and (O.F4 <> nil) and dep_0040BE30(S1, 'Name') then
        O.F4.FA8 := Value;
    end;
  end;
end;
end.
