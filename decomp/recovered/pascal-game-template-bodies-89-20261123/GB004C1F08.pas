unit GB004C1F08;
//sym Finalization
interface
var dep_008F4D04: array[0..5] of Pointer;
  dep_008F4D1C: array[0..1] of Pointer;
  dep_00401118: Pointer;
  dep_008F4D24: TObject;
  dep_00902E5C: Pointer;
procedure dep_004C1EE4(P: Pointer);
procedure dep_00406270(var P; T: Pointer; N: Integer);
procedure sub_004C1F08;
implementation
procedure dep_004C1EE4(P: Pointer); begin end;
procedure dep_00406270(var P; T: Pointer; N: Integer); begin end;
procedure sub_004C1F08;
begin end;
initialization
finalization
  if dep_00902E5C <> nil then dep_004C1EE4(dep_00902E5C);
  if dep_008F4D24 <> nil then begin
    dep_008F4D24.Free;
    dep_008F4D24 := nil;
  end;
  dep_00406270(dep_008F4D1C, dep_00401118, 2);
  dep_00406270(dep_008F4D04, dep_00401118, 6);
end.
