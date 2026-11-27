unit GB0067C894;
interface
type
TQ = class(TObject)
  Pad0: array[0..$5B] of Byte;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
end;
TQ1 = class(TQ)
  F60: Integer;
  function dep_004ED140: Boolean;
end;
TA = class(TObject)
  function dep_004EF158: TQ1;
end;
TF = class(TObject)
  Pad0: array[0..$1B] of Byte;
  F20: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$13] of Byte;
  F18: TA;
  Pad1: array[0..$3] of Byte;
  F20: TF;
end;
TC6 = class(TObject)
  function dep_004F0D48(P: Integer): TOb;
end;
TC5 = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: TC6;
end;
TC4 = class(TObject)
  Pad0: array[0..$33] of Byte;
  F38: TC5;
end;
TC3 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: TC4;
end;
TC2 = class(TObject)
  Pad0: array[0..$63] of Byte;
  F68: TC3;
end;
TC1 = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: TC2;
end;
TT = class(TObject)
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TY = class(TObject)
  Pad0: array[0..$1B] of Byte;
  F20: TT;
end;
TX = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: TY;
end;
TG4C = class(TObject)
  Pad0: array[0..$4B] of Byte;
  F50: TC2;
  function dep_00710070: TX;
end;
TG = class(TObject)
  Pad0: array[0..$47] of Byte;
  F4C: TG4C;
end;
function sub_0067C894(A, B, C: Integer; P: Integer): Integer;
implementation
procedure TQ.V0; begin end; procedure TQ.V1; begin end; procedure TQ.V2; begin end; procedure TQ.V3; begin end;
procedure TQ.V4; begin end; procedure TQ.V5; begin end;
function TQ1.dep_004ED140: Boolean; begin Result := False; end;
function TA.dep_004EF158: TQ1; begin Result := nil; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
function TC6.dep_004F0D48(P: Integer): TOb; begin Result := nil; end;
procedure TT.dep_004C0464; begin end;
procedure TT.dep_004C04C8; begin end;
function TG4C.dep_00710070: TX; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004BFA1C: Pointer; begin Result := nil; end;
function sub_0067C894(A, B, C: Integer; P: Integer): Integer;
var O: TOb; T: TT;
begin
  O := dep_00705944.F4C.F50.F68.F1C.F38.F34.dep_004F0D48(P);
  if O <> nil then
  begin
    if not O.F18.dep_004EF158.dep_004ED140 then
    begin
      if (dep_004BFA1C = nil) and (dep_00705944.F4C.dep_00710070.F50 <> nil) then
        T := dep_00705944.F4C.dep_00710070.F50.F20
      else
        T := nil;
      if T <> nil then T.dep_004C0464;
      O.F18.dep_004EF158.V5;
      if T <> nil then T.dep_004C04C8;
    end;
    Result := dep_004A6A5C(O.F18.dep_004EF158.F60 * O.F20.F20);
  end
  else
    Result := 0;
end;
end.
