library Carrier;

uses
  frmCloudsCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TCloudsCollectionForm;
    1: Result := @CloudsCollectionForm;
    2: Result := @ReleaseCloudsCollectionForm;
  end;
end;

procedure Use(Form: TCloudsCollectionForm); stdcall;
begin
  Form.CloudsCollection := nil;
  Form.MaterialLibraryInterface := nil;
  Form.CloudsBlock := nil;
end;

exports
  Keep, Use;

begin
end.
