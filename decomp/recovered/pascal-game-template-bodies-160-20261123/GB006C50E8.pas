unit GB006C50E8;
interface
uses Classes;
type
TL = class(TObject)
  Pad: array[0..3] of Byte;
  F8: Integer;
  function dep_004AA618(I: Integer): Pointer;
end;
TRec = class(TObject)
  F4: string;
  F8: Integer;
  FC: Boolean;
  Pad: array[0..2] of Byte;
  F10: string;
end;
TR = class(TObject)
  function dep_00866D3C(P: Pointer): TRec;
end;
TQ = class(TObject)
  Pad: array[0..$17] of Byte;
  F1C: TR;
end;
TO2 = class(TObject)
  Pad: array[0..$27] of Byte;
  F2C: TL;
  function dep_008647A0: TQ;
end;
TO1 = class(TObject)
  function dep_00706048(P: Integer): TO2;
end;
TOw = class(TObject)
  procedure dummy;
end;
procedure sub_006C50E8(P3: Integer; I: Integer; var S1: string; var N: Integer; var S2: string; var Flag: Boolean); stdcall;
implementation
procedure TOw.dummy; begin end;
function dep_00705944: TO1; begin Result := nil; end;
function TL.dep_004AA618(I: Integer): Pointer; begin Result := nil; end;
function TR.dep_00866D3C(P: Pointer): TRec; begin Result := nil; end;
function TO2.dep_008647A0: TQ; begin Result := nil; end;
function TO1.dep_00706048(P: Integer): TO2; begin Result := nil; end;
procedure sub_006C50E8(P3: Integer; I: Integer; var S1: string; var N: Integer; var S2: string; var Flag: Boolean); stdcall;
var O: TO2; R: TRec;
begin
  O := dep_00705944.dep_00706048(P3);
  if (O <> nil) and (O.dep_008647A0 <> nil) and (O.dep_008647A0.F1C <> nil) and (O.F2C <> nil) and (I >= 0) and (I < O.F2C.F8) then
  begin
    R := O.dep_008647A0.F1C.dep_00866D3C(TL(Integer(O.F2C) * 1).dep_004AA618(I));
    if R <> nil then
    begin
      S1 := R.F4; N := R.F8; S2 := R.F10; Flag := R.FC;
    end
    else
    begin
      S1 := ''; N := 0; S2 := ''; Flag := False;
    end;
  end
  else
  begin
    S1 := ''; N := 0; S2 := ''; Flag := False;
  end;
end;
end.
