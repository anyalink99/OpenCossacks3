unit GB004CC340;
interface
type
TW004CC340_0 = class;
TW004CC340_1 = class;
TV004CC340 = class;
TW004CC340_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TW004CC340_1 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
TV004CC340 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004CC340_1;
  procedure sub_004CC340(A: TW004CC340_0);
end;
implementation
procedure TW004CC340_1.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV004CC340.sub_004CC340(A: TW004CC340_0);
begin
  F44.dep_00890CA4(A.F1C, A.F20, A.F24);
end;
end.
