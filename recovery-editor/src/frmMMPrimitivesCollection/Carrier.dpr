library Carrier;

uses
  frmMMPrimitivesCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFrmMMPrimitivesCollection;
    1: Result := @FormMMPrimitivesCollection;
  end;
end;

procedure Use(Form: TFrmMMPrimitivesCollection); stdcall;
begin
  Form.PrimitiveCollection := nil;
  Form.Selected := nil;
end;

exports
  Keep, Use;

begin
end.
