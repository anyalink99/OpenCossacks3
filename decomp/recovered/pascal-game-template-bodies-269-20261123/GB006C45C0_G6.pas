unit GB006C45C0_G6;

interface

procedure SafeCopy(Source: Pointer; var Dest: PByte; Count: Integer); stdcall;

implementation

{ Copy Count bytes into the buffer Dest points to; access faults are swallowed. }
procedure SafeCopy(Source: Pointer; var Dest: PByte; Count: Integer); stdcall;
begin
  try
    if (Source <> nil) and (Dest <> nil) and (Count > 0) then
      Move(Source^, Dest^, Count);
  except
  end;
end;

end.
