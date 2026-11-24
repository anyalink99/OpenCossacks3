unit GB0062A220;
{$G+}
interface
uses GC0062A220;
type
TW0062A220_0 = ^TW0062A220_0R;
TV0062A220 = class;
TW0062A220_2 = class;
TW0062A220_0R = record
  F0: Double;
end;
TV0062A220 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  function dep_004CC5C8: Integer;
  procedure sub_0062A220(A: TW0062A220_0);
end;
TW0062A220_2 = class(TObject)

end;
function dep_00872CE4: Integer;
function dep_00872DBC(P0: Integer): Single;
function dep_00710238(P0: TObject): Integer;
procedure dep_00828728(P0: Integer; P1: Integer);
implementation
var
  dep_008FA508: TW0062A220_2 absolute GC0062A220.dep_008FA508;
function TV0062A220.dep_004CC5C8: Integer;
begin Result := 0; end;
function dep_00872CE4: Integer;
begin Result := 0; end;
function dep_00872DBC(P0: Integer): Single;
begin Result := 0; end;
function dep_00710238(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_00828728(P0: Integer; P1: Integer);
begin end;
procedure TV0062A220.sub_0062A220(A: TW0062A220_0);
var S0: Single;
begin
  S0 := (dep_00872DBC(dep_00872CE4) * A.F0);
  FC := (FC - S0);
  if FC > 0.0 then Exit;
  if Pointer(dep_008FA508) <> nil then begin
dep_00828728(dep_00710238(dep_008FA508), dep_004CC5C8);
end;
  Self.Free;
end;
end.
