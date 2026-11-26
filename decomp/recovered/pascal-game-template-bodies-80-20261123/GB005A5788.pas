unit GB005A5788;
interface
type
TXWideFontItem = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: AnsiString;
  procedure SetFontFile(const Value: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_004084AC(P: PChar): Integer; stdcall;
function dep_00408D2C(H, M, W, L: Integer): Integer; stdcall;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_004084AC(P: PChar): Integer; stdcall; begin Result := 0; end;
function dep_00408D2C(H, M, W, L: Integer): Integer; stdcall; begin Result := 0; end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TXWideFontItem.SetFontFile(const Value: AnsiString);
begin
  if not dep_0040BE30(F50, Value) then begin
    F50 := Value;
    if F50 <> '' then begin
      if dep_004084AC(PChar(F50)) = 0 then
        dep_008CECB0('Can''t load font file: ' + F50);
      dep_00408D2C($FFFF, $1D, 0, 0);
    end;
  end;
end;
end.
