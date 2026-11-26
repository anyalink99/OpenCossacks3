unit GB00864B74;
//va=864B74
//size=67
//sym=TA.sub_00864B74
//keep=@TA.sub_00864B74
interface
type
TB = class(TObject)
end;
TM = class(TObject)
  function dep_00732414(P: TB; Q: Integer): Boolean;
end;
TK = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TM;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TK;
  F50: TB;
end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure sub_00864B74(P: TB);
end;
function dep_00705944: TG;
implementation
function TM.dep_00732414(P: TB; Q: Integer): Boolean; begin Result := False; end;
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2; begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure TA.sub_00864B74(P: TB);
var O: TB;
begin
  if dep_00705944.F4C.F6C.dep_00732414(P, F1C) then
  begin
    O := dep_00705944.F50;
    dep_00705944.F50 := P;
    V2;
    dep_00705944.F50 := O;
  end;
end;
end.
