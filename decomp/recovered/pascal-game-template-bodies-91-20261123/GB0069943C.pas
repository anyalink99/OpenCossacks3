unit GB0069943C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR4 = record P: Pointer; end;
TPt = record X, Y: Integer; end;
TM = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F10: Integer; F14: Integer; F18: Integer; F1C: Integer;
  procedure dep_0085D154(Y, X: Integer; N: Integer; var A, B: Integer);
  function dep_0085DDF0: Integer;
  procedure dep_0085F800(P: Pointer);
end;
TC = class(TObject)
  Pad: array[0..$24-4-1] of Byte;
  F24: Pointer;
  function dep_007D9374(const V: TVec3): TPt;
end;
T5C = class(TObject)
  F4: TC;
end;
T4C = class(TObject)
  Pad: array[0..$5C-4-1] of Byte;
  F5C: T5C;
end;
T38 = class(TObject)
  F4: Integer; F8: Integer; FC: TM;
end;
T74 = class(TObject)
  Pad: array[0..$38-4-1] of Byte;
  F38: T38;
end;
TD = class(TObject)
  Pad: array[0..$74-4-1] of Byte;
  F74: T74;
end;
TW = class(TObject)
  Pad: array[0..$4C-4-1] of Byte;
  F4C: T4C;
  function dep_00705DBC: TD;
end;
function dep_00705944: TW;
function dep_004A2144(X, Y, Z: Single): TVec3;
function sub_0069943C(Z1, X1, Z2, X2: Single): Integer; stdcall;
implementation
procedure TM.dep_0085D154(Y, X: Integer; N: Integer; var A, B: Integer); begin end;
function TM.dep_0085DDF0: Integer; begin Result := 0; end;
procedure TM.dep_0085F800(P: Pointer); begin end;
function TC.dep_007D9374(const V: TVec3): TPt; begin end;
function TW.dep_00705DBC: TD; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function sub_0069943C(Z1, X1, Z2, X2: Single): Integer; stdcall;
var A, B: Integer; R: TPt; P: Pointer;
begin
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  if dep_00705944.dep_00705DBC <> nil then
    with dep_00705944.dep_00705DBC.F74.F38.FC do
    begin
      R := dep_00705944.F4C.F5C.F4.dep_007D9374(dep_004A2144(Z1, 0, X1));
      dep_0085D154(R.Y, R.X, 10, A, B);
      F10 := B;
      F14 := A;
      R := dep_00705944.F4C.F5C.F4.dep_007D9374(dep_004A2144(Z2, 0, X2));
      dep_0085D154(R.Y, R.X, 10, A, B);
      F18 := B;
      F1C := A;
      Result := dep_0085DDF0;
      P := dep_00705944.F4C.F5C.F4.F24; dep_0085F800(P);
    end
  else
    Result := 0;
end;
end.
