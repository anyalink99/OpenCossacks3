unit GB00777EFC;
interface
type
TV00777EFC = class;
TW00777EFC_1 = class;
TW00777EFC_2 = class;
TW00777EFC_3 = class;
TW00777EFC_4 = class;
TW00777EFC_5 = class;
TV00777EFC = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
  function dep_00777A30: TW00777EFC_3;
  function dep_00777A20: Integer;
  procedure sub_00777EFC(A: Integer; B: TW00777EFC_4);
end;
TW00777EFC_1 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Boolean;
  function dep_0085AAE4: Boolean;
  procedure dep_0085AB7C(P0: Byte);
end;
TW00777EFC_2 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: TW00777EFC_1;
end;
TW00777EFC_3 = class(TObject)
  Pad0: array[0..371] of Byte;
  F178: TW00777EFC_2;
end;
TW00777EFC_4 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW00777EFC_5;
end;
TW00777EFC_5 = class(TObject)
  procedure dep_0088F1B8(P0: TObject; P1: TObject; P2: TObject);
  procedure dep_0088F244(P0: TObject; P1: TObject);
end;
procedure dep_00825714(P0: Integer; P1: TObject);
implementation
function TV00777EFC.dep_00777A30: TW00777EFC_3;
begin Result := nil; end;
function TV00777EFC.dep_00777A20: Integer;
begin Result := 0; end;
function TW00777EFC_1.dep_0085AAE4: Boolean;
begin Result := False; end;
procedure TW00777EFC_1.dep_0085AB7C(P0: Byte);
begin end;
procedure TW00777EFC_5.dep_0088F1B8(P0: TObject; P1: TObject; P2: TObject);
begin end;
procedure TW00777EFC_5.dep_0088F244(P0: TObject; P1: TObject);
begin end;
procedure dep_00825714(P0: Integer; P1: TObject);
begin end;
procedure TV00777EFC.sub_00777EFC(A: Integer; B: TW00777EFC_4);
begin
  if F100 = 0 then Exit;
  if (dep_00777A30.F178.F190.F30) and (dep_00777A30.F178.F190.dep_0085AAE4) then begin
dep_00777A30.F178.F190.dep_0085AB7C(2);
B.F64.dep_0088F1B8(dep_00777A30.F178.F190, B, Self);
end;
  dep_00825714(dep_00777A20, B);
  if not dep_00777A30.F178.F190.F30 then Exit;
  if not dep_00777A30.F178.F190.dep_0085AAE4 then Exit;
  B.F64.dep_0088F244(dep_00777A30.F178.F190, B);
end;
end.
