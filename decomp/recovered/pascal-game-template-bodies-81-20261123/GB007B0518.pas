unit GB007B0518;
interface
type
TS = class(TObject) public
  F4: TObject; F8, FC, F10, F14: Integer; F18: TObject; F1C: Integer; F20: Integer; F24: Integer; F28: Double; F30: Boolean;
  procedure dep_007B0508;
  procedure sub_007B0518(var DT: Double);
end;
function dep_007C0070(O: TObject): TObject;
function dep_00872DBC(O: TObject): Single;
function dep_004A69D8(X: Extended): Single;
implementation
procedure TS.dep_007B0508; begin end;
function dep_007C0070(O: TObject): TObject; begin Result := nil; end;
function dep_00872DBC(O: TObject): Single; begin Result := 0; end;
function dep_004A69D8(X: Extended): Single; begin Result := 0; end;
procedure TS.sub_007B0518(var DT: Double);
var V: Single;
begin
  if F30 and (dep_007C0070(F4) <> nil) and (F18 <> nil) then begin
    F28 := F28 + dep_00872DBC(dep_007C0070(F4)) * (DT * 1000) / F20;
    if F28 > 1 then begin
      V := dep_004A69D8(F28);
      dep_007B0508;
      F28 := V;
    end;
  end;
end;
end.
