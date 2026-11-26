unit GB00655930;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TQ = class(TObject)
  function dep_004CA428: TV4;
end;
TQ2 = class(TObject)
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TQ;
end;
TR = class(TObject)
  function dep_00706090(D: Integer): TQ;
  function dep_00706180(D: Integer): TQ2;
end;
function dep_00705944: TR;
function dep_004A396C(const A, B: TV4): Extended;
function sub_00655930(Id1, Id2: Integer; R: Single): Boolean; stdcall;
implementation
function TQ.dep_004CA428: TV4; begin end;
function TQ2.dep_0078EDEC: Integer; begin Result := 0; end;
function TQ2.dep_0078E3E8(I: Integer): TQ; begin Result := nil; end;
function TR.dep_00706090(D: Integer): TQ; begin Result := nil; end;
function TR.dep_00706180(D: Integer): TQ2; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_004A396C(const A, B: TV4): Extended; begin Result := 0; end;
function sub_00655930(Id1, Id2: Integer; R: Single): Boolean; stdcall;
var RA: Boolean absolute Result; O1: TQ; R2, D: Single; O2: TQ2; It: TQ; I: Integer;
begin

  Result := False;
  O1 := dep_00705944.dep_00706090(Id1);
  O2 := dep_00705944.dep_00706180(Id2);
  if (O1 <> nil) and (O2 <> nil) then
  begin
    R2 := R * R;
    for I := 0 to O2.dep_0078EDEC - 1 do
    begin
      It := O2.dep_0078E3E8(I);
      D := dep_004A396C(O1.dep_004CA428, It.dep_004CA428);
      if D < R2 then
      begin
        Result := True;
        Break;
      end;
    end;
  end;
end;
end.
