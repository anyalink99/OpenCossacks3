unit GB005B35F4_IDX1p;
//SYM TXLanPublicServer.sub_005B35F4
//EXTRA GCOSWPersistentClasses_IDX1p.pas
//BIND GCOSWPersistentClasses_IDX1p.TPersistentObjectList.Get=0089DF30
interface

uses GCOSWPersistentClasses_IDX1p;

type
  { _Unit206.TXLanPublicServerClient (VMT 0x5B32C0, created by 0x5B3428 and kept in the server's client list) }
  TXLanPublicServerClient = class(TObject)
  end;

  { _Unit206.TXLanPublicServer (VMT 0x5B325C, Create 0x5B3384): clients at +4, sessions at +8 }
  TXLanPublicServer = class(TObject)
  private
    FClients: TPersistentObjectList;
    FSessions: TPersistentObjectList;
  public
    function sub_005B35F4(Index: Cardinal): TXLanPublicServerClient;
  end;

implementation

{ bounds-checked client getter: the Cardinal index is widened against the list count }
function TXLanPublicServer.sub_005B35F4(Index: Cardinal): TXLanPublicServerClient;
begin
  if Index < FClients.Count then
    Result := TXLanPublicServerClient(FClients[Index])
  else
    Result := nil;
end;

end.
