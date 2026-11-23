unit GB006BBEB4;
interface
type
TW006BBEB4_0 = class;
TW006BBEB4_1 = class;
TW006BBEB4_2 = class;
TW006BBEB4_3 = class;
TW006BBEB4_4 = class;
TW006BBEB4_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW006BBEB4_1;
end;
TW006BBEB4_1 = class(TObject)
  procedure dep_00890CA4;
end;
TW006BBEB4_2 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW006BBEB4_0;
end;
TW006BBEB4_3 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBEB4_4;
end;
TW006BBEB4_4 = class(TObject)
  function dep_007101F0(P0: Single; P1: Single; P2: Single): TW006BBEB4_2;
end;
TV006BBEB4 = class(TObject) procedure sub_006BBEB4(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single); end;
function dep_00705944: TW006BBEB4_3;
implementation
procedure TW006BBEB4_1.dep_00890CA4;
begin end;
function TW006BBEB4_4.dep_007101F0(P0: Single; P1: Single; P2: Single): TW006BBEB4_2;
begin Result := nil; end;
function dep_00705944: TW006BBEB4_3;
begin Result := nil; end;
procedure TV006BBEB4.sub_006BBEB4(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  dep_00705944.F4C.dep_007101F0(S2, S1, S0).FC0.F44.dep_00890CA4;
end;
end.
