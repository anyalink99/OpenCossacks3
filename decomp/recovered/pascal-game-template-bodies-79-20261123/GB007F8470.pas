unit GB007F8470;
interface
type
TBig = record A: array[0..15] of Integer; end;
TE = class(TObject)
  F4: Integer;
  F8: TBig;
end;
TS = set of 0..7;
TG = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: TS;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TG;
end;
TL = class(TObject)
  function dep_00859110: Integer;
  function dep_008590E0(I: Integer): TE;
  function dep_00859148(K: Integer): TE;
end;
TA = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL;
end;
TB = class(TObject)
  function dep_007EF9DC: TA;
end;
TQ = class(TObject)
  procedure dep_0085A694(L: TL);
end;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TB;
  Pad1: array[0..$4C-$18-1] of Byte;
  F4C: TL;
  procedure dep_007F83C8(Q: TQ);
  procedure sub_007F8470(P: TP; Q: TQ);
end;
implementation
function TL.dep_00859110: Integer; begin Result := 0; end;
function TL.dep_008590E0(I: Integer): TE; begin Result := nil; end;
function TL.dep_00859148(K: Integer): TE; begin Result := nil; end;
function TB.dep_007EF9DC: TA; begin Result := nil; end;
procedure TQ.dep_0085A694(L: TL); begin end;
procedure TV.dep_007F83C8(Q: TQ); begin end;
procedure TV.sub_007F8470(P: TP; Q: TQ);
var I: Integer; E, D: TE;
begin
  if (Q <> nil) and (3 in P.F64.F108) then begin
    if F4C = nil then dep_007F83C8(Q);
    if (F14.dep_007EF9DC <> nil) and (F14.dep_007EF9DC.F44 <> nil) then
      for I := 0 to F14.dep_007EF9DC.F44.dep_00859110 - 1 do begin
        E := F14.dep_007EF9DC.F44.dep_008590E0(I);
        D := F4C.dep_00859148(E.F4);
        if D <> nil then D.F8 := E.F8;
      end;
    Q.dep_0085A694(F4C);
  end;
end;
end.
