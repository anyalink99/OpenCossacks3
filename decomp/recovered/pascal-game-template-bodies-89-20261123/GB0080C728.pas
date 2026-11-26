unit GB0080C728;
interface
type
TX = class;
TD = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: Integer;
  F8C: Integer;
  F90: Integer;
  F94: Integer;
  F98: Integer;
  F9C: Integer;
  FA0: Integer;
  FA4: Integer;
  SA8: AnsiString;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Integer;
  FD4: Integer;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
  FE4: Integer;
  FE8: Integer;
  FEC: Integer;
  FF0: Integer;
  FF4: Integer;
  FF8: Integer;
  FFC: Integer;
  F100: Integer;
  F104: Integer;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Integer;
  F118: Integer;
  F11C: Integer;
  F120: Integer;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  F138: TX;
  procedure dep_0080B0CC;
end;
T8 = class(TObject)
  function dep_0080BFCC(P: TObject; const S: AnsiString): TD;
end;
T4 = class(TObject)
  procedure dep_0089DD90(D: TD);
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  FC, F10, F14, F18: Integer;
  F1C: Integer;
  function sub_0080C728(P: TObject; S: AnsiString): TD;
end;
function dep_0040C758(I: Integer): AnsiString;
implementation
procedure TD.dep_0080B0CC; begin end;
function T8.dep_0080BFCC(P: TObject; const S: AnsiString): TD; begin Result := nil; end;
procedure T4.dep_0089DD90(D: TD); begin end;
function dep_0040C758(I: Integer): AnsiString; begin end;
function TX.sub_0080C728(P: TObject; S: AnsiString): TD;
begin
  Result := nil;
  if (P <> nil) and (F8 <> nil) then
  begin
    Result := F8.dep_0080BFCC(P, S);
    if Result <> nil then
    begin
      Result.F138 := Self;
      Result.SA8 := dep_0040C758(F1C);
      Inc(F1C);
      F4.dep_0089DD90(Result);
      Result.dep_0080B0CC;
    end;
  end;
end;
end.
