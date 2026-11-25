unit GB006CFEFC;
interface
type
TW1 = class;
TV006CFEFC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Single;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: Single;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW1;
  procedure sub_006CFEFC(const Name: AnsiString; var X, Y, Z: Single);
end;
TW1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Single;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TV006CFEFC.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CFEFC.dep_006D2AF0(I: Integer): TW1;
begin Result := nil; end;
procedure TV006CFEFC.sub_006CFEFC(const Name: AnsiString; var X, Y, Z: Single);
var I: Integer; S1, S2: AnsiString; O: TW1;
begin
  X := 0;
  Y := 0;
  Z := 0;
  if dep_0040BE30(Name, 'TexScrollOffset') then begin
    X := F34; Y := F38; Z := F3C;
  end else if dep_0040BE30(Name, 'TexScrollCurrent') then begin
    X := F40; Y := F44; Z := F48;
  end else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then begin
        if dep_0040BE30(S1, 'TexOffset') then begin
          X := O.F4C; Y := O.F50; Z := O.F54;
        end else if dep_0040BE30(S1, 'TexScale') then begin
          X := O.F58; Y := O.F5C; Z := O.F60;
        end;
      end;
    end;
  end;
end;
end.
