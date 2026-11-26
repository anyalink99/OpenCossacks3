unit GB0060ECB4;
//SYM sub_0060ECB4
interface
type
TQ = class(TObject) function dep_005DE18C(B, C: Integer; X: Integer): AnsiString; end;
TL = class(TObject) Pad0: array[0..$13C-5] of Byte; F13C: TQ; end;
TR = class(TObject) Pad0: array[0..$50-5] of Byte; F50: TL; end;
TM = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TR; end;
var
  dep_009044D0: array[0..255] of WideString;
function dep_00705944: TM;
function dep_004A6E54(A, B, C: Integer): Integer;
procedure sub_0060ECB4(A, B, C: Integer); stdcall;
implementation
function TQ.dep_005DE18C(B, C: Integer; X: Integer): AnsiString; begin end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A6E54(A, B, C: Integer): Integer; begin Result := 0; end;
procedure sub_0060ECB4(A, B, C: Integer); stdcall;
begin
  A := dep_004A6E54(A, 0, $FF);
  dep_009044D0[A] := dep_00705944.F4C.F50.F13C.dep_005DE18C(B, C, 0);
end;
end.
