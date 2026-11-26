unit GB00514F3C;
//sym TC00514058.Assign
//keep ["TC00514058", "TC00513ABC"]
interface
type
TR14 = record A: Integer; end;
TC00513ABC = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: TR14;
  F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C, F40: Integer;
  F44: Byte;
end;
TC00514058 = class(TObject)
  F4, F8: Integer;
  FC: Byte;
  F10: Integer;
  F14, F18, F1C, F20, F24, F28, F2C, F30: Integer;
  F34: AnsiString;
  F38: Integer;
  F3C: AnsiString;
  F40: set of 0..7;
  F44, F48, F4C, F50, F54: Integer;
  procedure dep_00425698(Source: TObject);
  procedure Assign(Source: TObject);
end;
implementation
procedure TC00514058.dep_00425698(Source: TObject); begin end;
procedure TC00514058.Assign(Source: TObject);
begin
  if Source is TC00514058 then
    with TC00514058(Source) do begin
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20 := F20;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
      Self.F40 := [0, 1, 2];
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F4C := F4C;
      Self.F50 := F50;
      Self.F54 := F54;
      Self.FC := FC;
    end
  else if Source is TC00513ABC then
    with TC00513ABC(Source) do begin
      Self.F14 := F18;
      Self.F18 := F1C;
      Self.F1C := F20;
      Self.F20 := F24;
      Self.F24 := F28;
      Self.F28 := F2C;
      Self.F2C := F30;
      Self.F30 := F34;
      Self.F44 := F38;
      Self.F48 := F3C;
      Self.F54 := F40;
      Self.FC := F44;
    end
  else
    dep_00425698(Source);
end;
end.
