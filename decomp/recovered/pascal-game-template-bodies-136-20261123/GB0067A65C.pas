unit GB0067A65C;
interface
type
TQ = record A, B, C, D: Single; end;
TC005F4458 = class(TObject)
  procedure dep_005F606C(const Q: TQ; K: Integer; R: Integer);
end;
TC005F4650 = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: TObject;
end;
TG = class(TObject)
  function dep_007061C8(N: Pointer): TObject;
end;
TH = class(TObject)
end;
var dep_008FCA1C: TH;
function dep_00705944: TG;
function dep_00895358(H: TH; A, B, C: Integer): Integer;
function dep_004A21E8(A, B, C, D: Single): TQ;
procedure sub_0067A65C(N: Pointer; X1, Y1, X2, Y2: Single; K, M: Integer); stdcall;
implementation
procedure TC005F4458.dep_005F606C(const Q: TQ; K: Integer; R: Integer); begin end;
function TG.dep_007061C8(N: Pointer): TObject; begin Result := nil; end;
function dep_00895358(H: TH; A, B, C: Integer): Integer; begin Result := 0; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A21E8(A, B, C, D: Single): TQ; begin end;
procedure sub_0067A65C(N: Pointer; X1, Y1, X2, Y2: Single; K, M: Integer); stdcall;
var R: Integer; O: TObject;
begin
  O := dep_00705944.dep_007061C8(N);
  if (O <> nil) and (O is TC005F4650) then
    O := TC005F4650(O).F268;
  R := dep_00895358(TH(Integer(dep_008FCA1C) * 1), 1, M, 0);
  R := R; R := R; R := R; R := R; R := R; R := R;
  if (O <> nil) and (O is TC005F4458) then
      TC005F4458(O).dep_005F606C(dep_004A21E8(X1, Y1, X2, Y2), K, R);
end;
end.
