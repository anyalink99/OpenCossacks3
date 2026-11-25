unit GB0086B70C;
interface
type
TQ = array[0..3] of Single;
TW1 = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  function V3(var Buffer; Count: Integer): Integer; virtual;
end;
TV0086B70C = class(TObject)
  Pad0: array[0..$183] of Byte;
  F188: Byte;
  F189: Byte;
  F18C: Integer;
  F190: Integer;
  Pad1: array[0..7] of Byte;
  F19C: TQ;
  F1AC: TQ;
  Pad2: array[0..3] of Byte;
  F1C0: AnsiString;
  Pad3: array[0..4] of Byte;
  F1C9: Byte;
  F1CC: TQ;
  F1DC: TQ;
  F1EC: TQ;
  F1FC: TQ;
  procedure dep_0086A28C(S: TW1);
  procedure sub_0086B70C(S: TW1);
end;
implementation
procedure TW1.V0; begin end; procedure TW1.V1; begin end; procedure TW1.V2; begin end;
function TW1.V3(var Buffer; Count: Integer): Integer; begin Result := 0; end;
procedure TV0086B70C.dep_0086A28C(S: TW1); begin end;
procedure TV0086B70C.sub_0086B70C(S: TW1);
var L: Integer;
begin
  if S <> nil then begin
    dep_0086A28C(S);
    S.V3(L, 4);
    SetLength(F1C0, L);
    S.V3(F1C0[1], L);
    S.V3(F188, 1);
    S.V3(F189, 1);
    S.V3(F18C, 4);
    S.V3(F190, 4);
    S.V3(F19C, 16);
    S.V3(F1AC, 16);
    S.V3(F1C9, 1);
    S.V3(F1CC, 16);
    S.V3(F1DC, 16);
    S.V3(F1EC, 16);
    S.V3(F1FC, 16);
  end;
end;
end.
