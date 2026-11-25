unit GB008C4558;
{$G+}
interface
uses GC008C4558;
type
TW1 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
  function dep_00864544: Boolean;
  procedure dep_00862854(const S: AnsiString);
end;
TW2 = class(TObject)
  function dep_0056A838(const S: AnsiString): TW1;
end;
TW3 = class(TObject)
  procedure dep_008C1940(O: TW2);
end;
TV008C4558 = class(TObject)
  Pad0: array[0..$500-5] of Byte;
  F500: Boolean;
  Pad1: array[0..2] of Byte;
  F504: TW1;
  Pad2: array[0..$510-$508-1] of Byte;
  F510: TW2;
  F514: AnsiString;
  procedure dep_008C46D4;
  procedure dep_008C4924;
  procedure dep_008C4460;
  procedure dep_008C3EF0;
  procedure dep_008C68B4(P: Pointer);
  procedure sub_008C4558(const S: AnsiString);
end;
function dep_004C3618(const S: AnsiString): Boolean;
procedure dep_00440B90(const S: AnsiString);
function dep_008C1740: TW3;
implementation
function TW1.dep_00864544: Boolean; begin Result := False; end;
procedure TW1.dep_00862854(const S: AnsiString); begin end;
function TW2.dep_0056A838(const S: AnsiString): TW1; begin Result := nil; end;
procedure TW3.dep_008C1940(O: TW2); begin end;
procedure TV008C4558.dep_008C46D4; begin end;
procedure TV008C4558.dep_008C4924; begin end;
procedure TV008C4558.dep_008C4460; begin end;
procedure TV008C4558.dep_008C3EF0; begin end;
procedure TV008C4558.dep_008C68B4(P: Pointer); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure dep_00440B90(const S: AnsiString); begin end;
function dep_008C1740: TW3; begin Result := nil; end;
procedure TV008C4558.sub_008C4558(const S: AnsiString);
begin
  if F504 <> nil then begin
    if F500 or F504.dep_00864544 then
      if dep_00900034.dep_0047CA14(PChar('Save changes?'#13#10 + F504.F20), 'File changed', 4) = 6 then
        dep_008C46D4;
    if not dep_004C3618(S) then
      dep_00440B90('Could not open file... deleted?')
    else begin
      if F510 = nil then F504.dep_00862854(S)
      else F504 := F510.dep_0056A838(S);
      F514 := S;
      dep_008C4924;
      dep_008C4460;
      if F510 <> nil then dep_008C1740.dep_008C1940(F510);
    end;
    F500 := False;
    dep_008C3EF0;
  end;
  dep_008C68B4(nil);
end;
end.
