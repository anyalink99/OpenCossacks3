unit GB005FB614;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TD = class(TObject)
  procedure dep_00777634(const V: TVec4);
end;
TR = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TD;
end;
TB = class(TObject)
  function dep_007101F0: TR;
end;
TM = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TM;
function dep_004A21E8(A, B, C, D: Single): TVec4;
procedure sub_005FB614(A, B, C, D: Single); stdcall;
implementation
procedure TD.dep_00777634(const V: TVec4); begin end;
function TB.dep_007101F0: TR; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A21E8(A, B, C, D: Single): TVec4; begin end;
procedure sub_005FB614(A, B, C, D: Single); stdcall;
begin
  dep_00705944.F4C.dep_007101F0.FD8.dep_00777634(dep_004A21E8(A, B, C, D));
end;
end.
