unit GB00739268;
interface
type
TWR = class;
TWU = class;
TWQ1 = class(TObject)
  procedure dep_0054446C;
end;
TWQ2 = class(TObject)
  procedure dep_008509C4;
end;
TWQ = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TWQ1;
  F20: TWQ2;
end;
TWT = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TWU;
end;
TWR = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_0082E3E4: TWT;
end;
TWU = class(TObject)
  procedure dep_0082DB18(A: TWR; B: TWQ1);
end;
TWS = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  F1C: TWQ;
  function dep_00576E34: TWR;
end;
TWA = class(TObject)
  procedure dep_00753160(B: Boolean);
end;
TWC = class(TObject)
  Pad0: array[0..381] of Byte;
  F182: Byte;
end;
TWB = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TWC;
  FD0: TWR;
  procedure dep_0080CFCC(A: TWR);
end;
TV00739268 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TWS;
  function dep_00739C20: TWA;
  function dep_00739BF8: TWB;
  procedure dep_007391F8;
  procedure SetSeasonSet(Value: TWS);
end;
implementation
procedure TWQ1.dep_0054446C; begin end;
procedure TWQ2.dep_008509C4; begin end;
function TWR.dep_0082E3E4: TWT; begin Result := nil; end;
procedure TWU.dep_0082DB18(A: TWR; B: TWQ1); begin end;
function TWS.dep_00576E34: TWR; begin Result := nil; end;
procedure TWA.dep_00753160(B: Boolean); begin end;
procedure TWB.dep_0080CFCC(A: TWR); begin end;
function TV00739268.dep_00739C20: TWA; begin Result := nil; end;
function TV00739268.dep_00739BF8: TWB; begin Result := nil; end;
procedure TV00739268.dep_007391F8; begin end;
procedure TV00739268.SetSeasonSet(Value: TWS);
var S: TWR;
begin
  if Value.dep_00576E34 = nil then Exit;
  if (F18 <> nil) and (dep_00739C20 <> nil) then
    dep_00739C20.dep_00753160(True);
  if F18 <> nil then if F18.F1C <> nil then if dep_00739BF8 <> nil then
    if (Value <> F18) or (dep_00739BF8.FD0 <> F18.dep_00576E34) then begin
      if F18.F1C.F1C <> nil then F18.F1C.F1C.dep_0054446C;
      if F18.F1C.F20 <> nil then F18.F1C.F20.dep_008509C4;
    end;
  F18 := Value;
  S := F18.dep_00576E34;
  if S.F8 >= 0 then
    S.dep_0082E3E4.F10.dep_0082DB18(F18.dep_00576E34, F18.F1C.F1C);
  if dep_00739BF8 <> nil then begin
    dep_00739BF8.dep_0080CFCC(F18.dep_00576E34);
    dep_00739BF8.FCC.F182 := F18.F18;
  end;
  dep_007391F8;
end;
end.
