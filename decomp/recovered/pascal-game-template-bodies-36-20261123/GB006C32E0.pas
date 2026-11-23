unit GB006C32E0;
interface
type
TW006C32E0_0 = class;
TW006C32E0_1 = class;
TW006C32E0_0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006C32E0_1;
end;
TW006C32E0_1 = class(TObject)
  procedure dep_0086429C(P0: Integer; P1: Single);
end;
TV006C32E0 = class(TObject) procedure sub_006C32E0(A: Integer; B: Integer; S0: Single; S1: Integer); end;
function dep_00705944: TW006C32E0_0;
implementation
procedure TW006C32E0_1.dep_0086429C(P0: Integer; P1: Single);
begin end;
function dep_00705944: TW006C32E0_0;
begin Result := nil; end;
procedure TV006C32E0.sub_006C32E0(A: Integer; B: Integer; S0: Single; S1: Integer);
begin
  dep_00705944.F50.dep_0086429C(S1, S0);
end;
end.
