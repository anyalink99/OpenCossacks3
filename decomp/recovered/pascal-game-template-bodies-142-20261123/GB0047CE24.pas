unit GB0047CE24;
interface
type
TL = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C(const A, B: string); virtual;
end;
TX = class(TObject)
  Pad: array[4..$4B] of Byte;
  F4C: TL;
  function dep_0047D3B8: Boolean;
  function dep_0047DC28: string;
  function sub_0047CE24(const S: string): Boolean;
end;
function dep_0047CDBC(K: Word; P: PChar; var B: Boolean): Boolean;
implementation
procedure TL.V00; begin end; procedure TL.V04; begin end; procedure TL.V08; begin end;
procedure TL.V0C(const A, B: string); begin end;
function dep_0047CDBC(K: Word; P: PChar; var B: Boolean): Boolean; begin Result := False; end;
function TX.dep_0047D3B8: Boolean; begin Result := False; end;
function TX.dep_0047DC28: string; begin end;
function TX.sub_0047CE24(const S: string): Boolean;
var B: Boolean; T: string;
begin
  Result := dep_0047CDBC($102, PChar(S), B);
  if B and not Result then
    if dep_0047D3B8 then
    begin
      T := dep_0047DC28;
      F4C.V0C(S, T);
    end
    else Result := False;
end;
end.
