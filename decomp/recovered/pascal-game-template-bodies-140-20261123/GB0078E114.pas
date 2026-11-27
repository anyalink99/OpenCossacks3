unit GB0078E114;
interface
type
TI = class;
TP = class(TObject) procedure dep_0078DC24(I: TI); end;
TI = class(TObject) Pad: array[4..$19F] of Byte; F1A0: TP; end;
TArr = array[0..0] of TI;
TL = class(TObject) F4: Integer; F8: ^TArr; FC: Integer;
  procedure dep_0089DE54(I: Integer); end;
TX = class(TObject)
  Pad: array[4..$13] of Byte;
  F14: TL;
  procedure sub_0078E114(I: Integer);
end;
implementation
procedure TP.dep_0078DC24(I: TI); begin end;
procedure TL.dep_0089DE54(I: Integer); begin end;
procedure TX.sub_0078E114(I: Integer);
var P: TI;
begin
  if (I >= 0) and (I < F14.FC) then begin
    P := F14.F8^[I];
    if P.F1A0 <> nil then P.F1A0.dep_0078DC24(P);
    F14.dep_0089DE54(I);
  end;
end;
end.
