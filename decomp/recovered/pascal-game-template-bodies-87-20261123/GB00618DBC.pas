unit GB00618DBC;
//keep ["TC006121C4"]
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Boolean;
  F1D: Byte;
  procedure dep_00618C00;
  procedure dep_00618C1C(A: Integer);
  procedure dep_00618C34(A: Integer);
  procedure dep_004C43E0(Source: TObject);
  procedure sub_00618DBC(Source: TObject);
end;
TC006121C4 = class(TX)
end;
implementation
procedure TX.dep_00618C00; begin end;
procedure TX.dep_00618C1C(A: Integer); begin end;
procedure TX.dep_00618C34(A: Integer); begin end;
procedure TX.dep_004C43E0(Source: TObject); begin end;
procedure TX.sub_00618DBC(Source: TObject);
begin
  if Source is TC006121C4 then begin
    dep_00618C00;
    with TC006121C4(Source) do begin
      Self.F1C := F1C;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1D := F1D;
      if Self.F1C then Self.dep_00618C1C(FC) else Self.dep_00618C34(FC);
    end;
  end;
  dep_004C43E0(Source);
end;
end.
