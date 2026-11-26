unit GB00685428;
interface
type
TB = class(TObject)
  procedure dep_00895878;
end;
TH = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(B: TB); virtual;
end;
T24 = class(TH)
  Pad0: array[0..$1C-4-1] of Byte;
  F1C: Integer;
end;
T6C = class(TObject)
  Pad0: array[0..$24-4-1] of Byte;
  F24: T24;
  function dep_005BAAB0(A: Integer): TH;
end;
T4C = class(TObject)
  Pad0: array[0..$6C-4-1] of Byte;
  F6C: T6C;
end;
TG = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
  function dep_0070643C(B: TObject): TObject;
end;
function dep_00705944: TG;
function sub_00685428(A: Integer; B: TObject): Boolean; stdcall;
implementation
procedure TB.dep_00895878; begin end;
procedure TH.V0; begin end;
procedure TH.V1; begin end;
procedure TH.V2; begin end;
procedure TH.V3; begin end;
procedure TH.V4(B: TB); begin end;
function T6C.dep_005BAAB0(A: Integer): TH; begin Result := nil; end;
function TG.dep_0070643C(B: TObject): TObject; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00685428(A: Integer; B: TObject): Boolean; stdcall;
begin
  Result := False;
  if dep_00705944.dep_0070643C(B) <> nil then
  begin
    TB(B).dep_00895878;
    if dep_00705944.F4C.F6C.F24.F1C = A then
    begin
      dep_00705944.F4C.F6C.F24.V4(TB(B));
      Result := True;
    end
    else if dep_00705944.F4C.F6C.dep_005BAAB0(A) <> nil then
    begin
      dep_00705944.F4C.F6C.dep_005BAAB0(A).V4(TB(B));
      Result := True;
    end;
  end;
end;
end.
