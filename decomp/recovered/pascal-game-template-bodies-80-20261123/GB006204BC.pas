unit GB006204BC;
interface
type
TP = class(TObject)
  procedure Assign(S: TObject); virtual;
end;
TC00612874 = class(TP)
  Pad0: array[0..$C-4-1] of Byte;
  FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C, F40, F44: Integer;
  F48, F49, F4A: Byte;
  Pad1: Byte;
  F4C: Integer;
  procedure Assign(S: TObject); override;
end;
implementation
procedure TP.Assign(S: TObject); begin end;
procedure TC00612874.Assign(S: TObject);
begin
  if S is TC00612874 then
    with TC00612874(S) do
    begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F20 := F20;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F24 := F24;
      Self.F28 := F28;
      Self.F2C := F2C;
      Self.F30 := F30;
      Self.F34 := F34;
      Self.F38 := F38;
      Self.F3C := F3C;
      Self.F40 := F40;
      Self.F44 := F44;
      Self.F48 := F48;
      Self.F49 := F49;
      Self.F4A := F4A;
      Self.F4C := F4C;
    end;
  inherited Assign(S);
end;
end.
