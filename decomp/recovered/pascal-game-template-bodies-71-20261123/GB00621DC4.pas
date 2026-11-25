unit GB00621DC4;
interface
type
TW0 = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042BA14(V: Boolean);
  procedure dep_0042DA78(const S: AnsiString);
end;
TW1 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TV00621DC4 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TW1;
  procedure dep_004CC59C(W: TW0);
  function dep_00622824: Integer;
  function dep_00622818(I: Integer): TW1;
  procedure sub_00621DC4(W: TW0);
end;
implementation
procedure TW0.dep_0042C238(V: Integer); begin end;
procedure TW0.dep_0042BA14(V: Boolean); begin end;
procedure TW0.dep_0042DA78(const S: AnsiString); begin end;
function TW1.dep_007C7E58: AnsiString; begin Result := ''; end;
function TW1.dep_007C7D48: AnsiString; begin Result := ''; end;
procedure TV00621DC4.dep_004CC59C(W: TW0); begin end;
function TV00621DC4.dep_00622824: Integer; begin Result := 0; end;
function TV00621DC4.dep_00622818(I: Integer): TW1; begin Result := nil; end;
procedure TV00621DC4.sub_00621DC4(W: TW0);
var I: Integer;
begin
  dep_004CC59C(W);
  W.dep_0042C238(0);
  W.dep_0042C238(dep_00622824);
  for I := 0 to dep_00622824 - 1 do begin
    W.dep_0042BA14(not dep_00622818(I).FA0);
    W.dep_0042C238(dep_00622818(I).F174);
    W.dep_0042DA78(dep_00622818(I).dep_007C7E58);
    W.dep_0042DA78(dep_00622818(I).dep_007C7D48);
  end;
  if F14 <> nil then begin
    W.dep_0042BA14(not F14.FA0);
    W.dep_0042C238(F14.F174);
    W.dep_0042DA78(F14.dep_007C7D48);
    W.dep_0042DA78(F14.dep_007C7E58);
  end else begin
    W.dep_0042BA14(False);
    W.dep_0042C238(0);
    W.dep_0042DA78('');
    W.dep_0042DA78('');
  end;
end;
end.
