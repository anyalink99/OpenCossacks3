unit GB00678914;
interface
type
TC005F6E24 = class(TObject)
  procedure dep_005F7D3C(V: Integer);
  procedure dep_005F7D00(V: Integer);
  procedure dep_005F7D48(V: Integer);
  procedure dep_005F7D24(V: Integer);
  procedure dep_005F7CE8(V: Integer);
  procedure dep_005F7D0C(V: Integer);
  procedure dep_005F7D30(V: Integer);
  procedure dep_005F7D18(V: Integer);
  procedure dep_005F7CF4(V: Integer);
end;
var dep_005F6E24: TClass;
function dep_00705944: TObject;
function dep_007061C8(A: TObject; H: Integer): TObject;
procedure sub_00678914(H, Kind, V: Integer); stdcall;
implementation
procedure TC005F6E24.dep_005F7D3C(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D00(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D48(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D24(V: Integer); begin end;
procedure TC005F6E24.dep_005F7CE8(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D0C(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D30(V: Integer); begin end;
procedure TC005F6E24.dep_005F7D18(V: Integer); begin end;
procedure TC005F6E24.dep_005F7CF4(V: Integer); begin end;
function dep_00705944: TObject; begin Result := nil; end;
function dep_007061C8(A: TObject; H: Integer): TObject; begin Result := nil; end;
procedure sub_00678914(H, Kind, V: Integer); stdcall;
var O: TObject;
begin
  O := dep_007061C8(dep_00705944, H);
  if (O <> nil) and (O is dep_005F6E24) then
  case Kind of
    0: TC005F6E24(O).dep_005F7D3C(V);
    1: TC005F6E24(O).dep_005F7D00(V);
    2: TC005F6E24(O).dep_005F7D48(V);
    3: TC005F6E24(O).dep_005F7D24(V);
    4: TC005F6E24(O).dep_005F7CE8(V);
    -1: TC005F6E24(O).dep_005F7D0C(V);
    -2: TC005F6E24(O).dep_005F7D30(V);
    -3: TC005F6E24(O).dep_005F7D18(V);
    -4: TC005F6E24(O).dep_005F7CF4(V);
  end;
end;
end.
