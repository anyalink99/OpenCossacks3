unit GB004AAB98;
interface
type
TW004AAB98_0 = class;
TV004AAB98 = class;
TW004AAB98_2 = class;
TW004AAB98_0 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW004AAB98_2;
end;
TV004AAB98 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..23] of Byte;
  F24: Integer;
  procedure dep_004A94CC(P0: TObject);
  procedure dep_004A96C4;
  procedure sub_004AAB98(A: TW004AAB98_0);
end;
TW004AAB98_2 = class(TObject)
  procedure dep_00403104(P0: Integer; P1: Integer);
end;
TC004A90B4 = class(TW004AAB98_0) end;
implementation
procedure TV004AAB98.dep_004A94CC(P0: TObject);
begin end;
procedure TV004AAB98.dep_004A96C4;
begin end;
procedure TW004AAB98_2.dep_00403104(P0: Integer; P1: Integer);
begin end;
procedure TV004AAB98.sub_004AAB98(A: TW004AAB98_0);
begin
  if A <> nil then begin
dep_004A94CC(A);
if not (A is TC004A90B4) then Exit;
A.F24.dep_00403104(F24, (F8 shl 2));
Exit;
end;
  dep_004A96C4;
end;
end.
