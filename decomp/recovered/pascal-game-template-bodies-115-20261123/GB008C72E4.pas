unit GB008C72E4;
interface
type
TXBreakpoints = array of Integer;
TBP = class(TObject)
  Pad: array[0..$28-4-1] of Byte;
  FBP: TXBreakpoints;
end;
TL5 = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TBP;
end;
TX = class(TObject)
  Pad: array[0..$504-4-1] of Byte;
  F504: TL5;
  procedure dep_008C68B4(B: Boolean);
  procedure sub_008C72E4(Sender: TObject);
end;
implementation
function TL5.dep_00863B54: Integer; begin Result := 0; end;
function TL5.dep_00863AA0(I: Integer): TBP; begin Result := nil; end;
procedure TX.dep_008C68B4(B: Boolean); begin end;
procedure TX.sub_008C72E4(Sender: TObject);
var I: Integer; L: TL5;
begin
  L := F504;
  if L <> nil then
  begin
    for I := L.dep_00863B54 - 1 downto 0 do
      F504.dep_00863AA0(I).FBP := nil;
    dep_008C68B4(False);
  end;
end;
end.
