unit GB006104CC;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  function V8: Integer; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  function V11: Integer; virtual; abstract;
end;
procedure sub_006104CC(P: Pointer; var A, B: Integer); stdcall;
implementation
procedure sub_006104CC(P: Pointer; var A, B: Integer); stdcall;
begin
  try
    if P <> nil then begin
      A := TV(P).V11;
      B := TV(P).V8;
    end;
  except
  end;
end;
end.
