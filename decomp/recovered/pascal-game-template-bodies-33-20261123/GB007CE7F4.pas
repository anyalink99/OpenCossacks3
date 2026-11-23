unit GB007CE7F4;
interface
type TD00858E14 = class(TObject) constructor dep_00858E14; end; TD00858E14C = class of TD00858E14;
type
TW007CE7F4_0 = class;
TW007CE7F4_1 = class;
TV007CE7F4 = class;
TW007CE7F4_3 = class;
TW007CE7F4_0 = class(TObject)
  Pad0: array[0..431] of Byte;
  F1B4: TW007CE7F4_1;
end;
TW007CE7F4_1 = class(TObject)
  function dep_00859110: Integer;
  function dep_00858F40(P0: TObject): Boolean;
end;
TV007CE7F4 = class(TObject)
  Pad0: array[0..399] of Byte;
  F194: TW007CE7F4_3;
  function dep_007C76A8: TW007CE7F4_0;
  procedure sub_007CE7F4;
end;
TW007CE7F4_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TV007CE7F4;
  procedure dep_00858E88(P0: TObject);
end;
var dep_00857D00: TD00858E14C;
procedure dep_00858E88(P0: TObject; P1: TObject);
implementation
constructor TD00858E14.dep_00858E14;
begin end;
function TW007CE7F4_1.dep_00859110: Integer;
begin Result := 0; end;
function TW007CE7F4_1.dep_00858F40(P0: TObject): Boolean;
begin Result := False; end;
function TV007CE7F4.dep_007C76A8: TW007CE7F4_0;
begin Result := nil; end;
procedure TW007CE7F4_3.dep_00858E88(P0: TObject);
begin end;
procedure dep_00858E88(P0: TObject; P1: TObject);
begin end;
procedure TV007CE7F4.sub_007CE7F4;
var L0: TD00858E14;
begin
  if dep_007C76A8.F1B4.dep_00859110 <= 0 then Exit;
  if F194 = nil then begin
L0 := dep_00857D00.dep_00858E14;
F194 := TW007CE7F4_3(L0);
dep_00858E88(L0, dep_007C76A8.F1B4);
F194.F8 := Self;
end else begin
if dep_007C76A8.F1B4.dep_00858F40(F194) then Exit;
F194.dep_00858E88(dep_007C76A8.F1B4);
F194.F8 := Self;
end;
end;
end.
