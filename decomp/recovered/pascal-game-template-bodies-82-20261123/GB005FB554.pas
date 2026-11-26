unit GB005FB554;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TS = class(TObject)
  procedure dep_00777604(const V: TVec4);
end;
TR = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TS;
end;
TQ = class(TObject)
  function dep_007101F0: TR;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TQ;
end;
function dep_00705944: TG;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
procedure sub_005FB554(A, B, C, D: Single); stdcall;
implementation
procedure TS.dep_00777604(const V: TVec4); begin end;
function TQ.dep_007101F0: TR; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure sub_005FB554(A, B, C, D: Single); stdcall;
begin
  dep_00705944.F4C.dep_007101F0.FD8.dep_00777604(dep_004A21E8(A, B, C, D));
end;
end.
