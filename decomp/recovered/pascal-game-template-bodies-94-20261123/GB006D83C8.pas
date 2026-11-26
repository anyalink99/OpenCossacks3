unit GB006D83C8;
//va=6D83C8
//size=185
//sym=TX.sub_006D83C8
//keep=@TX.sub_006D83C8
interface
type
TW = class(TObject)
  function dep_00896BAC(const N, D: string): string;
  function dep_00896A8C(const N: string; D: Integer): Integer;
  function dep_008967B4(const N: string; D: Boolean): Boolean;
end;
TX = class(TObject)
  F4: Integer;
  F8: string;
  Pad0: array[0..$14-$C-1] of Byte;
  F14: Integer;
  F18: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: string); virtual;
  function dep_006D7FBC: string;
  procedure dep_006D8050(const S: string);
  function sub_006D83C8(W: TW): Boolean;
end;
implementation
function TW.dep_00896BAC(const N, D: string): string; begin end;
function TW.dep_00896A8C(const N: string; D: Integer): Integer; begin Result := 0; end;
function TW.dep_008967B4(const N: string; D: Boolean): Boolean; begin Result := False; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: string); begin end;
function TX.dep_006D7FBC: string; begin end;
procedure TX.dep_006D8050(const S: string); begin end;
function TX.sub_006D83C8(W: TW): Boolean;
begin
  if W <> nil then
  begin
    V3(W.dep_00896BAC('Name', F8));
    dep_006D8050(W.dep_00896BAC('MaterialName', dep_006D7FBC));
    F14 := W.dep_00896A8C('MaterialIndex', F14);
    F18 := W.dep_008967B4('Visible', F18);
    Result := True;
  end
  else
    Result := False;
end;
end.
