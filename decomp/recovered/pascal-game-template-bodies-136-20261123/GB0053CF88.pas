unit GB0053CF88;
interface
type
TCI = record Pad: array[0..$23] of Byte; end;
TOSWCharInfoArray = array of TCI;
TF = class(TObject)
  procedure dep_0053C180(P: TF);
end;
TP = class(TObject)
  procedure Assign(Source: TObject); virtual;
end;
TC0053AE48 = class(TP)
  Pad0: array[0..$34-5] of Byte;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..$40-$3C-1] of Byte;
  F40: TOSWCharInfoArray;
  F44: Integer;
  F48: Integer;
  F4C: TF;
  F50: AnsiString;
  procedure Assign(Source: TObject); override;
end;
implementation
procedure TF.dep_0053C180(P: TF); begin end;
procedure TP.Assign(Source: TObject); begin end;
procedure TC0053AE48.Assign(Source: TObject);
begin
  if Source is TC0053AE48 then
    with TC0053AE48(Source) do begin
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F44 := F44;
      Self.F40 := Copy(F40, 0, Self.F44);
      Self.F48 := F48;
      Self.F4C.dep_0053C180(F4C);
      Self.F50 := F50;
    end
  else inherited Assign(Source);
end;
end.
