//sym GB008D3E68_P4
//keep dep_004081EC
unit GB008D3E68_P4;
{ _Unit445 unit sections: a library handle and a WideString global, freed in the
  finalization (accepted round 87, GB008D3E18); the initialization is empty. }
interface
var dep_008FB91C: Integer;
  dep_00905C74: WideString;
procedure dep_004081EC(H: Integer); stdcall;
implementation
procedure dep_004081EC(H: Integer); stdcall; begin end;
initialization
finalization
  if dep_008FB91C <> 0 then dep_004081EC(dep_008FB91C);
end.
