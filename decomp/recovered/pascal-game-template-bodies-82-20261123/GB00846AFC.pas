unit GB00846AFC;
interface
type
TS = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function Read(var Buffer; Count: Integer): Integer; virtual; abstract;
end;
procedure sub_00846AFC(St: TS; var S: WideString);
implementation
procedure sub_00846AFC(St: TS; var S: WideString);
var L: Integer;
begin
  S := '';
  if St <> nil then
    if St.Read(L, 4) = 4 then begin
      SetLength(S, L);
      St.Read(Pointer(S)^, L * 2);
    end;
end;
end.
