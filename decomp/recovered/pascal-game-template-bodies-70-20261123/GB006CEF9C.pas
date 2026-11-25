unit GB006CEF9C;
interface
type
TVec = record X, Y, Z: Single; end;
TW006CEF9C_1 = class;
TV006CEF9C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TVec;
  F40: TVec;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW006CEF9C_1;
  procedure sub_006CEF9C(const Name: AnsiString; X, Y, Z: Single);
end;
TW006CEF9C_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TVec;
  F58: TVec;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
procedure dep_004A2188(var V: TVec; X, Y, Z: Single);
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
procedure dep_004A2188(var V: TVec; X, Y, Z: Single);
begin end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TV006CEF9C.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CEF9C.dep_006D2AF0(I: Integer): TW006CEF9C_1;
begin Result := nil; end;
procedure TV006CEF9C.sub_006CEF9C(const Name: AnsiString; X, Y, Z: Single);
var S1, S2: AnsiString; I: Integer; O: TW006CEF9C_1;
begin
  if dep_0040BE30(Name, 'TexScrollOffset') then
    dep_004A2188(F34, X, Y, Z)
  else if dep_0040BE30(Name, 'TexScrollCurrent') then
    dep_004A2188(F40, X, Y, Z)
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then begin
        if dep_0040BE30(S1, 'TexOffset') then
          dep_004A2188(O.F4C, X, Y, Z)
        else if dep_0040BE30(S1, 'TexScale') then
          dep_004A2188(O.F58, X, Y, Z);
      end;
    end;
  end;
end;
end.
