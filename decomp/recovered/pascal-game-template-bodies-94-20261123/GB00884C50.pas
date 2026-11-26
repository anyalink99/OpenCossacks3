unit GB00884C50;
interface
type
TOb = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  function dep_0075F3C0: Byte;
end;
TM = class(TObject)
  function dep_0076046C(const S: AnsiString): TOb;
end;
PM = ^TM;
TR = class(TObject)
  procedure dep_0042A020;
  function dep_0042AD70: AnsiString;
end;
TP = class(TObject)
  procedure M(P: TR); virtual;
end;
TX = class(TP)
  function dep_004CC5C8: Pointer;
  function dep_00884BC0: Pointer;
  procedure dep_00884BD0(Q: Pointer);
  procedure M(P: TR); override;
end;
var dep_008FBFA0: PM;
implementation
function TOb.dep_0075F3C0: Byte; begin Result := 0; end;
function TM.dep_0076046C(const S: AnsiString): TOb; begin Result := nil; end;
procedure TR.dep_0042A020; begin end;
function TR.dep_0042AD70: AnsiString; begin end;
procedure TP.M(P: TR); begin end;
function TX.dep_004CC5C8: Pointer; begin Result := nil; end;
function TX.dep_00884BC0: Pointer; begin Result := nil; end;
procedure TX.dep_00884BD0(Q: Pointer); begin end;
procedure TX.M(P: TR);
var S: AnsiString; O: TOb;
begin
  inherited M(P);
  P.dep_0042A020;
  S := P.dep_0042AD70;
  if (S <> '') and (dep_004CC5C8 <> nil) and (dep_008FBFA0^ <> nil) then begin
    O := dep_008FBFA0^.dep_0076046C(S);
    if (O <> nil) and (O.F10 <> nil) and (O.F10 <> dep_00884BC0) and (O.dep_0075F3C0 = 3) then
      dep_00884BD0(O.F10);
  end;
end;
end.
