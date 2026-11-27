unit GB00618A88;
interface
type
TW = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042BA14(V: Boolean);
  procedure dep_0042DA78(const S: string);
end;
TF = class(TObject)
  Pad: array[4..$1F] of Byte;
  F20: string;
end;
TP = class(TObject)
  procedure dep_004CC59C(W: TW);
end;
TX = class(TP)
  Pad: array[4..$B] of Byte;
  FC: TF;
  Pad2: array[$10..$13] of Byte;
  F14: Integer;
  Pad3: array[$18..$1B] of Byte;
  F1C: Boolean;
  F1D: Boolean;
  function dep_00618C64: string;
  procedure sub_00618A88(W: TW);
end;
implementation
procedure TW.dep_0042C238(V: Integer); begin end;
procedure TW.dep_0042BA14(V: Boolean); begin end;
procedure TW.dep_0042DA78(const S: string); begin end;
procedure TP.dep_004CC59C(W: TW); begin end;
function TX.dep_00618C64: string; begin end;
procedure TX.sub_00618A88(W: TW);
begin
  dep_004CC59C(W);
  W.dep_0042C238(0);
  W.dep_0042BA14(F1C);
  if FC <> nil then W.dep_0042DA78(FC.F20)
  else W.dep_0042DA78('');
  W.dep_0042DA78(dep_00618C64);
  W.dep_0042C238(F14);
  W.dep_0042BA14(F1D);
end;
end.
