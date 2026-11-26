unit GB006D66BC;
interface
type
TEv = procedure(Sender: TObject) of object;
TC = class(TObject) end;
TP = class(TObject) end;
TQ = class(TObject)
  Pad0: array[0..$5D-5] of Byte;
  F5D: Boolean;
  Pad1: array[0..$13C-$5E-1] of Byte;
  F13C: TC;
  function dep_006D2B64: Single;
  procedure dep_006CDC44(E: TEv);
end;
TL = class(TObject)
  function dep_0089DF38(P: TP): Integer;
  procedure dep_0089DD90(P: TP);
end;
TV = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TL;
  function dep_004CC5C8: TC;
  function dep_006D6638(P: TP): Single;
  function dep_006D6040(P: TP): TQ;
  function dep_006D6098(P: TP; S: Single): TQ;
  procedure dep_006D67E4(Sender: TObject);
  function sub_006D66BC(P: TP): Boolean;
end;
implementation
function TQ.dep_006D2B64: Single; begin Result := 0; end;
procedure TQ.dep_006CDC44(E: TEv); begin end;
function TL.dep_0089DF38(P: TP): Integer; begin Result := 0; end;
procedure TL.dep_0089DD90(P: TP); begin end;
function TV.dep_004CC5C8: TC; begin Result := nil; end;
function TV.dep_006D6638(P: TP): Single; begin Result := 0; end;
function TV.dep_006D6040(P: TP): TQ; begin Result := nil; end;
function TV.dep_006D6098(P: TP; S: Single): TQ; begin Result := nil; end;
procedure TV.dep_006D67E4(Sender: TObject); begin end;
function TV.sub_006D66BC(P: TP): Boolean;
var S: Single; O: TQ; C: TC;
begin
  C := dep_004CC5C8;
  if (C <> nil) and (P <> nil) then begin
    S := dep_006D6638(P);
    O := dep_006D6040(P);
    if (O = nil) or (O.F13C = nil) or O.F5D or (C = O.F13C) or (O.dep_006D2B64 > S) then begin
      O := dep_006D6098(P, S);
      if O <> nil then O.F13C := C;
    end;
    if (O <> nil) and (F5C.dep_0089DF38(P) = -1) then begin
      F5C.dep_0089DD90(P);
      O.dep_006CDC44(dep_006D67E4);
    end;
  end;
end;
end.
