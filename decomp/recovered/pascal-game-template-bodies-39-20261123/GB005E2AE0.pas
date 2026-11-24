unit GB005E2AE0;
interface
type TD005E0A48 = class(TObject) constructor dep_005E0A48(P0: Integer; P1: Byte); end; TD005E0A48C = class of TD005E0A48;
type
TV005E2AE0 = class;
TW005E2AE0_1 = class;
TW005E2AE0_2 = class;
TW005E2AE0_3 = class;
TV005E2AE0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW005E2AE0_2;
  F34: TW005E2AE0_3;
  F38: TW005E2AE0_1;
  procedure sub_005E2AE0(A: Integer; B: Integer; S0: Byte);
end;
TW005E2AE0_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089DD90(P0: TObject);
  procedure dep_0089DE54(P0: Integer);
end;
TW005E2AE0_2 = class(TObject)
  procedure dep_008638E0(P0: Integer);
end;
TW005E2AE0_3 = class(TObject)

end;
var dep_005E059C: TD005E0A48C;
function dep_0089DFCC(P0: TObject): Integer;
implementation
constructor TD005E0A48.dep_005E0A48(P0: Integer; P1: Byte);
begin end;
procedure TW005E2AE0_1.dep_0089DD90(P0: TObject);
begin end;
procedure TW005E2AE0_1.dep_0089DE54(P0: Integer);
begin end;
procedure TW005E2AE0_2.dep_008638E0(P0: Integer);
begin end;
function dep_0089DFCC(P0: TObject): Integer;
begin Result := 0; end;
procedure TV005E2AE0.sub_005E2AE0(A: Integer; B: Integer; S0: Byte);
var L0: TW005E2AE0_3; L1: TW005E2AE0_1;
begin
  if A = 0 then Exit;
  if F34 <> nil then begin
F38.dep_0089DD90(F34);
end;
  if B <> 0 then begin
F34 := TW005E2AE0_3(dep_005E059C.dep_005E0A48(B, S0));
end else begin
F34 := nil;
end;
  F30.dep_008638E0(A);
  L0 := F34;
  if L0 <> nil then begin
L0.Destroy;
F34 := nil;
end;
  L1 := F38;
  if L1.FC <= 0 then Exit;
  F34 := TW005E2AE0_3(dep_0089DFCC(L1));
  F38.dep_0089DE54((F38.FC - 1));
end;
end.
