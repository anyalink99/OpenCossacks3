unit GB004CA27C;
//SYM TX.sub_004CA27C
interface
type
TM = array[0..15] of Single;
PM = ^TM;
TVec4 = record X, Y, Z, W: Single; end;
PVec4 = ^TVec4;
TS8 = set of 0..7;
TF50 = class(TObject) Pad: array[4..$1B] of Byte; F1C: TVec4; end;
TF38 = class(TObject) function dep_004A5158: TM; end;
TX = class(TObject)
  Pad: array[4..$2F] of Byte; F30: Pointer; F34: PM; F38: TF38; F3C: TS8; Pad2: array[$3D..$4F] of Byte;
  F50: TF50; F54: TS8; Pad3: array[$55..$57] of Byte; F58: TX;
  procedure dep_004C9F24;
  function dep_004CA154: PM;
  function sub_004CA27C: PM;
end;
var dep_008FC880: PVec4;
function dep_004A3830(const A: TVec4; var B: TVec4): Boolean;
function dep_004A405C(const A, B: TM): TM;
procedure dep_004A50B8(P: PM);
function dep_00402E7C(Size: Integer): Pointer;
implementation
function TF38.dep_004A5158: TM; begin end;
procedure TX.dep_004C9F24; begin end;
function TX.dep_004CA154: PM; begin Result := nil; end;
function dep_004A3830(const A: TVec4; var B: TVec4): Boolean; begin Result := False; end;
function dep_004A405C(const A, B: TM): TM; begin end;
procedure dep_004A50B8(P: PM); begin end;
function dep_00402E7C(Size: Integer): Pointer; begin Result := nil; end;
function TX.sub_004CA27C: PM;
var P: Pointer;
begin
  if 2 in F54 then
  begin
    if 4 in F3C then
      F34 := F58.sub_004CA27C
    else if dep_004A3830(F50.F1C, dep_008FC880^) then
    begin
      if F30 = nil then
      begin
        F30 := dep_00402E7C($80);
        F34 := PM(Integer(F30) + $40);
      end;
      dep_004C9F24;
      P := F58;
      if P <> nil then
      begin
        F34^ := dep_004A405C(TX(P).sub_004CA27C^, F38.dep_004A5158);
      end
      else
      begin
        F34^ := F38.dep_004A5158;
      end;
    end
    else
    begin
      F34^ := dep_004CA154^;
      dep_004A50B8(F34);
    end;
    Exclude(F54, 2);
  end;
  Result := F34;
end;
end.
