unit GB00514B4C;
//keep ["TC00513ABC"]
interface
type
TR14 = record A: Integer; end;
TC00513ABC = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: TR14;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Byte;
  F45: Byte;
  F46: Byte;
  procedure dep_00425A28(A: Integer);
  procedure Assign(Source: TObject);
end;
procedure dep_0089151C(var R: TR14);
implementation
procedure TC00513ABC.dep_00425A28(A: Integer); begin end;
procedure dep_0089151C(var R: TR14); begin end;
procedure TC00513ABC.Assign(Source: TObject);
begin
  if Source is TC00513ABC then begin
    with TC00513ABC(Source) do begin
      Self.FC := FC;
      Self.F10 := F10;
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
      Self.F44 := F44;
      Self.F40 := F40;
      Self.F46 := F46;
    end;
    dep_0089151C(F14);
  end;
  dep_00425A28(-1);
end;
end.
