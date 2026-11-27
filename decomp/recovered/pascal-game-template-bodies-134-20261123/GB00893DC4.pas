unit GB00893DC4;
interface
type TE = class(TObject)
  F4: Integer;
  Pad0: array[0..$14-9] of Byte;
  F14: Boolean;
end;
PEArr = ^TEArr;
TEArr = array[0..1000] of TE;
TL = class(TObject)
  F4: Integer;
  F8: PEArr;
  FC: Integer;
end;
TN = class(TObject)
  function dep_00895430(const S: AnsiString): TN;
  procedure dep_008971C4(const S: AnsiString; V: Integer);
  procedure dep_00896E90(const S: AnsiString; V: Boolean);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_00899DBC(A, B, C, D: Integer): TN;
  procedure dep_0089940C(P: TObject);
end;
TD008986C0C = class of TD008986C0;
TX = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Boolean;
  Pad1: array[0..$24-$12-1] of Byte;
  F24: TL;
  procedure sub_00893DC4(P: TObject);
end;
var dep_00894E68: TD008986C0C;

implementation
function TN.dep_00895430(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_008971C4(const S: AnsiString; V: Integer); begin end;
procedure TN.dep_00896E90(const S: AnsiString; V: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_00899DBC(A, B, C, D: Integer): TN; begin Result := nil; end;
procedure TD008986C0.dep_0089940C(P: TObject); begin end;
procedure TX.sub_00893DC4(P: TObject);
var I: Integer; O: TD008986C0; N: TN; E: TE; M: TN; R: TN;
begin
  try
    if P <> nil then
    begin
    O := dep_00894E68.dep_008986C0;
    R := O.dep_00899DBC(0, 0, 0, 0);
    N := R.dep_00895430('mods');
    for I := 0 to F24.FC - 1 do
    begin
      E := F24.F8^[I];
      M := N.dep_00895430('*');
      M.dep_008971C4('dir', E.F4);
      M.dep_00896E90('dis', E.F14);
    end;
    O.dep_0089940C(P);
    O.Free;
    F11 := False;
    end;
  except
  end;
end;
end.
