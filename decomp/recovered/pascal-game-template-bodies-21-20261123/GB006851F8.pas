unit GB006851F8;
interface
type
TW006851F8_0 = class;
TV006851F8 = class;
TW006851F8_2 = class;
TW006851F8_3 = class;
TW006851F8_4 = class;
TW006851F8_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006851F8_2;
end;
TV006851F8 = class(TObject)
  function dep_00705944: TW006851F8_0;
  procedure sub_006851F8(A: Integer; B: Integer; S0: TW006851F8_4);
end;
TW006851F8_2 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW006851F8_3;
end;
TW006851F8_3 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Single;
  FBC: Single;
end;
TW006851F8_4 = class(TObject)

end;
procedure dep_0040FC6C(P0: TObject; P1: Single; P2: Single);
implementation
function TV006851F8.dep_00705944: TW006851F8_0;
begin Result := nil; end;
procedure dep_0040FC6C(P0: TObject; P1: Single; P2: Single);
begin end;
procedure TV006851F8.sub_006851F8(A: Integer; B: Integer; S0: TW006851F8_4);
var T2: TW006851F8_0; T1: TW006851F8_2; T0: TW006851F8_3;
begin
  T2 := dep_00705944;
  T1 := T2.F4C;
  T0 := T1.F6C;
  dep_0040FC6C(S0, T0.FBC, T0.FB8);
end;
end.
