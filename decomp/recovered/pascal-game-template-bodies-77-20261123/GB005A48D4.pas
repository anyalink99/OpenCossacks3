unit GB005A48D4;
interface
type
TE = class(TObject)
  F4: Integer; F8: Integer; FC: TObject;
end;
TL4C = class(TObject)
  function dep_0053C20C: Integer;
  function dep_0053C1F8(I: Integer): TE;
end;
TC = class(TObject)
  Pad: array[0..$4C-4-1] of Byte;
  F4C: TL4C;
end;
TG = class(TObject)
  F4: Integer; F8: Integer; FC: TC;
end;
TT = class(TObject)
  F4: Integer; F8: Integer; FC: TObject;
end;
TH = class(TObject)
  procedure dep_005A4270(O: TObject);
end;
TL = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TObject;
end;
TLC = class of TL;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_00425DDC: Integer;
  function dep_005A4684: TH;
  function dep_005A4860(I: Integer): TG;
  function dep_005A4734(V: Integer): TT;
  procedure sub_005A48D4(P: TObject);
end;
var dep_00894E68: TLC;
implementation
function TL4C.dep_0053C20C: Integer; begin Result := 0; end;
function TL4C.dep_0053C1F8(I: Integer): TE; begin Result := nil; end;
procedure TH.dep_005A4270(O: TObject); begin end;
constructor TL.dep_008986C0; begin end;
procedure TL.dep_0089917C(P: TObject); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_00425D38; begin end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_005A4684: TH; begin Result := nil; end;
function TX.dep_005A4860(I: Integer): TG; begin Result := nil; end;
function TX.dep_005A4734(V: Integer): TT; begin Result := nil; end;
procedure TX.sub_005A48D4(P: TObject);
var J: Integer; L: TL; I: Integer; E: TE; T: TT;
begin
  dep_00425D38;
  if P <> nil then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(P);
    for I := 0 to L.dep_0089909C - 1 do
      dep_005A4684.dep_005A4270(L.dep_008990A4(I));
    for I := 0 to dep_00425DDC - 1 do
      for J := 0 to dep_005A4860(I).FC.F4C.dep_0053C20C - 1 do
      begin
        E := dep_005A4860(I).FC.F4C.dep_0053C1F8(J);
        T := dep_005A4734(E.F4);
        if T <> nil then
          E.FC := T.FC
        else
          E.FC := dep_005A4860(I).FC;
      end;
    L.Free;
  end;
end;
end.
