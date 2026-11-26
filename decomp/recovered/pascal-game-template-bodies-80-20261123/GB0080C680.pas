unit GB0080C680;
//M TX.sub_0080C680
interface
type
TX = class;
TD = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: AnsiString;
  Pad1: array[0..$138-$AC-1] of Byte;
  F138: TX;
  procedure dep_0080B0CC;
end;
T8 = class(TObject)
  function dep_0080BFCC(C: TObject; const S: AnsiString): TD;
end;
T4 = class(TObject)
  procedure dep_0089DD90(D: TD);
end;
TX = class(TObject)
  F4: T4;
  F8: T8;
  FC: TObject;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: Integer;
  function sub_0080C680(S: AnsiString): TD;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TD.dep_0080B0CC; begin end;
function T8.dep_0080BFCC(C: TObject; const S: AnsiString): TD; begin Result := nil; end;
procedure T4.dep_0089DD90(D: TD); begin end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_0080C680(S: AnsiString): TD;
begin
  Result := nil;
  if (FC <> nil) and (F8 <> nil) then begin
    Result := F8.dep_0080BFCC(FC, S);
    if Result <> nil then begin
      Result.F138 := Self;
      Result.FA8 := dep_0040C758(F1C);
      Inc(F1C);
      F4.dep_0089DD90(Result);
      Result.dep_0080B0CC;
    end;
  end;
end;
end.
