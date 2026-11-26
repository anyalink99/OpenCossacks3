//@TOSWStaticImposterBuilder.SetSampleSize
unit GB0055F2B0;
interface
type
TOSWStaticImposterBuilder = class(TObject)
  Pad: array[0..$7C-5] of Byte;
  F7C: Integer;
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v34(Sender: TObject); virtual;
  procedure SetSampleSize(Value: Integer);
end;
function dep_0089A218(V: Integer): Integer;
implementation
function dep_0089A218(V: Integer): Integer; begin Result := 0; end;
procedure TOSWStaticImposterBuilder.v0; begin end;
procedure TOSWStaticImposterBuilder.v1; begin end;
procedure TOSWStaticImposterBuilder.v2; begin end;
procedure TOSWStaticImposterBuilder.v3; begin end;
procedure TOSWStaticImposterBuilder.v4; begin end;
procedure TOSWStaticImposterBuilder.v5; begin end;
procedure TOSWStaticImposterBuilder.v6; begin end;
procedure TOSWStaticImposterBuilder.v7; begin end;
procedure TOSWStaticImposterBuilder.v8; begin end;
procedure TOSWStaticImposterBuilder.v9; begin end;
procedure TOSWStaticImposterBuilder.v10; begin end;
procedure TOSWStaticImposterBuilder.v11; begin end;
procedure TOSWStaticImposterBuilder.v12; begin end;
procedure TOSWStaticImposterBuilder.v34(Sender: TObject); begin end;
procedure TOSWStaticImposterBuilder.SetSampleSize(Value: Integer);
begin
  Value := dep_0089A218(Value);
  if Value < 8 then Value := 8;
  if Value > 1024 then Value := 1024;
  if Value <> F7C then begin
    F7C := Value;
    v34(Self);
  end;
end;
end.
