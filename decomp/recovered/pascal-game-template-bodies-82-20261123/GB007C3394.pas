unit GB007C3394;
interface
type
TX = class;
TB = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Pointer;
end;
TA = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TB;
  function dep_00846764(B: TB): Boolean;
end;
TC = class(TObject)
  procedure dep_0078EC24(X: TX);
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad1: array[0..$A8-$A1-1] of Byte;
  FA8: TC;
  Pad2: array[0..$C8-$AC-1] of Byte;
  FC8: TA;
  procedure sub_007C3394(V: Pointer);
end;
implementation
function TA.dep_00846764(B: TB): Boolean; begin Result := False; end;
procedure TC.dep_0078EC24(X: TX); begin end;
procedure TX.sub_007C3394(V: Pointer);
begin
  if not FC8.dep_00846764(FC8.F28) then begin
    FC8.F28.F24 := V;
    if FA0 and (FA8 <> nil) then
      FA8.dep_0078EC24(Self);
  end;
end;
end.
