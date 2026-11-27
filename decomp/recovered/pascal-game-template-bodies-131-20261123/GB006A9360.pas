unit GB006A9360;
interface
type
TVec3 = record X, Y, Z: Single; end;
TE = class(TObject)
  Pad: array[4..$13] of Byte;
  F14, F18, F1C, F20: Single;
  Pad24: array[$24..$5F] of Byte;
  F60: string;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00768D30(I: Integer): TE;
end;
TH = class(TObject)
  Pad: array[4..$33] of Byte;
  F34: TL;
end;
TG = class(TObject)
  function dep_00705DE0: TH;
end;
procedure Outer(R1, R2, R3: Integer; const S: string);
function dep_00705944: TG;
function dep_0040BE30(const A, B: string): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_005103E0(const A, B: TVec3): Single;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00768D30(I: Integer): TE; begin Result := nil; end;
function TG.dep_00705DE0: TH; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
procedure Outer(R1, R2, R3: Integer; const S: string);
  function sub_006A9360(V: TVec3): TE;
  var I: Integer;
  begin
    for I := 0 to dep_00705944.dep_00705DE0.F34.dep_00425DDC - 1 do begin
      Result := dep_00705944.dep_00705DE0.F34.dep_00768D30(I);
      if dep_0040BE30(Result.F60, S) then begin
        if dep_005103E0(V, dep_004A2144(Result.F14, 0, Result.F18)) < 10 then Exit;
        if dep_005103E0(V, dep_004A2144(Result.F14, 0, Result.F20)) < 10 then Exit;
        if dep_005103E0(V, dep_004A2144(Result.F1C, 0, Result.F18)) < 10 then Exit;
        if dep_005103E0(V, dep_004A2144(Result.F1C, 0, Result.F20)) < 10 then Exit;
      end;
    end;
    Result := nil;
  end;
var V: TVec3;
begin
  sub_006A9360(V);
end;
end.
