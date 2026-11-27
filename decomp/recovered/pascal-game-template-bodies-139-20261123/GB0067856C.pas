unit GB0067856C;
//M sub_0067856C
//K TC005A8E28
//K TC005A7CC0
interface
type
TV = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: Integer;
  F26C: Integer;
  F270: Integer;
end;
TC005A8E28 = class(TObject)
  function dep_005A9D1C: TV;
  function dep_005A9D8C: TV;
end;
TC005A7CC0 = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: Integer;
  F26C: Integer;
  F270: Integer;
end;
TG = class(TObject)
  function dep_007061C8(N: Pointer): TObject;
end;
function dep_00705944: TG;
function sub_0067856C(N: Pointer; K: Integer): Integer; stdcall;
implementation
function TC005A8E28.dep_005A9D1C: TV; begin Result := nil; end;
function TC005A8E28.dep_005A9D8C: TV; begin Result := nil; end;
function TG.dep_007061C8(N: Pointer): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_0067856C(N: Pointer; K: Integer): Integer; stdcall;
var O: TObject;
begin
  O := dep_00705944.dep_007061C8(N);
  if (O <> nil) and (O is TC005A8E28) then
    case K of
      0: Result := TC005A8E28(O).dep_005A9D1C.F270;
      1: Result := TC005A8E28(O).dep_005A9D1C.F268;
      2: Result := TC005A8E28(O).dep_005A9D1C.F26C;
      3: Result := TC005A8E28(O).dep_005A9D8C.F270;
      4: Result := TC005A8E28(O).dep_005A9D8C.F268;
      5: Result := TC005A8E28(O).dep_005A9D8C.F26C;
    else Result := 0;
    end
  else if (O <> nil) and (O is TC005A7CC0) then
    case K of
      0: Result := TC005A7CC0(O).F270;
      1: Result := TC005A7CC0(O).F268;
      2: Result := TC005A7CC0(O).F26C;
    else Result := 0;
    end
  else Result := 0;
end;
end.
