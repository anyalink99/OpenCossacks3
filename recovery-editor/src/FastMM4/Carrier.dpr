library Carrier;

uses
  FastMM4;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := @GetMemoryManagerState;
end;

exports
  Keep;

begin
end.
