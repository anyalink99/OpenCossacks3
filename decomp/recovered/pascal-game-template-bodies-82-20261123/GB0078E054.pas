unit GB0078E054;
interface
type
TP = ^TPR;
TQ2 = class(TObject)
  procedure dep_0078E14C(P: TP);
end;
TQ = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TQ2;
end;
TPR = record
  Pad: array[0..$A8-1] of Byte;
  FA8: TQ;
end;
TL = class(TObject)
  function dep_0089DF38(const P: TPR): Integer;
  procedure dep_0089DD90(const P: TPR);
end;
TR2 = class(TObject)
  procedure dep_0078DBA8(P: TP);
end;
TX = class(TObject)
  F4: TQ;
  Pad: array[0..$14-9] of Byte;
  F14: TL;
  function dep_0078DCF8(P: TP): Pointer;
  function dep_0078DD20(R: Pointer): TR2;
  procedure sub_0078E054(P: TP);
end;
implementation
function TL.dep_0089DF38(const P: TPR): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(const P: TPR); begin end;
procedure TQ2.dep_0078E14C(P: TP); begin end;
procedure TR2.dep_0078DBA8(P: TP); begin end;
function TX.dep_0078DCF8(P: TP): Pointer; begin Result := nil; end;
function TX.dep_0078DD20(R: Pointer): TR2; begin Result := nil; end;
procedure TX.sub_0078E054(P: TP);
begin
  if (F4 <> P.FA8) and (P.FA8 <> nil) then P.FA8.F18.dep_0078E14C(P);
  dep_0078DD20(dep_0078DCF8(P)).dep_0078DBA8(P);
  if F14.dep_0089DF38(P^) = -1 then F14.dep_0089DD90(P^);
end;
end.
