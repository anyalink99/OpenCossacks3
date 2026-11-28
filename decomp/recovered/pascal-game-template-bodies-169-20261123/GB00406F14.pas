unit GB00406F14;
interface
function dep_00406EEC(Address: Pointer): LongWord;
function FindClassHInstance(ClassType: TClass): LongWord;
implementation
function dep_00406EEC(Address: Pointer): LongWord; begin Result := 0; end;
function FindClassHInstance(ClassType: TClass): LongWord;
begin
  Result := dep_00406EEC(Pointer(ClassType));
end;
end.
