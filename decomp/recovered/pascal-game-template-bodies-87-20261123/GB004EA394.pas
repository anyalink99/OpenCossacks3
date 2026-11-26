unit GB004EA394;
//keep ["TC004E7118"]
interface
type
TC004E7118 = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
end;
TP = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure dep_00425698(Source: TObject);
end;
TOSWBlankImage = class(TP)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
  procedure Assign(Source: TObject);
end;
implementation
procedure TP.V0; begin end;
procedure TP.V1; begin end;
procedure TP.V2; begin end;
procedure TP.V3; begin end;
procedure TP.V4; begin end;
procedure TP.V5; begin end;
procedure TP.V6; begin end;
procedure TP.V7; begin end;
procedure TP.V8; begin end;
procedure TP.V9; begin end;
procedure TP.V10; begin end;
procedure TP.V11; begin end;
procedure TP.V12; begin end;
procedure TP.V13; begin end;
procedure TP.dep_00425698(Source: TObject); begin end;
procedure TOSWBlankImage.Assign(Source: TObject);
begin
  if Source <> nil then begin
    if Source is TC004E7118 then begin
      with TC004E7118(Source) do begin
        Self.F2C := F2C;
        Self.F30 := F30;
      end;
      V13;
    end else dep_00425698(Source);
  end else dep_00425698(Source);
end;
end.