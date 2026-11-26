//@sub_00686570
unit GB00686570;
interface
type
TC = class(TObject)
  Pad: array[0..$140-5] of Byte;
  F140: Integer;
  F144: Integer;
end;
TB = class(TObject)
  Pad: array[0..$6C-5] of Byte;
  F6C: TC;
end;
TA = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TA;
procedure sub_00686570(A, B: Integer); stdcall;
implementation
function dep_00705944: TA; begin Result := nil; end;
procedure sub_00686570(A, B: Integer); stdcall;
begin
  dep_00705944.F4C.F6C.F140 := A;
  dep_00705944.F4C.F6C.F144 := B;
end;
end.
