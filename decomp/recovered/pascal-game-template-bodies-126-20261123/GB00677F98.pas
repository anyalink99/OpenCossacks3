unit GB00677F98;
interface
type
TY = class(TObject) end;
TS = class(TObject)
  function dep_0057E6A0(P: Integer): TY;
end;
TR = class(TObject)
  Pad0: array[4..$267] of Byte;
  F268: TS;
end;
TQ = class(TObject)
  function dep_00710248: TR;
end;
TG = class(TObject)
  Pad0: array[4..$4B] of Byte;
  F4C: TQ;
  function dep_007061C8(A: Integer): TObject;
end;
TT = class(TObject)
  procedure dep_005A8B6C(Y: TY; B: Byte);
  procedure dep_005A8AC4(Y: TY; B: Byte);
  procedure dep_005A8A1C(Y: TY; B: Byte);
end;
TC005A8E28 = class(TObject)
  function dep_005A9D1C: TT;
  function dep_005A9D8C: TT;
end;
TC005A7CC0 = class(TT) end;
TC005F4458 = class(TObject)
  Pad0: array[4..$2A7] of Byte;
  F2A8: TT;
end;
TC005F4650 = class(TObject)
  Pad0: array[4..$267] of Byte;
  F268: TObject;
end;
function dep_00705944: TG;
procedure sub_00677F98(A, K, P: Integer; B: Byte); stdcall;
implementation
function TS.dep_0057E6A0(P: Integer): TY; begin Result := nil; end;
function TQ.dep_00710248: TR; begin Result := nil; end;
function TG.dep_007061C8(A: Integer): TObject; begin Result := nil; end;
procedure TT.dep_005A8B6C(Y: TY; B: Byte); begin end;
procedure TT.dep_005A8AC4(Y: TY; B: Byte); begin end;
procedure TT.dep_005A8A1C(Y: TY; B: Byte); begin end;
function TC005A8E28.dep_005A9D1C: TT; begin Result := nil; end;
function TC005A8E28.dep_005A9D8C: TT; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00677F98(A, K, P: Integer; B: Byte); stdcall;
var O: TObject;
begin
  O := dep_00705944.dep_007061C8(A);
  if (O <> nil) and (O is TC005F4650) then
    O := TC005F4650(O).F268;
  if (O <> nil) and (O is TC005A8E28) then
  begin
    case K of
    0: TC005A8E28(O).dep_005A9D1C.dep_005A8B6C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    1: TC005A8E28(O).dep_005A9D1C.dep_005A8AC4(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    2: TC005A8E28(O).dep_005A9D1C.dep_005A8A1C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    3: TC005A8E28(O).dep_005A9D8C.dep_005A8B6C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    4: TC005A8E28(O).dep_005A9D8C.dep_005A8AC4(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    5: TC005A8E28(O).dep_005A9D8C.dep_005A8A1C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    end;
  end
  else if (O <> nil) and (O is TC005A7CC0) then
  begin
    case K of
      0: TC005A7CC0(O).dep_005A8B6C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
      1: TC005A7CC0(O).dep_005A8AC4(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
      2: TC005A7CC0(O).dep_005A8A1C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    end;
  end
  else if (O <> nil) and (O is TC005F4458) then
  begin
    case K of
        0: TC005F4458(O).F2A8.dep_005A8B6C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
        1: TC005F4458(O).F2A8.dep_005A8AC4(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
        2: TC005F4458(O).F2A8.dep_005A8A1C(dep_00705944.F4C.dep_00710248.F268.dep_0057E6A0(P), B);
    end;
  end;
end;
end.
