unit GB00419F70;
interface
type
TV00419F70 = class;
TV00419F70 = class(TObject)
  procedure dep_00419AEC;
  procedure sub_00419F70(A: Integer);
end;
function dep_00418434(P0: TObject; P1: Integer): Integer; stdcall;
procedure dep_0041973C(P0: Integer);
implementation
procedure TV00419F70.dep_00419AEC;
begin end;
function dep_00418434(P0: TObject; P1: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_0041973C(P0: Integer);
begin end;
procedure TV00419F70.sub_00419F70(A: Integer);
begin
  if Pointer(Self) <> Pointer(A) then begin
dep_00419AEC;
end;
  dep_0041973C(dep_00418434(Self, A));
end;
end.
