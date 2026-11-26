unit GB005DD3EC;
interface
type
TO1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
end;
TN = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_00895E58(var V: Integer; const N: AnsiString);
end;
TL = class(TObject)
  procedure dep_0089917C(const S: AnsiString);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0 = class(TL) constructor dep_008986C0; end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  function dep_005DD2E4: TO1;
  procedure sub_005DD3EC(const S: AnsiString);
end;
var
  dep_00894E68: TD008986C0C;
implementation
procedure TN.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TN.dep_00895E58(var V: Integer; const N: AnsiString); begin end;
procedure TL.dep_0089917C(const S: AnsiString); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
function TX.dep_005DD2E4: TO1; begin Result := nil; end;
procedure TX.sub_005DD3EC(const S: AnsiString);
var L: TL; I: Integer; N: TN; O: TO1;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(S);
  for I := 0 to L.dep_0089909C - 1 do begin
    O := dep_005DD2E4;
    N := L.dep_008990A4(I);
    N.dep_00895F6C(O.FC, 'TileBlock');
    N.dep_00895E58(O.F10, 'Tag');
  end;
  L.Free;
end;
end.
