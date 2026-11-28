unit GB00404528;
interface
type
  TObj = class(TObject)
  public
    procedure dep_004045D8;
    procedure FreeInstance; override;
  end;
function dep_00402EAC(P: Pointer): Integer;
implementation
procedure TObj.dep_004045D8; begin end;
function dep_00402EAC(P: Pointer): Integer; begin Result := 0; end;
procedure TObj.FreeInstance;
begin
  dep_004045D8;
  dep_00402EAC(Self);
end;
end.
