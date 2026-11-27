unit GB0056A9B4;
interface
type
  TI2 = class(TObject)
    procedure V0; virtual;
    procedure V1(P: TI2); virtual;
  end;
  TC0086245C = class(TObject)
  public
    Pad: array[0..$1F-4] of Byte;
    F20: Integer;
    constructor Create;
    procedure dep_00862854(P: Integer);
    function dep_00863B54: Integer;
    function dep_00863AA0(I: Integer): TI2;
  end;
  TArr = array[0..0] of TC0086245C;
  PArr = ^TArr;
  TL = class(TObject)
    F4: Integer;
    F8: PArr;
    FC: Integer;
  end;
  TX = class(TObject)
    F4: TL;
    function sub_0056A9B4(Index: Integer): TC0086245C;
  end;
implementation
procedure TI2.V0; begin end;
procedure TI2.V1(P: TI2); begin end;
constructor TC0086245C.Create; begin end;
procedure TC0086245C.dep_00862854(P: Integer); begin end;
function TC0086245C.dep_00863B54: Integer; begin Result := 0; end;
function TC0086245C.dep_00863AA0(I: Integer): TI2; begin Result := nil; end;
function TX.sub_0056A9B4(Index: Integer): TC0086245C;
var T: TC0086245C; I: Integer;
begin
  if (Index >= 0) and (Index < F4.FC) then
  begin
    Result := F4.F8^[I];
    T := TC0086245C.Create;
    T.dep_00862854(Result.F20);
    if T.dep_00863B54 <> Result.dep_00863B54 then
      Result.dep_00862854(Result.F20)
    else
      for I := 0 to T.dep_00863B54 - 1 do
        Result.dep_00863AA0(I).V1(T.dep_00863AA0(I));
    T.Free;
  end
  else
    Result := nil;
end;
end.
