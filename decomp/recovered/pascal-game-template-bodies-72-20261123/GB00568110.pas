unit GB00568110;
interface
type
TItem = class(TObject)
  function dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(N: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TItem;
end;
TD008986C0C = class of TD008986C0;
TWC = class(TObject)
  Pad0: array[0..$1B8-5] of Byte;
  F1B8: Integer;
end;
TA = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TWC;
  Pad1: array[0..4] of Byte;
  F15: Boolean;
  procedure dep_00567BA8(const S: AnsiString);
  procedure dep_00567AC4(const S: AnsiString);
  procedure dep_00567B08(const S: AnsiString);
end;
TX = class(TObject)
  function dep_00568054: TA;
  procedure sub_00568110(Node: TObject);
end;
var dep_00894E68: TD008986C0C;
implementation
function TItem.dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean; begin Result := False; end;
function TItem.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TItem.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(N: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TItem; begin Result := nil; end;
procedure TA.dep_00567BA8(const S: AnsiString); begin end;
procedure TA.dep_00567AC4(const S: AnsiString); begin end;
procedure TA.dep_00567B08(const S: AnsiString); begin end;
function TX.dep_00568054: TA; begin Result := nil; end;
procedure TX.sub_00568110(Node: TObject);
var I: Integer; L: TD008986C0; S: AnsiString; Item: TItem; A: TA;
begin
  if Node <> nil then begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(Node);
    for I := 0 to L.dep_0089909C - 1 do begin
      Item := L.dep_008990A4(I);
      A := dep_00568054;
      if Item.dep_00895F6C(S, 'LODActorName') then A.dep_00567BA8(S);
      if Item.dep_00895F6C(S, 'LODActorFileName') then A.dep_00567AC4(S);
      if Item.dep_00895F6C(S, 'MaterialLibraryInterfaceName') then A.dep_00567B08(S);
      A.F15 := Item.dep_008967B4('HoldRequested', False);
      A.FC.F1B8 := Item.dep_00896A8C('AAGroup', -1);
    end;
    L.Free;
  end;
end;
end.
