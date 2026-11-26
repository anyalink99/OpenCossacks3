//80C1B8 167 XDecal.sub_0080C1B8 TX.sub_0080C1B8
unit GB0080C1B8;
interface
type
TIt = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Boolean;
  F11: Boolean;
  procedure dep_00546540(S: Single);
  procedure dep_00546568(S: Single);
end;
TD005469DC = class(TObject)
  constructor dep_005469DC;
  function dep_00546B54(N: Integer): Integer;
  function dep_00546B28: TIt;
  procedure dep_00546C34;
end;
TD005469DCC = class of TD005469DC;
TArr = array[0..0] of TD005469DC;
PArr = ^TArr;
T20 = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: T20;
  procedure dep_0080C164;
  function dep_0080C370: Single;
  function sub_0080C1B8(N: Integer): TD005469DC;
end;
var dep_005463C0: TD005469DCC;
implementation
procedure TIt.dep_00546540(S: Single); begin end;
procedure TIt.dep_00546568(S: Single); begin end;
constructor TD005469DC.dep_005469DC; begin end;
function TD005469DC.dep_00546B54(N: Integer): Integer; begin Result := 0; end;
function TD005469DC.dep_00546B28: TIt; begin Result := nil; end;
procedure TD005469DC.dep_00546C34; begin end;
procedure TX.dep_0080C164; begin end;
function TX.dep_0080C370: Single; begin Result := 0; end;
function TX.sub_0080C1B8(N: Integer): TD005469DC;
var I: Integer; It: TIt;
begin
  Result := nil;
  if F20 = nil then
    dep_0080C164;
  for I := 0 to F20.FC - 1 do
    if F20.F8^[I].dep_00546B54(N) <> -1 then
    begin
      Result := F20.F8^[I];
      Break;
    end;
  if Result = nil then
  begin
    Result := dep_005463C0.dep_005469DC;
    It := Result.dep_00546B28;
    It.F4 := N;
    It.FC := -2;
    It.F10 := True;
    It.F11 := True;
    It.dep_00546540(0);
    It.dep_00546568(dep_0080C370);
    Result.dep_00546C34;
  end;
end;
end.
