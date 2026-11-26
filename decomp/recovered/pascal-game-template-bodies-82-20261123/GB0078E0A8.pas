unit GB0078E0A8;
interface
type
TP = class;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
end;
TB = class(TObject)
  procedure dep_0078DBA8(P: TP);
end;
TP = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TA;
end;
TL = class(TObject)
  function dep_0089DF38(P: TP): Cardinal;
  function dep_0089DD90(P: TP): Integer;
end;
TX = class(TObject)
  F4: TA;
  Pad0: array[0..$14-9] of Byte;
  F14: TL;
  function dep_0078DCF8(P: TP): Integer;
  function dep_0078DD20(I: Integer): TB;
  procedure sub_0078E0A8(P: TP);
end;
procedure dep_0078E14C(O: TObject; P: TP);
implementation
procedure TB.dep_0078DBA8(P: TP); begin end;
function TL.dep_0089DF38(P: TP): Cardinal; begin Result := 0; end;
function TL.dep_0089DD90(P: TP): Integer; begin Result := 0; end;
function TX.dep_0078DCF8(P: TP): Integer; begin Result := 0; end;
function TX.dep_0078DD20(I: Integer): TB; begin Result := nil; end;
procedure dep_0078E14C(O: TObject; P: TP); begin end;
procedure TX.sub_0078E0A8(P: TP);
var T: Integer;
begin
  T := T;
  if (F4 <> P.FA8) and (P.FA8 <> nil) then dep_0078E14C(P.FA8.F18, P);
  T := dep_0078DCF8(P);
  dep_0078DD20(T).dep_0078DBA8(P);
  if F14.dep_0089DF38(P) = $FFFFFFFF then F14.dep_0089DD90(P);
end;
end.
