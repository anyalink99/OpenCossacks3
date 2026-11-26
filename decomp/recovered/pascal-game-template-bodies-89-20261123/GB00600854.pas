//@sub_00600854
unit GB00600854;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00890D28: TVec3;
end;
TQ = class(TObject)
  Pad: array[0..$44-5] of Byte;
  F44: TR;
end;
TP = class(TObject)
  function dep_00710280: TQ;
end;
TA = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TP;
end;
function dep_00705944: TA;
function dep_004A31FC(const V: TVec3): Single;
function sub_00600854: Single;
implementation
function TR.dep_00890D28: TVec3; begin end;
function TP.dep_00710280: TQ; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function dep_004A31FC(const V: TVec3): Single; begin Result := 0; end;
function sub_00600854: Single;
begin
  Result := dep_004A31FC(dep_00705944.F4C.dep_00710280.F44.dep_00890D28);
end;
end.
