unit GB004C030C;
interface
type
TV004C030C = class;
TX = class(TObject)
  F4: TV004C030C;
  F8: Pointer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
end;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function dep_00424D50(I: Integer): TX;
  procedure dep_00424BA4(X: TX);
  procedure dep_00424EEC(V: TV004C030C);
end;
TQ = class(TObject)
  procedure dep_004C1E34(V: TV004C030C);
end;
TG = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV004C030C;
end;
TV004C030C = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TQ;
  Pad1: array[0..3] of Byte;
  F30: TL;
  Pad2: array[0..7] of Byte;
  F3C: TL;
  F40: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure dep_004C04C8;
  procedure dep_004C0464;
  function dep_004C0564: TV004C030C;
  procedure dep_004C0250;
  procedure dep_004C00E4(P: Integer);
  procedure sub_004C030C;
end;
var dep_008F4D28: Boolean;
threadvar TPad1, TPad2: Integer; CurTV: TV004C030C;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
function TL.dep_00424D50(I: Integer): TX; begin Result := nil; end;
procedure TL.dep_00424BA4(X: TX); begin end;
procedure TL.dep_00424EEC(V: TV004C030C); begin end;
procedure TQ.dep_004C1E34(V: TV004C030C); begin end;
procedure TV004C030C.V0; begin end;
procedure TV004C030C.V1; begin end;
procedure TV004C030C.V2; begin end;
procedure TV004C030C.V3; begin end;
procedure TV004C030C.V4; begin end;
procedure TV004C030C.V5; begin end;
procedure TV004C030C.V6; begin end;
procedure TV004C030C.dep_004C04C8; begin end;
procedure TV004C030C.dep_004C0464; begin end;
function TV004C030C.dep_004C0564: TV004C030C; begin Result := nil; end;
procedure TV004C030C.dep_004C0250; begin end;
procedure TV004C030C.dep_004C00E4(P: Integer); begin end;
procedure TV004C030C.sub_004C030C;
var Old, S: TV004C030C; I: Integer; X: TX;
begin
  if CurTV <> Self then begin
    Old := CurTV;
    if Old <> nil then Old.dep_004C04C8;
  end else
    Old := nil;
  dep_004C0464;
  try
    S := dep_004C0564;
    if S <> nil then begin
      for I := F30.F8 - 1 downto 0 do begin
        S.F30.dep_00424BA4(F30.dep_00424D50(I));
        F30.dep_00424D50(I).F4 := S;
      end;
    end else
      for I := F30.F8 - 1 downto 0 do begin
        X := F30.dep_00424D50(I);
        X.V2;
        X.F8 := nil;
        X.F4 := nil;
      end;
    F30.V2;
    F28.dep_004C1E34(Self);
    F3C.dep_00424EEC(Self);
    dep_004C0250;
    F3C.V2;
    dep_004C00E4(0);
    V6;
  finally
    if Old <> nil then Old.dep_004C0464;
  end;
  dep_008F4D28 := False;
  F40 := False;
end;
initialization
  TPad1 := 0;
  TPad2 := 0;
end.
