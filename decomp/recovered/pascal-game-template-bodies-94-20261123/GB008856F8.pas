unit GB008856F8;
interface
type
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer; F3C: Integer; F40: Integer; F44: Integer;
  F48: Integer; F4C: Integer; F50: Integer; F54: Integer; F58: Integer; F5C: Integer;
  Pad1: array[0..$68-$60-1] of Byte;
  F68: Integer; F6C: Integer; F70: Integer; F74: Integer;
  F78: Boolean; F79: Boolean; F7A: Boolean; F7B: Boolean;
  F7C: Integer;
  F80: AnsiString;
  procedure dep_0088582C(V: Integer);
  procedure dep_00885838(V: Integer);
  procedure dep_00885844(V: Integer);
  procedure dep_008858C0(V: Integer);
  procedure dep_00885888(V: Integer);
  procedure dep_008858A4(V: Integer);
  procedure dep_0088550C(V: Integer);
  procedure Assign(Source: TObject);
end;
TXC = class of TX;
var dep_00884D4C: TXC;
implementation
procedure TX.dep_0088582C(V: Integer); begin end;
procedure TX.dep_00885838(V: Integer); begin end;
procedure TX.dep_00885844(V: Integer); begin end;
procedure TX.dep_008858C0(V: Integer); begin end;
procedure TX.dep_00885888(V: Integer); begin end;
procedure TX.dep_008858A4(V: Integer); begin end;
procedure TX.dep_0088550C(V: Integer); begin end;
procedure TX.Assign(Source: TObject);
begin
  if Source is dep_00884D4C then
    with TX(Source) do begin
      Self.dep_0088582C(F38);
      Self.dep_00885838(F3C);
      Self.dep_00885844(F40);
      Self.dep_008858C0(F44);
      Self.F4C := F4C;
      Self.dep_00885888(F68);
      Self.dep_008858A4(F6C);
      Self.F50 := F50;
      Self.F54 := F54;
      Self.F58 := F58;
      Self.F48 := F48;
      Self.F70 := F70;
      Self.F74 := F74;
      Self.F78 := F78;
      Self.F79 := F79;
      Self.F5C := F5C;
      Self.F7A := F7A;
      Self.F7B := F7B;
      Self.dep_0088550C(F7C);
      Self.F80 := F80;
    end;
end;
end.
