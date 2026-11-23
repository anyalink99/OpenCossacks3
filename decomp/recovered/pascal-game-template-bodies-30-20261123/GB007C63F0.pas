unit GB007C63F0;
{$G+}
interface
uses GC007C63F0;
type
TW007C63F0_0 = class;
TW007C63F0_1 = class;
TW007C63F0_2 = class;
TW007C63F0_3 = class;
TW007C63F0_4 = class;
TW007C63F0_5 = class;
TW007C63F0_6 = class;
TW007C63F0_7 = class;
TW007C63F0_8 = class;
TW007C63F0_0 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  procedure dep_004EF2AC(P0: Integer);
  procedure dep_004EF2C0(P0: TObject);
end;
TW007C63F0_1 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW007C63F0_3;
  F28: TW007C63F0_2;
  F2C: TW007C63F0_0;
end;
TW007C63F0_2 = class(TObject)
  function dep_004056C0: Integer;
end;
TW007C63F0_3 = class(TObject)
  function dep_004056C0: Integer;
end;
TW007C63F0_4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007C63F0_8;
end;
TW007C63F0_5 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW007C63F0_6;
end;
TW007C63F0_6 = class(TObject)
  function dep_008714F4(P0: TObject): TW007C63F0_4;
end;
TW007C63F0_7 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW007C63F0_5;
end;
TW007C63F0_8 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
end;
TV007C63F0 = class(TObject) procedure sub_007C63F0(A: TW007C63F0_1); end;
function dep_00871334(P0: TObject): Boolean;
procedure dep_0087131C(P0: TObject; P1: Byte);
implementation
var
  dep_008FA508: TW007C63F0_7 absolute GC007C63F0.dep_008FA508;
procedure TW007C63F0_0.dep_004EF2AC(P0: Integer);
begin end;
procedure TW007C63F0_0.dep_004EF2C0(P0: TObject);
begin end;
function TW007C63F0_2.dep_004056C0: Integer;
begin Result := 0; end;
function TW007C63F0_3.dep_004056C0: Integer;
begin Result := 0; end;
function TW007C63F0_6.dep_008714F4(P0: TObject): TW007C63F0_4;
begin Result := nil; end;
function dep_00871334(P0: TObject): Boolean;
begin Result := False; end;
procedure dep_0087131C(P0: TObject; P1: Byte);
begin end;
procedure TV007C63F0.sub_007C63F0(A: TW007C63F0_1);
var L0: TW007C63F0_4;
begin
  if A.F2C.F38 <> 0 then Exit;
  if A.F28.dep_004056C0 <= 0 then Exit;
  if A.F24.dep_004056C0 <= 0 then Exit;
  L0 := dep_008FA508.F50.F98.dep_008714F4(A.F28);
  if L0 = nil then Exit;
  if not dep_00871334(L0) then begin
dep_0087131C(L0, 1);
end;
  A.F2C.dep_004EF2AC(L0.F14.F38);
  A.F2C.dep_004EF2C0(A.F24);
end;
end.
