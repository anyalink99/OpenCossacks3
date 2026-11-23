unit GB0056D9CC;
{$G+}
interface
uses GC0056D9CC;
type
TV0056D9CC = class;
TV0056D9CC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Single;
  Pad1: array[0..119] of Byte;
  F84: Boolean;
  procedure sub_0056D9CC;
end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
procedure TV0056D9CC.sub_0056D9CC;
begin
  if not F84 then Exit;
  dep_00903108(dep_004A6A5C((F8 * 255.0)));
end;
end.
