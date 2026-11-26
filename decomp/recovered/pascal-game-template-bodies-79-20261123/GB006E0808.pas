unit GB006E0808;
//META {"keep_classes": ["TC006C8FAC"]}
interface
type
TC006C8FAC = class(TObject) end;
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TL = class(TObject)
  function dep_004C4BA0(C: TClass): TR;
  function dep_004C4C38(const S: AnsiString; C: TClass): Integer;
  function dep_004CCCA0(I: Integer): TR;
end;
TOb = class(TObject)
  function dep_004CC430: TL;
end;
TK = class(TObject)
  procedure dep_005D9EB0(O: TOb; X: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$EC-5] of Byte;
  FEC: TK;
end;
TH = class(TObject)
  function dep_007101F0: TX;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
  function dep_00706090(A: Integer): TOb;
end;
function dep_00705944: TG;
procedure sub_006E0808(A: Integer; S: AnsiString); stdcall;
implementation
function TL.dep_004C4BA0(C: TClass): TR; begin Result := nil; end;
function TL.dep_004C4C38(const S: AnsiString; C: TClass): Integer; begin Result := 0; end;
function TL.dep_004CCCA0(I: Integer): TR; begin Result := nil; end;
function TOb.dep_004CC430: TL; begin Result := nil; end;
procedure TK.dep_005D9EB0(O: TOb; X: Integer); begin end;
function TH.dep_007101F0: TX; begin Result := nil; end;
function TG.dep_00706090(A: Integer): TOb; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_006E0808(A: Integer; S: AnsiString); stdcall;
var O: TOb; R: TR; I: Integer;
begin
  R := nil;
  O := dep_00705944.dep_00706090(A);
  if O <> nil then begin
    if S = '' then R := O.dep_004CC430.dep_004C4BA0(TC006C8FAC)
    else begin
      I := O.dep_004CC430.dep_004C4C38(S, TC006C8FAC);
      if I >= 0 then R := O.dep_004CC430.dep_004CCCA0(I);
    end;
    if R <> nil then dep_00705944.F4C.dep_007101F0.FEC.dep_005D9EB0(O, R.F14);
  end;
end;
end.
