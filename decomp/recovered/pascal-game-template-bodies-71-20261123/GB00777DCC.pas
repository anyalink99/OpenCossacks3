unit GB00777DCC;
interface
type
TW190 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(B: Byte);
end;
TW178 = class(TObject)
  Pad0: array[0..$18B] of Byte;
  F190: TW190;
end;
TX = class;
TA = class(TObject)
  Pad0: array[0..$163] of Byte;
  F168: Boolean;
  F169: Boolean;
  Pad1: array[0..13] of Byte;
  F178: TW178;
  procedure dep_00813FF0(X: TX);
end;
TW64 = class(TObject)
  procedure dep_0088F1B8(O: TW190; X: TX; S: TObject);
  procedure dep_0088F244(O: TW190; X: TX);
end;
TX = class(TObject)
  Pad0: array[0..$5F] of Byte;
  F64: TW64;
end;
TE = class(TObject)
  function dep_004ED140: Boolean;
end;
TD = class(TObject)
  function dep_004EF158: TE;
end;
TCC = class(TObject)
  Pad0: array[0..$167] of Byte;
  F16C: TD;
end;
TB4 = class(TObject)
  Pad0: array[0..$C7] of Byte;
  FCC: TCC;
end;
T100 = class(TObject)
  Pad0: array[0..$AF] of Byte;
  FB4: TB4;
end;
TV00777DCC = class(TObject)
  Pad0: array[0..$FB] of Byte;
  F100: T100;
  function dep_00777A30: TA;
  procedure sub_00777DCC(A: TObject; X: TX);
end;
implementation
function TW190.dep_0085AAE4: Boolean; begin Result := False; end;
procedure TW190.dep_0085AB7C(B: Byte); begin end;
procedure TA.dep_00813FF0(X: TX); begin end;
procedure TW64.dep_0088F1B8(O: TW190; X: TX; S: TObject); begin end;
procedure TW64.dep_0088F244(O: TW190; X: TX); begin end;
function TE.dep_004ED140: Boolean; begin Result := False; end;
function TD.dep_004EF158: TE; begin Result := nil; end;
function TV00777DCC.dep_00777A30: TA; begin Result := nil; end;
procedure TV00777DCC.sub_00777DCC(A: TObject; X: TX);
begin
  if (F100 <> nil) and not dep_00777A30.F169 and F100.FB4.FCC.F16C.dep_004EF158.dep_004ED140 then begin
    if dep_00777A30.F178.F190.F30 and dep_00777A30.F178.F190.dep_0085AAE4 then begin
      dep_00777A30.F178.F190.dep_0085AB7C(2);
      X.F64.dep_0088F1B8(dep_00777A30.F178.F190, X, Self);
    end;
    dep_00777A30.F168 := True;
    dep_00777A30.dep_00813FF0(X);
    if dep_00777A30.F178.F190.F30 and dep_00777A30.F178.F190.dep_0085AAE4 then
      X.F64.dep_0088F244(dep_00777A30.F178.F190, X);
  end;
end;
end.
