unit GB007CCF38;
interface
type TMP007CCF38_120 = procedure(P0: Integer) of object;
type
TV007CCF38 = class;
TW007CCF38_1 = class;
TW007CCF38_2 = class;
TW007CCF38_3 = class;
TW007CCF38_4 = class;
TV007CCF38 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW007CCF38_4;
  Pad1: array[0..83] of Byte;
  F120: TMP007CCF38_120;
  Pad2: array[0..7] of Byte;
  F130: TW007CCF38_1;
  Pad3: array[0..7] of Byte;
  F13C: Integer;
  procedure dep_007CA4F8(P0: Integer);
  procedure sub_007CCF38(A: Integer);
end;
TW007CCF38_1 = class(TObject)
  function dep_004056C0: Integer;
end;
TW007CCF38_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007CCF38_3;
end;
TW007CCF38_3 = class(TObject)
  function dep_00863C3C(P0: TObject): Integer;
end;
TW007CCF38_4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007CCF38_2;
end;
implementation
procedure TV007CCF38.dep_007CA4F8(P0: Integer);
begin end;
function TW007CCF38_1.dep_004056C0: Integer;
begin Result := 0; end;
function TW007CCF38_3.dep_00863C3C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV007CCF38.sub_007CCF38(A: Integer);
begin
  if F130.dep_004056C0 > 0 then begin
if F13C < 0 then begin
F13C := FC8.F28.F10.dep_00863C3C(F130);
end;
dep_007CA4F8(F13C);
end;
  if not Assigned(F120) then Exit;
  F120(A);
end;
end.
