unit GB006117E0;
interface
function dep_004082BC(H: Integer; P: PChar): Pointer; stdcall;
function sub_006117E0(H: Integer; const Name: string; var Proc: Pointer): Boolean; stdcall;
implementation
function dep_004082BC(H: Integer; P: PChar): Pointer; stdcall; begin Result := nil; end;
function sub_006117E0(H: Integer; const Name: string; var Proc: Pointer): Boolean; stdcall;
begin
  try
    if H <> 0 then begin
      Proc := dep_004082BC(H, PChar(Name));
      Result := True;
    end else begin
      Proc := nil;
      Result := False;
    end;
  except
    Proc := nil;
    Result := False;
  end;
end;
end.
