unit GB00570870;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5(A: Integer; W: Word); virtual; abstract;
end;
type PV = ^TV;
function sub_00570870(P: PV; A: Integer; X: Integer; N: Integer): Integer; cdecl;
implementation
function sub_00570870(P: PV; A: Integer; X: Integer; N: Integer): Integer; cdecl;
begin
  try
    case N of
      1: P^.V5(A, 1);
      2: P^.V5(A, 2);
      0: P^.V5(A, 0);
    end;
    Result := 0;
  except
    Result := -1;
  end;
end;
end.
