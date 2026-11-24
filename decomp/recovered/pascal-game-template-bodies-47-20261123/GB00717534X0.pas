unit GB00717534X0;
interface
type
TW00717534_0 = class;
TW00717534_1 = class;
TW00717534_2 = class;
TV00717534 = class;
TW00717534_4 = class;
TW00717534_5 = class;
TW00717534_0 = class(TObject)
  Pad0: array[0..639] of Byte;
  F284: Integer;
  function dep_00769D0C(P0: Integer; P1: Integer): Boolean;
end;
TW00717534_1 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
end;
TW00717534_2 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW00717534_4;
  Pad1: array[0..219] of Byte;
  F13C: TW00717534_0;
end;
TV00717534 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW00717534_5;
  function dep_007101F0: TW00717534_2;
  procedure dep_00718044;
  procedure sub_00717534(A: TW00717534_1);
end;
TW00717534_4 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
end;
TW00717534_5 = class(TObject)
  procedure dep_0057D060;
end;
implementation
function TW00717534_0.dep_00769D0C(P0: Integer; P1: Integer): Boolean;
begin Result := False; end;
function TV00717534.dep_007101F0: TW00717534_2;
begin Result := nil; end;
procedure TV00717534.dep_00718044;
begin end;
procedure TW00717534_5.dep_0057D060;
begin end;
procedure TV00717534.sub_00717534(A: TW00717534_1);
begin
with TW00717534_1(A) do begin
  if dep_007101F0.F13C.F284 >= F60 then Exit;
  if not dep_007101F0.F13C.dep_00769D0C(0, F60) then Exit;
end;
  if dep_007101F0.F5C.F50 = 0 then Exit;
  F54.dep_0057D060;
  dep_00718044;
end;
end.
