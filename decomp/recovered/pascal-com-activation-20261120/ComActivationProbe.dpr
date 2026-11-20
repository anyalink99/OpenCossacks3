library ComActivationProbe;
uses ComObj in 'ComObj.pas';

function Lookup(Index: Integer): Pointer; stdcall;
begin
  case Index of
    0: Result := @CreateComObject;
    1: Result := @ClassIDToProgID;
    2: Result := @GUIDToString;
    3: Result := @ProgIDToClassID;
    4: Result := @CreateRemoteComObject;
    5: Result := @OleCheck;
    6: Result := @StringToGUID;
  else
    Result := nil;
  end;
end;

exports Lookup;
end.
