unit GB00777B94c;
interface
type
TP = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Byte;
  Pad1: array[0..$102-$61-1] of Byte;
  F102: Boolean;
end;
TG = class(TObject)
  procedure dep_0081EAA8(P: TP; var A, B: Byte; var C: Integer; var D, E: Byte);
  procedure dep_0081EBA4(P: TP; A, B: Byte; C: Integer; D, E: Byte);
end;
TH = class(TObject)
  Pad0: array[0..$178-5] of Byte;
  F178: TG;
end;
TB = class(TObject)
  procedure dep_004CBF58(P: TP; C, D: Byte);
end;
TS = class(TB)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
  procedure dep_00777C80(P: TP);
  function dep_00777A30: TH;
  procedure sub_00777B94(P: TP; C, D: Byte);
end;
procedure dep_004AFD74(M: Cardinal); stdcall;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD4C; stdcall;
procedure dep_004AFDBC; stdcall;
procedure dep_004AFB1C(M: Cardinal); stdcall;
implementation
procedure TG.dep_0081EAA8(P: TP; var A, B: Byte; var C: Integer; var D, E: Byte); begin end;
procedure TG.dep_0081EBA4(P: TP; A, B: Byte; C: Integer; D, E: Byte); begin end;
procedure TB.dep_004CBF58(P: TP; C, D: Byte); begin end;
procedure TS.dep_00777C80(P: TP); begin end;
function TS.dep_00777A30: TH; begin Result := nil; end;
procedure dep_004AFD74(M: Cardinal); stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD4C; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFB1C(M: Cardinal); stdcall; begin end;
procedure TS.sub_00777B94(P: TP; C, D: Byte);
var
  B2, B3: Byte;
  I: Integer;
  B9, BA: Byte;
  Old: Byte;
begin
  if not P.F102 and F104 then
  begin
    dep_004AFD74($1701);
    dep_004AFDCC;
    dep_004AFD4C;
    dep_00777C80(P);
    dep_004AFD74($1700);
    dep_00777A30.F178.dep_0081EAA8(P, B2, B3, I, B9, BA);
    Old := P.F60;
    P.F60 := 3;
    dep_004CBF58(TP(Integer(P) * 1), C, D);
    P.F60 := Old;
    dep_00777A30.F178.dep_0081EBA4(TP(Integer(P) * 1), B2, B3, I, B9, BA);
    dep_004AFD74($1701);
    dep_004AFDBC;
    dep_004AFD74($1700);
    dep_004AFB1C($100);
  end;
end;
end.
