unit GB005A2028;
//SYM TX.sub_005A2028
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const S, D: AnsiString): AnsiString;
end;
TM = class(TObject) procedure dep_005A1CD0(N: TN); end;
TT = class(TObject) procedure dep_004EEE8C(N: TN); end;
TB = class(TObject)
  Pad: array[4..$17] of Byte; F18: TT; F1C: AnsiString;
  procedure dep_00425D38;
end;
TX = class(TB)
  function dep_005A1FF4: TM;
  function sub_005A2028(N: TN): Boolean;
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const S, D: AnsiString): AnsiString; begin Result := ''; end;
procedure TM.dep_005A1CD0(N: TN); begin end;
procedure TT.dep_004EEE8C(N: TN); begin end;
procedure TB.dep_00425D38; begin end;
function TX.dep_005A1FF4: TM; begin Result := nil; end;
function TX.sub_005A2028(N: TN): Boolean;
var C: TN; I: Integer; NA: Pointer absolute N; RA: Boolean absolute Result;
begin
  Self := Self; Self := Self; Self := Self; 
  dep_00425D38;
  Result := False;
  if N <> nil then
  begin
    C := N.dep_008959F8('Items');
    if C <> nil then
      for I := 0 to C.dep_008959B0 - 1 do
        dep_005A1FF4.dep_005A1CD0(C.dep_00895D5C(I));
    F18.dep_004EEE8C(N.dep_008959F8('Material'));
    F1C := N.dep_00896BAC('Material.Texture.Image', '');
    Result := True;
  end;
end;
end.
