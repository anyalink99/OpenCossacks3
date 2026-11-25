unit GB006299E8;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  function dep_00895430(const P0: AnsiString): TW;
end;
TN = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: AnsiString;
end;
TItem = class(TObject)
  F4: TN;
  F8: Single;
  FC: Single;
  F10: Single;
end;
TV006299E8 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: Boolean;
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): TItem;
  function sub_006299E8(A: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW.dep_0089713C(const P0: AnsiString; P1: Single); begin end;
procedure TW.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
function TW.dep_00895430(const P0: AnsiString): TW; begin Result := nil; end;
function TV006299E8.dep_00629F00: Integer; begin Result := 0; end;
function TV006299E8.dep_00629E8C(I: Integer): TItem; begin Result := nil; end;
function TV006299E8.sub_006299E8(A: TW): Boolean;
var I: Integer; Node: TW; It: TItem; Child: TW;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_00896E90('DoCleanOnDestroy', F10);
    if dep_00629F00 > 0 then begin
      Node := A.dep_00895430('Decals');
      for I := 0 to dep_00629F00 - 1 do begin
        It := dep_00629E8C(I);
        Child := Node.dep_00895430('*');
        Child.dep_00896E90('Get', True);
        Child.dep_00896E90('New', False);
        if It.F4 <> nil then
          Child.dep_008971C4('Name', It.F4.FA8)
        else
          Child.dep_008971C4('Name', '');
        Child.dep_0089713C('PositionX', It.F8);
        Child.dep_0089713C('PositionZ', It.F10);
      end;
    end;
    Result := True;
  end;
end;
end.
