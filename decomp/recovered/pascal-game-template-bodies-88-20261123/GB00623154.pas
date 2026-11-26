unit GB00623154;
//sym TC00612E80.slot2
//keep ["TC00612E80"]
interface
type
TC00612E80 = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50, F54: Integer;
  F58, F59, F5A: Byte;
  F5C, F60, F64: Integer;
  F68, F6C: AnsiString;
  F70, F74: Integer;
  F78: Byte;
  procedure dep_006204BC(Source: TObject);
  procedure slot2(Source: TObject);
end;
implementation
procedure TC00612E80.dep_006204BC(Source: TObject); begin end;
procedure TC00612E80.slot2(Source: TObject);
begin
  if Source is TC00612E80 then
    with TC00612E80(Source) do begin
      Self.F50 := F50;
      Self.F54 := F54;
      Self.F58 := F58;
      Self.F59 := F59;
      Self.F5A := F5A;
      Self.F5C := F5C;
      Self.F60 := F60;
      Self.F64 := F64;
      Self.F68 := F68;
      Self.F6C := F6C;
      Self.F70 := F70;
      Self.F74 := F74;
      Self.F78 := F78;
    end;
  dep_006204BC(Source);
end;
end.
