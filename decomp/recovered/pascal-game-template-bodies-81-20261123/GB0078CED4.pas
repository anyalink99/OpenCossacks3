unit GB0078CED4;
//SYM TX.sub_0078CED4
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad0: array[0..$84-5] of Byte;
  F84: TVec3;
  function dep_00789CDC: TVec3;
end;
TQ = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(I: Integer): TE;
end;
TR = class(TObject) Pad0: array[0..$6C-5] of Byte; F6C: TQ; end;
TX = class(TQ)
  F4: Integer;
  F8: TR;
  function sub_0078CED4(A, B: Integer): Single;
end;
function dep_004A3910(const A, B: TVec3): Single;
implementation
function TE.dep_00789CDC: TVec3; begin end;
function TQ.dep_0078A374: Integer; begin Result := 0; end;
function TQ.dep_0078A03C(I: Integer): TE; begin Result := nil; end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function TX.sub_0078CED4(A, B: Integer): Single;
begin
  Result := -1;
  if (A >= 0) and (A <= dep_0078A374 - 1) and (B >= 0) and (B <= F8.F6C.dep_0078A374 - 1) then begin
    Result := dep_004A3910(dep_0078A03C(A).F84, F8.F6C.dep_0078A03C(B).dep_00789CDC);
  end;
end;
end.
