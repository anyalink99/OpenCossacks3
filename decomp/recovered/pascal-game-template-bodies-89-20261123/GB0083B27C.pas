unit GB0083B27C;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P: TV); virtual;
end;
T20 = class(TObject)
  procedure dep_0084A05C(P: T20);
end;
TX = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Boolean;
  FA, FB: Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  F1D, F1E, F1F: Byte;
  F20: T20;
  F24, F25, F26, F27, F28, F29, F2A, F2B: Byte;
  F2C: TV;
  F30: Byte;
  F31, F32, F33: Byte;
  F34: TV;
  function sub_0083B27C(Src: TObject): Boolean;
end;
var dep_00837198: TClass;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2(P: TV); begin end;
procedure T20.dep_0084A05C(P: T20); begin end;
function TX.sub_0083B27C(Src: TObject): Boolean;
begin
  if not F9 and (Src <> Self) and (Src is dep_00837198) then
  begin
    with TX(Src) do
    begin
      Self.FC := FC;
      Self.F10 := F10;
      Self.F14 := F14;
      Self.F18 := F18;
      Self.F1C := F1C;
      Self.F20.dep_0084A05C(F20);
      Self.F24 := F24;
      Self.F25 := F25;
      Self.F26 := F26;
      Self.F27 := F27;
      Self.F28 := F28;
      Self.F29 := F29;
      Self.F2A := F2A;
      Self.F2B := F2B;
      Self.F2C.V2(F2C);
      Self.F30 := F30;
      Self.F34.V2(F34);
    end;
    Result := True;
  end
  else
    Result := False;
end;
end.
