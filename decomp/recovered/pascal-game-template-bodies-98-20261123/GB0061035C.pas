unit GB0061035C;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6(B: Boolean; N: Int64); virtual; abstract;
end;
procedure sub_0061035C(P: TV; A: Integer); stdcall;
implementation
procedure sub_0061035C(P: TV; A: Integer); stdcall;
begin
  try
    if P <> nil then P.V6(True, A);
  except
  end;
end;
end.
