unit GB00861430;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TObject;
  function dep_008967B4(const S: AnsiString; D: Boolean): Boolean;
end;
TT = class(TObject)
  procedure dep_00860094(O: TObject);
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$3C-4-1] of Byte;
  F3C: Boolean;
  procedure dep_00861204;
  function dep_008610E0: TT;
  procedure sub_00861430(N: TN);
end;
{$A8}
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TObject; begin Result := nil; end;
function TN.dep_008967B4(const S: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TT.dep_00860094(O: TObject); begin end;
procedure TX.dep_00861204; begin end;
function TX.dep_008610E0: TT; begin Result := nil; end;
procedure TX.sub_00861430(N: TN);
var I: Integer; T: TObject;
begin
  Self := Self; Self := Self; Self := Self; Self := Self;
  dep_00861204;
  if N <> nil then
  begin
    N := N.dep_008959F8('TriggerManager');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
      begin
        T := N.dep_00895D5C(I);
        dep_008610E0.dep_00860094(T);
      end;
    F3C := N.dep_008967B4('Enabled', False);
  end;
end;
end.
