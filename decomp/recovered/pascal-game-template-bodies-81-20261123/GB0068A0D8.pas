unit GB0068A0D8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TPt = record X, Y: Integer; end;
TQ = class(TObject)
  function dep_007D9374(const V: TVec3): TPt;
  procedure dep_007D788C(G, X: Integer; F: Single; N: Integer);
end;
TI = class(TObject)
  F4: TQ;
end;
TH = class(TObject)
  Pad: array[0..$5C-4-1] of Byte;
  F5C: TI;
end;
TG = class(TObject)
  Pad: array[0..$4C-4-1] of Byte;
  F4C: TH;
end;
var dep_00904900: Integer;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_00705944: TG;
function dep_004A64E4(C: Single; Y: Integer): Single; stdcall;
procedure sub_0068A0D8(A, B, C: Single; N: Integer); stdcall;
implementation
function TQ.dep_007D9374(const V: TVec3): TPt; begin end;
procedure TQ.dep_007D788C(G, X: Integer; F: Single; N: Integer); begin end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A64E4(C: Single; Y: Integer): Single; stdcall; begin Result := 0; end;
procedure sub_0068A0D8(A, B, C: Single; N: Integer); stdcall;
var P: TPt;
begin
  P := dep_00705944.F4C.F5C.F4.dep_007D9374(dep_004A2144(A, 0, B));
  dep_00705944.F4C.F5C.F4.dep_007D788C(dep_00904900, P.X, dep_004A64E4(C, P.Y), N);
end;
end.
