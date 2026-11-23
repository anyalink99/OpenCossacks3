unit GB004CC768;
interface
type
TW004CC768_0 = ^TW004CC768_0R;
TW004CC768_1 = ^TW004CC768_1R;
TW004CC768_2 = ^TW004CC768_2R;
TW004CC768_0R = record
  F0: Integer;
end;
TW004CC768_1R = record
  F0: Integer;
end;
TW004CC768_2R = record
  F0: Integer;
end;
TV004CC768 = class(TObject) procedure sub_004CC768(A: Integer; B: TW004CC768_0; S0: TW004CC768_1; S1: TW004CC768_2); end;
implementation
procedure TV004CC768.sub_004CC768(A: Integer; B: TW004CC768_0; S0: TW004CC768_1; S1: TW004CC768_2);
begin
  B.F0 := 0;
  S0.F0 := 0;
  S1.F0 := 0;
end;
end.
