unit GB007F00DC;
//M TX.sub_007F00DC
interface
type
TN = class(TObject)
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$68-$4-1] of Byte;
  F68: Byte;
  F6C: Integer;
  F70: Boolean;
  procedure dep_007EFEC8(V: Integer);
  function sub_007F00DC(N: TN): Boolean;
end;
var dep_008FA610: array[0..2] of AnsiString;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
implementation
function TN.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TX.dep_007EFEC8(V: Integer); begin end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TX.sub_007F00DC(N: TN): Boolean;
begin
  Result := False;
  if N <> nil then begin
    F68 := dep_00895358(dep_008FA610, N.dep_00896BAC('Sorting', ''), F68);
    dep_007EFEC8(N.dep_00896A8C('ShaderID', F6C));
    F70 := N.dep_008967B4('VisibilityCulling', F70);
    Result := True;
  end;
end;
end.
