unit GB004BDC84;
interface
function dep_004B02FC(P: PChar): Pointer;
function sub_004BDC84: Boolean;
implementation
function dep_004B02FC(P: PChar): Pointer; begin Result := nil; end;
function sub_004BDC84: Boolean;
begin
  Result := dep_004B02FC('glResizeBuffersMESA') <> nil;
end;
end.
