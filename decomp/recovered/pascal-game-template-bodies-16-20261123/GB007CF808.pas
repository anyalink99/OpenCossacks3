unit GB007CF808;
interface
type
TW007CF808_0 = class;
TW007CF808_1 = class;
TW007CF808_2 = class;
TV007CF808 = class;
TW007CF808_0 = class(TObject)
  function dep_004F8010: Integer;
end;
TW007CF808_1 = class(TObject)
  Pad0: array[0..319] of Byte;
  F144: TW007CF808_0;
  function dep_005532AC: Integer;
end;
TW007CF808_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007CF808_1;
  Pad1: array[0..23] of Byte;
  FBC: Integer;
  Pad2: array[0..107] of Byte;
  F12C: Integer;
end;
TV007CF808 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW007CF808_2;
  procedure dep_007C7794(P0: Integer);
  procedure dep_007C76FC(P0: Integer);
  procedure dep_007C771C(P0: Integer);
  procedure dep_007C773C(P0: Integer);
  procedure sub_007CF808;
end;
implementation
function TW007CF808_0.dep_004F8010: Integer;
begin Result := 0; end;
function TW007CF808_1.dep_005532AC: Integer;
begin Result := 0; end;
procedure TV007CF808.dep_007C7794(P0: Integer);
begin end;
procedure TV007CF808.dep_007C76FC(P0: Integer);
begin end;
procedure TV007CF808.dep_007C771C(P0: Integer);
begin end;
procedure TV007CF808.dep_007C773C(P0: Integer);
begin end;
procedure TV007CF808.sub_007CF808;
begin
  if FA4.FA0.F144.dep_004F8010 <= 0 then Exit;
  dep_007C7794(0);
  dep_007C76FC(FA4.FA0.dep_005532AC);
  dep_007C771C(FA4.FA0.dep_005532AC);
  dep_007C773C(FA4.FA0.dep_005532AC);
  FA4.F12C := -1;
  FA4.FBC := -1;
end;
end.
