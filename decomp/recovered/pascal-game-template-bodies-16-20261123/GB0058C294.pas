unit GB0058C294;
interface
type
TV0058C294 = class;
TW0058C294_1 = class;
TW0058C294_2 = class;
TW0058C294_3 = class;
TV0058C294 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TW0058C294_2;
  F10: TW0058C294_3;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  procedure sub_0058C294(A: TW0058C294_1);
end;
TW0058C294_1 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
end;
TW0058C294_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0058C294_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
implementation
procedure TW0058C294_2.V0;
begin end;
procedure TW0058C294_2.V1;
begin end;
procedure TW0058C294_2.V2(P0: Integer);
begin end;
procedure TW0058C294_3.V0;
begin end;
procedure TW0058C294_3.V1;
begin end;
procedure TW0058C294_3.V2(P0: Integer);
begin end;
procedure TV0058C294.sub_0058C294(A: TW0058C294_1);
begin
  if Pointer(A) = nil then Exit;
  F1C := A.F1C;
  F20 := A.F20;
  F4 := A.F4;
  F8 := A.F8;
  FC.V2(A.FC);
  F10.V2(A.F10);
  F14 := A.F14;
  F18 := A.F18;
end;
end.
