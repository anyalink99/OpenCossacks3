unit GB00568408;
interface
type
TL = class(TObject)
  procedure V00; virtual;
  procedure V01; virtual;
  procedure V02; virtual;
  procedure V03; virtual;
  procedure V04; virtual;
  function V05: Integer; virtual;
  procedure V06; virtual; procedure V07; virtual;
  procedure V08(I: Integer; O: TObject); virtual;
  procedure V09; virtual; procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual;
  procedure V14(O: TObject); virtual;
  procedure V15; virtual; procedure V16; virtual;
  procedure V17; virtual;
end;
TIt = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: TObject;
  F14: AnsiString;
end;
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TIt;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end; TD008986C0C = class of TD008986C0;
TV00568408 = class(TObject)
  Pad0: array[0..$2C-$4-1] of Byte;
  F2C: TL;
  procedure sub_00568408(P: TObject);
end;
var dep_00894E68: TD008986C0C;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
implementation
procedure TL.V00; begin end;
procedure TL.V01; begin end;
procedure TL.V02; begin end;
procedure TL.V03; begin end;
procedure TL.V04; begin end;
function TL.V05: Integer; begin Result := 0; end;
procedure TL.V06; begin end; procedure TL.V07; begin end;
procedure TL.V08(I: Integer; O: TObject); begin end;
procedure TL.V09; begin end; procedure TL.V10; begin end; procedure TL.V11; begin end; procedure TL.V12; begin end; procedure TL.V13; begin end;
procedure TL.V14(O: TObject); begin end;
procedure TL.V15; begin end; procedure TL.V16; begin end;
procedure TL.V17; begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TIt; begin Result := nil; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(P: TObject); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure TV00568408.sub_00568408(P: TObject);
var I: Integer; L: TD008986C0; N: TN; J, K: Integer;
begin
  F2C.V17;
  if P <> nil then
  begin
    L := dep_00894E68.dep_008986C0;
    L.dep_0089917C(P);
    if L.dep_0089909C > 0 then
    begin
      N := L.dep_008990A4(0);
      for I := 0 to N.dep_008959B0 - 1 do
      begin
        J := dep_0040C9B4(N.dep_00895D5C(I).F14, -1);
        if J >= 0 then
        begin
          for K := F2C.V05 to J do F2C.V14(nil);
          F2C.V08(J, N.dep_00895D5C(I).F10);
        end;
      end;
    end;
    L.Free;
  end;
end;
end.
