unit GB00653D18;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQ = class(TObject)
  function dep_00890D28: TVec3;
end;
TU = class(TObject)
  Pad: array[0..$43-4] of Byte;
  F44: TQ;
  Pad2: array[0..$CF-$48] of Byte;
  FD0: Integer;
  Pad3: array[0..$1A3-$D4] of Byte;
  F1A4: Integer;
  function dep_007CFAFC(const V, W: TVec3; B: Byte; I1, I2, I3: Integer): Integer;
end;
TK = class(TObject)
  procedure dep_007D7524(D: Integer; const V: TVec3; const W: TVec3; B: Byte; I1, I2, I3, I4: Integer; B2: Byte);
end;
TK2 = class(TObject)
  F4: TK;
end;
TK1 = class(TObject)
  Pad: array[0..$5B-4] of Byte;
  F5C: TK2;
end;
TG = class(TObject)
  Pad: array[0..$4B-4] of Byte;
  F4C: TK1;
  function dep_00706090(N: Integer): TU;
end;
function dep_00705944: TG;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
function sub_00653D18(N: Integer; S0C, S10: Single; B14: Boolean; B18: Byte; I1C, I20, I24, I28: Integer; B2C: Byte): Integer; stdcall;
implementation
function TQ.dep_00890D28: TVec3; begin end;
function TU.dep_007CFAFC(const V, W: TVec3; B: Byte; I1, I2, I3: Integer): Integer; begin Result := 0; end;
procedure TK.dep_007D7524(D: Integer; const V: TVec3; const W: TVec3; B: Byte; I1, I2, I3, I4: Integer; B2: Byte); begin end;
function TG.dep_00706090(N: Integer): TU; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
function sub_00653D18(N: Integer; S0C, S10: Single; B14: Boolean; B18: Byte; I1C, I20, I24, I28: Integer; B2C: Byte): Integer; stdcall;
var V, W: TVec3; O: TU;
begin
  O := dep_00705944.dep_00706090(N);
  if O <> nil then
  begin
    dep_004A21B4(V, O.F44.dep_00890D28);
    dep_004A2188(W, S0C, 0, S10);
    if B14 then
    begin
      dep_00705944.F4C.F5C.F4.dep_007D7524(O.FD0, V, W, B18, I1C, I20, I24, I28, B2C);
      Result := O.F1A4;
    end
    else
      Result := O.dep_007CFAFC(V, W, B18, I1C, I20, I24);
  end
  else
    Result := 0;
end;
end.
