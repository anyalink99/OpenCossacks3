library Carrier;

uses
  frmCloudsBlock;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCloudsBlockForm;
    1: Result := @CloudsBlockForm;
    2: Result := @ReleaseCloudsBlockForm;
  end;
end;

procedure Use(Form: TCloudsBlockForm); stdcall;
begin
  Form.CloudsBlock := nil;
end;

exports
  Keep, Use;

begin
end.
