unit GB005AE218_OUT2;

interface

function dep_005AEAD8(Index: Integer): Pointer;
procedure WS2Stub_WSAStringToAddressA;

implementation

{ IdWinsock2 FixupStub: loads entry Index of the Winsock 2 stub table
  (procedure variable, export name), stores the resolved export in the
  variable and returns it. }
function dep_005AEAD8(Index: Integer): Pointer;
begin
  Result := nil;
end;

{ Hand-written IdWinsock2 stub (table entry 77, export 'WSAStringToAddressA'): the first call
  resolves the export and continues there with the caller's arguments. }
procedure WS2Stub_WSAStringToAddressA;
asm
        MOV     EAX, 77
        CALL    dep_005AEAD8
        JMP     EAX
end;

end.
