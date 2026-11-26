unit GB006101CC;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3(A: Integer; N: Integer); virtual; abstract;
end;
procedure sub_006101CC(P: TV; Q: PInteger; N: Integer); stdcall;
implementation
procedure sub_006101CC(P: TV; Q: PInteger; N: Integer); stdcall;
begin
  try
    if P <> nil then P.V3(Q^, N);
  except
  end;
end;
end.
