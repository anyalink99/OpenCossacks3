unit GB00861E24W0;
interface
type
TW00861E24_0 = class;
TV00861E24 = class;
TW00861E24_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00861E94: AnsiString;
end;
TV00861E24 = class(TObject)
  procedure dep_00861EC4(P0: Integer);
  procedure dep_00861EAC(const P0: AnsiString);
  procedure sub_00861E24(A: TW00861E24_0; B: Integer);
end;
TC008616E8 = class(TW00861E24_0) end;
implementation
function TW00861E24_0.dep_00861E94: AnsiString;
begin Result := ''; end;
procedure TV00861E24.dep_00861EC4(P0: Integer);
begin end;
procedure TV00861E24.dep_00861EAC(const P0: AnsiString);
begin end;
procedure TV00861E24.sub_00861E24(A: TW00861E24_0; B: Integer);
begin
  if not (A is TC008616E8) then Exit;
with TW00861E24_0(A) do begin
  dep_00861EC4(FC);
  dep_00861EAC(dep_00861E94);
end;
end;
end.
