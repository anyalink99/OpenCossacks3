unit GB00565CC0;
interface
type
TW00565CC0_0 = class;
TV00565CC0 = class;
TW00565CC0_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TV00565CC0 = class(TObject)
  function dep_005658F4(P0: Integer): TW00565CC0_0;
  procedure sub_00565CC0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
end;
procedure dep_00562570(P0: TObject; P1: Integer);
procedure dep_0056262C(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
implementation
function TV00565CC0.dep_005658F4(P0: Integer): TW00565CC0_0;
begin Result := nil; end;
procedure dep_00562570(P0: TObject; P1: Integer);
begin end;
procedure dep_0056262C(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer);
begin end;
procedure TV00565CC0.sub_00565CC0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
begin
  if dep_005658F4(A).F14 = 0 then begin
dep_00562570(dep_005658F4(A), 3);
end;
  dep_0056262C(dep_005658F4(A), B, S0, S1, S2, S3);
end;
end.
