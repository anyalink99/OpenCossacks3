unit GB006C31E4;
interface
type
TW006C31E4_0 = class;
TW006C31E4_1 = class;
TW006C31E4_0 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW006C31E4_1;
end;
TW006C31E4_1 = class(TObject)
  procedure dep_00864040(P0: Integer; P1: Single);
end;
TV006C31E4 = class(TObject) procedure sub_006C31E4(A: Integer; B: Integer; S0: Single; S1: Integer); end;
function dep_00705944: TW006C31E4_0;
implementation
procedure TW006C31E4_1.dep_00864040(P0: Integer; P1: Single);
begin end;
function dep_00705944: TW006C31E4_0;
begin Result := nil; end;
procedure TV006C31E4.sub_006C31E4(A: Integer; B: Integer; S0: Single; S1: Integer);
begin
  dep_00705944.F50.dep_00864040(S1, S0);
end;
end.
