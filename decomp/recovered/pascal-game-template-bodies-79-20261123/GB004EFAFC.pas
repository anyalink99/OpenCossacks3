unit GB004EFAFC;
interface
type
TS8 = set of 0..7;
TG = record A, B: Integer; end;
PG = ^TG;
{$A1}
TP = record
  Pad0: array[0..$54-1] of Byte;
  F54: Integer;
  F58: Integer;
  Pad1: array[0..$64-$5C-1] of Byte;
  F64: PG;
end;
T30 = class(TObject)
  Pad0: array[0..$23-$4-1] of Byte;
  F23: Boolean;
end;
T2C = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: T30;
end;
T34 = class(TObject)
  function dep_004EE81C(B: Byte): Boolean;
  procedure dep_004EE790(var P: TP);
end;
T44 = class(TObject)
  function dep_004F025C(var P: TP): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Byte;
  Pad1: array[0..$2C-$21-1] of Byte;
  F2C: T2C;
  F30: T30;
  F34: T34;
  Pad2: array[0..$40-$38-1] of Byte;
  F40: TS8;
  Pad3: array[0..$44-$41-1] of Byte;
  F44: T44;
  function sub_004EFAFC(var P: TP): Boolean;
end;
{$A8}
procedure dep_004ECB24(O: T30; var P: TP);
procedure dep_0088FB34(const G: TG; B: Byte; S: Single);
procedure dep_0088F0F0(const G: TG; B: Byte);
implementation
procedure dep_0088FB34(const G: TG; B: Byte; S: Single); begin end;
procedure dep_0088F0F0(const G: TG; B: Byte); begin end;
procedure dep_004ECB24(O: T30; var P: TP); begin end;
function T34.dep_004EE81C(B: Byte): Boolean; begin end;
procedure T34.dep_004EE790(var P: TP); begin end;
function T44.dep_004F025C(var P: TP): Boolean; begin end;
function TX.sub_004EFAFC(var P: TP): Boolean;
var L: T2C;
begin
  if F44 <> nil then
    Result := F44.dep_004F025C(P)
  else
  begin
    if F20 in [3, 4] then dep_0088FB34(P.F64^, 5, 0);
    if (1 in F40) and (P.F58 > 0) then
    begin
      Dec(P.F58);
      if P.F58 = 0 then dep_0088F0F0(P.F64^, 8);
    end;
    if (0 in F40) and (P.F54 > 0) then
    begin
      Dec(P.F54);
      if P.F54 = 0 then dep_0088F0F0(P.F64^, 7);
    end;
    if (F30 <> nil) and not F30.F23 and not F34.dep_004EE81C(0) then
      dep_004ECB24(F30, P)
    else if F34 <> nil then
      F34.dep_004EE790(P)
    else
    begin
      L := F2C;
      if L <> nil then dep_004ECB24(L.FC, P);
    end;
    Result := False;
  end;
end;
end.
