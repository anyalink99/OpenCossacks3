unit GB00614D10;
interface
type
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  function dep_00895430(const P0: AnsiString): TW0;
end;
TW1 = class(TObject)
  function dep_007C7D48: AnsiString;
end;
TV00614D10 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Boolean;
  function dep_00614ED0: Integer;
  function dep_006148CC(I: Integer): TW1;
  function sub_00614D10(A: TW0): Boolean;
end;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
function TW0.dep_00895430(const P0: AnsiString): TW0;
begin Result := nil; end;
function TW1.dep_007C7D48: AnsiString;
begin Result := ''; end;
function TV00614D10.dep_00614ED0: Integer;
begin Result := 0; end;
function TV00614D10.dep_006148CC(I: Integer): TW1;
begin Result := nil; end;
function TV00614D10.sub_00614D10(A: TW0): Boolean;
var I: Integer; Node, Child: TW0;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_00896E90('FullProgress', FC);
    if dep_00614ED0 > 0 then begin
      Node := A.dep_00895430('ProgressObjects');
      for I := 0 to dep_00614ED0 - 1 do begin
        Child := Node.dep_00895430('*');
        Child.dep_008971C4('CustomName', dep_006148CC(I).dep_007C7D48);
      end;
    end;
    Result := True;
  end;
end;
end.
