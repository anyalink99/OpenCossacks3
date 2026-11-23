unit GB005766F8;
{$G+}
interface
uses GC005766F8;
type
TV005766F8 = class;
TW005766F8_1 = class;
TW005766F8_2 = class;
TW005766F8_3 = class;
TW005766F8_4 = class;
TV005766F8 = class(TObject)
  F4: TW005766F8_4;
  F8: AnsiString;
  Pad0: array[0..7] of Byte;
  F14: TW005766F8_2;
  F18: TW005766F8_1;
  Pad1: array[0..131] of Byte;
  FA0: Byte;
  Pad2: array[0..6] of Byte;
  FA8: Byte;
  procedure dep_005765B8(P0: Single);
  procedure sub_005766F8(A: TW005766F8_3; B: Integer);
end;
TW005766F8_1 = class(TObject)
  procedure dep_00575C4C(P0: TObject);
end;
TW005766F8_2 = class(TObject)
  procedure dep_00576278(P0: TObject);
end;
TW005766F8_3 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
end;
TW005766F8_4 = class(TObject)
  procedure dep_004F1A78(const P0: AnsiString);
end;
implementation
procedure TV005766F8.dep_005765B8(P0: Single);
begin end;
procedure TW005766F8_1.dep_00575C4C(P0: TObject);
begin end;
procedure TW005766F8_2.dep_00576278(P0: TObject);
begin end;
function TW005766F8_3.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW005766F8_3.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
function TW005766F8_3.dep_008967B4(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
procedure TW005766F8_4.dep_004F1A78(const P0: AnsiString);
begin end;
procedure TV005766F8.sub_005766F8(A: TW005766F8_3; B: Integer);
begin
  F18.dep_00575C4C(A);
  F14.dep_00576278(A);
  F8 := A.dep_00896BAC('MatLibFile', 0);
  dep_005765B8((A.dep_00896B1C('DepthMax', 0.0) * dep_008F6180));
  F4.dep_004F1A78(F8);
  FA0 := A.dep_008967B4('TwoSideLightLerp', 0);
  FA8 := A.dep_008967B4('AdvanceMode', 0);
end;
end.
