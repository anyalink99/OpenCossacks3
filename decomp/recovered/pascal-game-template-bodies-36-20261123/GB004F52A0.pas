unit GB004F52A0;
interface
type
TV004F52A0 = class;
TW004F52A0_1 = class;
TW004F52A0_2 = class;
TV004F52A0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW004F52A0_1;
  F24: TW004F52A0_2;
  F28: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure dep_004F5354;
  procedure sub_004F52A0(A: Integer);
end;
TW004F52A0_1 = class(TObject)

end;
TW004F52A0_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
procedure TV004F52A0.V0;
begin end;
procedure TV004F52A0.V1;
begin end;
procedure TV004F52A0.V2;
begin end;
procedure TV004F52A0.V3;
begin end;
procedure TV004F52A0.V4;
begin end;
procedure TV004F52A0.dep_004F5354;
begin end;
procedure TV004F52A0.sub_004F52A0(A: Integer);
begin
  V4;
  F24 := TW004F52A0_2(A);
  if F28 then begin
F20.Free;
end;
  F20 := TW004F52A0_1(F24.FC);
  F28 := False;
  dep_004F5354;
end;
end.
