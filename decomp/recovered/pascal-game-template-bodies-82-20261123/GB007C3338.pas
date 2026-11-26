unit GB007C3338;
interface
type
TS = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
end;
TC = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TS;
  function dep_00846764(S: TS): Boolean;
end;
TX = class;
TA = class(TObject)
  procedure dep_0078EC24(O: TX);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$A8-$A1-1] of Byte;
  FA8: TA;
  Pad2: array[0..$C8-$AC-1] of Byte;
  FC8: TC;
  procedure sub_007C3338(B: Byte);
end;
implementation
function TC.dep_00846764(S: TS): Boolean; begin Result := False; end;
procedure TA.dep_0078EC24(O: TX); begin end;
procedure TX.sub_007C3338(B: Byte);
begin
  if not FC8.dep_00846764(FC8.F28) then begin
    FC8.F28.FC := B;
    if FA0 and (FA8 <> nil) then FA8.dep_0078EC24(Self);
  end;
end;
end.
