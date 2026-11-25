unit GB006CED64;
//sym=TS.sub_006CED64
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TM = class(TObject)
  F4: TVec4;
  F14: TVec4;
  F24: TVec4;
  F34: TVec4;
  Pad0: array[0..$64-$44-1] of Byte;
  F64: TVec4;
end;
TS = class(TObject)
  function dep_006CD708: TM;
  function dep_006CD744: TM;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TM;
  procedure sub_006CED64(const Name: AnsiString; A, B, C, D: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single);
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function TS.dep_006CD708: TM; begin Result := nil; end;
function TS.dep_006CD744: TM; begin Result := nil; end;
function TS.dep_006D2B5C: Integer; begin Result := 0; end;
function TS.dep_006D2AF0(I: Integer): TM; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure dep_004A225C(var V: TVec4; A, B, C, D: Single); begin end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TS.sub_006CED64(const Name: AnsiString; A, B, C, D: Single);
var S1, S2: AnsiString; I: Integer; M: TM;
begin
  if dep_0040BE30(Name, 'CurrColor') and (dep_006CD708 <> nil) then
    dep_004A225C(dep_006CD708.F64, A, B, C, D)
  else if dep_0040BE30(Name, 'NextColor') and (dep_006CD744 <> nil) then
    dep_004A225C(dep_006CD744.F64, A, B, C, D)
  else
  begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then
    begin
      M := dep_006D2AF0(I);
      if M <> nil then
        if dep_0040BE30(S1, 'Ambient') then dep_004A225C(M.F4, A, B, C, D)
        else if dep_0040BE30(S1, 'Diffuse') then dep_004A225C(M.F14, A, B, C, D)
        else if dep_0040BE30(S1, 'Emission') then dep_004A225C(M.F24, A, B, C, D)
        else if dep_0040BE30(S1, 'Specular') then dep_004A225C(M.F34, A, B, C, D)
        else if dep_0040BE30(S1, 'Color') then dep_004A225C(M.F64, A, B, C, D);
    end;
  end;
end;
end.
