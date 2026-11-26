unit GB00746C24;
interface
type
TLB = class(TObject)
  function dep_00425DDC: Integer;
end;
TD = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TC = class(TLB)
  function dep_007492EC(const S: AnsiString): TObject;
  function dep_007492C4(I: Integer): TD;
end;
TB = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TC;
end;
TA = class(TObject)
  function dep_0074A030(I: Integer): TB;
end;
TE = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..59] of Byte;
  F4C: AnsiString;
  F50: TD;
end;
TL = class(TLB)
  function dep_00749CEC(I: Integer): TE;
end;
TF = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TL;
end;
TM = class(TLB)
  function dep_0074A2B8(I: Integer): TF;
end;
TV00746C24 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TM;
  F34: TF;
  function dep_007455B0: TA;
  procedure sub_00746C24;
end;
implementation
function TLB.dep_00425DDC: Integer; begin Result := 0; end;
function TC.dep_007492EC(const S: AnsiString): TObject; begin Result := nil; end;
function TC.dep_007492C4(I: Integer): TD; begin Result := nil; end;
function TA.dep_0074A030(I: Integer): TB; begin Result := nil; end;
function TL.dep_00749CEC(I: Integer): TE; begin Result := nil; end;
function TM.dep_0074A2B8(I: Integer): TF; begin Result := nil; end;
function TV00746C24.dep_007455B0: TA; begin Result := nil; end;
procedure TV00746C24.sub_00746C24;
var L: TL; J, I: Integer;
begin
  for I := 0 to F30.dep_00425DDC - 1 do begin
    L := F30.dep_0074A2B8(I).F1C;
    F34 := F30.dep_0074A2B8(I);
    for J := 0 to L.dep_00425DDC - 1 do begin
      Self := Self;
      if (dep_007455B0 <> nil) and (dep_007455B0.dep_0074A030(L.dep_00749CEC(J).FC) <> nil)
        and (dep_007455B0.dep_0074A030(L.dep_00749CEC(J).FC).F48.dep_00425DDC > 0)
        and (dep_007455B0.dep_0074A030(L.dep_00749CEC(J).FC).F48.dep_007492EC(L.dep_00749CEC(J).F4C) = nil) then begin
        L.dep_00749CEC(J).F4C := dep_007455B0.dep_0074A030(L.dep_00749CEC(J).FC).F48.dep_007492C4(0).F10;
        L.dep_00749CEC(J).F50 := dep_007455B0.dep_0074A030(L.dep_00749CEC(J).FC).F48.dep_007492C4(0);
      end;
    end;
  end;
end;
end.
