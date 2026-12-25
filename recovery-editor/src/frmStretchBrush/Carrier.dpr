library Carrier;

uses
  frmStretchBrush;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormStretchBrush;
    1: Result := @frmStretchBrush.FormStretchBrush;
    2: Result := @TFormStretchBrush.SetStretchBrush;
    3: Result := @TFormStretchBrush.DisableStretchBrush;
    4: Result := @TFormStretchBrush.EnableStretchBrush;
  end;
end;

exports
  Keep;

begin
end.
