library Carrier;

uses
  frmPFXTracer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXTracer;
    1: Result := @FormPFXTracer;
  end;
end;

exports
  Keep;

begin
end.
