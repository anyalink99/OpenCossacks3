unit GB0062A284;
interface
type
TW = class(TObject)
  procedure dep_0042C238(I: Integer);
  procedure dep_0042BA14(B: Boolean);
  procedure dep_0042DA78(const S: AnsiString);
  procedure dep_0042C108(S: Single);
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
  function dep_007CFD08: TC007C3160;
end;
TC0080973C = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: AnsiString;
end;
TE = class(TObject)
  F4: Single;
  F8: TObject;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  procedure dep_004CC59C(W: TW);
  function dep_0062B77C: Integer;
  function dep_0062B754(I: Integer): TE;
  procedure sub_0062A284(W: TW);
end;
implementation
procedure TW.dep_0042C238(I: Integer); begin end;
procedure TW.dep_0042BA14(B: Boolean); begin end;
procedure TW.dep_0042DA78(const S: AnsiString); begin end;
procedure TW.dep_0042C108(S: Single); begin end;
function TC007C3160.dep_007C7E58: AnsiString; begin Result := ''; end;
function TC007C3160.dep_007C7D48: AnsiString; begin Result := ''; end;
function TC007C3160.dep_007CFD08: TC007C3160; begin Result := nil; end;
procedure TX.dep_004CC59C(W: TW); begin end;
function TX.dep_0062B77C: Integer; begin Result := 0; end;
function TX.dep_0062B754(I: Integer): TE; begin Result := nil; end;
procedure TX.sub_0062A284(W: TW);
var I: Integer; E: TE;
begin
  dep_004CC59C(W);
  W.dep_0042C238(0);
  W.dep_0042BA14(F10);
  W.dep_0042C238(dep_0062B77C);
  for I := 0 to dep_0062B77C - 1 do begin
    E := dep_0062B754(I);
    if E.F8 is TC007C3160 then begin
      W.dep_0042C238(0);
      W.dep_0042BA14(TC007C3160(E.F8).FA0);
      W.dep_0042C238(TC007C3160(E.F8).F174);
      W.dep_0042DA78(TC007C3160(E.F8).dep_007C7E58);
      W.dep_0042DA78(TC007C3160(E.F8).dep_007C7D48);
      W.dep_0042C238(TC007C3160(E.F8).dep_007CFD08.F174);
      W.dep_0042DA78(TC007C3160(E.F8).dep_007CFD08.dep_007C7E58);
      W.dep_0042DA78(TC007C3160(E.F8).dep_007CFD08.dep_007C7D48);
    end else if E.F8 is TC0080973C then begin
      W.dep_0042C238(1);
      W.dep_0042DA78(TC0080973C(E.F8).FA8);
    end else
      W.dep_0042C238(-1);
    W.dep_0042C108(E.F4);
  end;
end;
end.
