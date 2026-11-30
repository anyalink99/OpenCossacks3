unit GB005AE348_OUT2;

interface

function dep_005AEAD8(Index: Integer): Pointer;
procedure WS2Stub_WSADuplicateSocket;

implementation

{ IdWinsock2 FixupStub: loads entry Index of the Winsock 2 stub table
  (procedure variable, export name), stores the resolved export in the
  variable and returns it. }
function dep_005AEAD8(Index: Integer): Pointer;
begin
  Result := nil;
end;

{ Hand-written IdWinsock2 stub (table entry 96, export 'WSADuplicateSocketA'): the first call
  resolves the export and continues there with the caller's arguments. }
procedure WS2Stub_WSADuplicateSocket;
asm
        MOV     EAX, 96
        CALL    dep_005AEAD8
        JMP     EAX
end;

end.
