unit GB00731750;
interface
type
TE = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00730250(I: Integer): TE;
end;
TA = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TL;
end;
TB = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00730944(I: Integer): TA;
end;
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TB;
end;
TM = class(TObject)
  function dep_0072F904(X: Integer): Integer;
end;
TN = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TM;
end;
TQ = class(TObject)
  Pad0: array[0..$1A8-5] of Byte;
  F1A8: TN;
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TQ;
  function dep_00425DDC: Integer;
  function dep_00731360(I: Integer): TC;
  procedure sub_00731750;
end;
implementation
function TL.dep_00730250(I: Integer): TE; begin Result := nil; end;
function TB.dep_00730944(I: Integer): TA; begin Result := nil; end;
function TM.dep_0072F904(X: Integer): Integer; begin Result := 0; end;
function TV.dep_00425DDC: Integer; begin Result := 0; end;
function TV.dep_00731360(I: Integer): TC; begin Result := nil; end;
procedure TV.sub_00731750;
var I, J, K: Integer; E: TE;
begin
  for I := 0 to dep_00425DDC - 1 do
    for J := 0 to dep_00731360(I).F18.FC - 1 do
      for K := 0 to dep_00731360(I).F18.dep_00730944(J).F5C.FC - 1 do begin
        E := dep_00731360(I).F18.dep_00730944(J).F5C.dep_00730250(K);
        E.F8 := F18.F1A8.F8.dep_0072F904(E.F4);
      end;
end;
end.
