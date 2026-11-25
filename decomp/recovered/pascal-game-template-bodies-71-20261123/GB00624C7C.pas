//sym TV00624C7C.sub_00624C7C
unit GB00624C7C;
interface
type
TW = class(TObject)
  procedure dep_0042BA14(B: Boolean);
  procedure dep_0042C238(I: Integer);
  procedure dep_0042DA78(const S: AnsiString);
end;
TE = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Boolean;
  Pad1: array[0..210] of Byte;
  F174: Integer;
  function dep_007C7E58: AnsiString;
  function dep_007C7D48: AnsiString;
end;
TV00624C7C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TE;
  procedure dep_004CC59C(W: TW);
  function dep_006256EC: Integer;
  function dep_006256E0(I: Integer): TE;
  procedure sub_00624C7C(W: TW);
end;
implementation
procedure TW.dep_0042BA14(B: Boolean); begin end;
procedure TW.dep_0042C238(I: Integer); begin end;
procedure TW.dep_0042DA78(const S: AnsiString); begin end;
function TE.dep_007C7E58: AnsiString; begin Result := ''; end;
function TE.dep_007C7D48: AnsiString; begin Result := ''; end;
procedure TV00624C7C.dep_004CC59C(W: TW); begin end;
function TV00624C7C.dep_006256EC: Integer; begin Result := 0; end;
function TV00624C7C.dep_006256E0(I: Integer): TE; begin Result := nil; end;
procedure TV00624C7C.sub_00624C7C(W: TW);
var I: Integer;
begin
  dep_004CC59C(W);
  W.dep_0042C238(0);
  W.dep_0042C238(dep_006256EC);
  for I := 0 to dep_006256EC - 1 do begin
    W.dep_0042BA14(not dep_006256E0(I).FA0);
    W.dep_0042C238(dep_006256E0(I).F174);
    W.dep_0042DA78(dep_006256E0(I).dep_007C7E58);
    W.dep_0042DA78(dep_006256E0(I).dep_007C7D48);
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
