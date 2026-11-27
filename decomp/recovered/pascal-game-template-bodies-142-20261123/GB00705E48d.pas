unit GB00705E48d;
interface
type
TS = class(TObject)
  Pad: array[0..$13C-5] of Byte;
  F13C: Integer;
end;
TP = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TS;
end;
TC005E0858 = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: Integer;
  constructor dep_005E2924(P: TP);
end;
TX = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TP;
  Pad2: array[0..$7C-$50-1] of Byte;
  F7C: TC005E0858;
  function sub_00705E48: TC005E0858;
end;
implementation
constructor TC005E0858.dep_005E2924(P: TP); begin end;
function TX.sub_00705E48: TC005E0858;
begin
  if F7C = nil then
  begin
    F7C := TC005E0858.dep_005E2924(F4C);
    F7C.F50 := F4C.F50.F13C;
  end;
  Result := F7C;
end;
end.
