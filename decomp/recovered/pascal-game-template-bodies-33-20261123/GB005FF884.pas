unit GB005FF884;
interface
type
TW005FF884_0 = class;
TW005FF884_1 = class;
TW005FF884_2 = class;
TW005FF884_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005FF884_2;
  F14: TW005FF884_1;
end;
TW005FF884_1 = class(TObject)
  procedure dep_00890D34(P0: Integer; P1: Single);
end;
TW005FF884_2 = class(TObject)
  procedure dep_00890D34(P0: Integer; P1: Single);
end;
TV005FF884 = class(TObject) procedure sub_005FF884(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Single; S5: Single; S6: Integer); end;
function dep_00705944: Integer;
function dep_00705DF4(P0: Integer): Integer;
function dep_005999B0(P0: Integer; P1: Integer): Integer;
function dep_00599494(P0: Integer): TW005FF884_0;
implementation
procedure TW005FF884_1.dep_00890D34(P0: Integer; P1: Single);
begin end;
procedure TW005FF884_2.dep_00890D34(P0: Integer; P1: Single);
begin end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_00705DF4(P0: Integer): Integer;
begin Result := 0; end;
function dep_005999B0(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function dep_00599494(P0: Integer): TW005FF884_0;
begin Result := nil; end;
procedure TV005FF884.sub_005FF884(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single; S4: Single; S5: Single; S6: Integer);
var L0: TW005FF884_0;
begin
  if dep_00705DF4(dep_00705944) = 0 then Exit;
  L0 := dep_00599494(dep_005999B0(dep_00705DF4(dep_00705944), S6));
  L0.F14.dep_00890D34(0, S2);
  L0.F14.dep_00890D34(1, S1);
  L0.F14.dep_00890D34(2, S0);
  L0.F10.dep_00890D34(0, S5);
  L0.F10.dep_00890D34(1, S4);
  L0.F10.dep_00890D34(2, S3);
end;
end.
