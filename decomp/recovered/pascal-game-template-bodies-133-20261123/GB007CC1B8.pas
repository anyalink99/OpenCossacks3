unit GB007CC1B8;
interface
type
TQ3 = array[0..2] of Single;
TWE = class(TObject)
  F4: TQ3;
end;
TWC = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: Integer;
  Pad1: array[0..$9F] of Byte;
  FE8: Integer;
  function dep_007D1E20: Integer;
  function dep_007D1824: Boolean;
  function dep_007D5A2C(I: Integer): TWE;
end;
TW44 = class(TObject)
  function dep_00890C98: TQ3;
end;
TV007CC1B8 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TW44;
  Pad1: array[0..$83] of Byte;
  FCC: TWC;
  function dep_007CC45C: TQ3;
  function sub_007CC1B8: TQ3;
end;
function dep_004A2504(const A, B: TQ3): TQ3;
function dep_004A31FC(const V: TQ3): Single;
procedure dep_004A328C(var V: TQ3);
implementation
function TWC.dep_007D1E20: Integer; begin Result := 0; end;
function TWC.dep_007D1824: Boolean; begin Result := False; end;
function TWC.dep_007D5A2C(I: Integer): TWE; begin Result := nil; end;
function TW44.dep_00890C98: TQ3; begin end;
function TV007CC1B8.dep_007CC45C: TQ3; begin end;
function dep_004A2504(const A, B: TQ3): TQ3; begin end;
function dep_004A31FC(const V: TQ3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TQ3); begin end;
function TV007CC1B8.sub_007CC1B8: TQ3;
var C, X: TWC; K: Integer;
begin
  if FCC.dep_007D1E20 > 1 then
  begin
    if FCC.dep_007D1824 then Result := dep_007CC45C
    else
    begin
      C := FCC;
      K := C.FE8;
      if K >= C.F44 then
      begin
        Result := dep_004A2504(C.dep_007D5A2C(K).F4, FCC.dep_007D5A2C(FCC.FE8 - 1).F4);
        Result[1] := 0;
        if 0.1 > dep_004A31FC(Result) then Result := dep_007CC45C else dep_004A328C(Result);
        Exit;
      end;
      if K < FCC.F44 then
      begin
        K := Integer(FCC);
        Result := dep_004A2504(C.dep_007D5A2C(FCC.F44).F4, TWC(K).dep_007D5A2C(TWC(K).F44 - 1).F4);
        Result[1] := 0;
        if 0.1 > dep_004A31FC(Result) then Result := dep_007CC45C else dep_004A328C(Result);
        Exit;
      end;
      begin
        Result := dep_004A2504(C.dep_007D5A2C(C.dep_007D1E20 - 1).F4, F44.dep_00890C98);
        Result[1] := 0;
        if 0.1 > dep_004A31FC(Result) then Result := dep_007CC45C else dep_004A328C(Result);
      end;
    end;
  end
  else Result := dep_007CC45C;
end;
end.
