unit GB005AE2E8_OUT2;

interface

function dep_005AEAD8(Index: Integer): Pointer;
procedure WS2Stub_WSAEnumNameSpaceProvidersW;

implementation

{ IdWinsock2 FixupStub: loads entry Index of the Winsock 2 stub table
  (procedure variable, export name), stores the resolved export in the
  variable and returns it. }
function dep_005AEAD8(Index: Integer): Pointer;
begin
  Result := nil;
end;

{ Hand-written IdWinsock2 stub (table entry 90, export 'WSAEnumNameSpaceProvidersW'): the first call
  resolves the export and continues there with the caller's arguments. }
procedure WS2Stub_WSAEnumNameSpaceProvidersW;
asm
        MOV     EAX, 90
        CALL    dep_005AEAD8
        JMP     EAX
end;

end.
