unit GB005AE0D8_OUT2;

interface

function dep_005AEAD8(Index: Integer): Pointer;
procedure WS2Stub_WSAGetQosByName;

implementation

{ IdWinsock2 FixupStub: loads entry Index of the Winsock 2 stub table
  (procedure variable, export name), stores the resolved export in the
  variable and returns it. }
function dep_005AEAD8(Index: Integer): Pointer;
begin
  Result := nil;
end;

{ Hand-written IdWinsock2 stub (table entry 57, export 'WSAGetQosByName'): the first call
  resolves the export and continues there with the caller's arguments. }
procedure WS2Stub_WSAGetQosByName;
asm
        MOV     EAX, 57
        CALL    dep_005AEAD8
        JMP     EAX
end;

end.
