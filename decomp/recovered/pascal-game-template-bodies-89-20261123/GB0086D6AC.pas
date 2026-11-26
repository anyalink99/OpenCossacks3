unit GB0086D6AC;
//sym Finalization
interface
var dep_009052AC: TObject;
  dep_00905274: TObject;
  dep_00401118: Pointer;
  dep_008FAD30: array[0..11] of Pointer;
  dep_008FAD24: array[0..2] of Pointer;
  dep_008FAD14: array[0..3] of Pointer;
  dep_008FACF4: array[0..7] of Pointer;
  dep_008FACD4: array[0..7] of Pointer;
procedure dep_00867D48;
procedure dep_00406270(var P; T: Pointer; N: Integer);
procedure sub_0086D6AC;
implementation
procedure dep_00867D48; begin end;
procedure dep_00406270(var P; T: Pointer; N: Integer); begin end;
procedure sub_0086D6AC;
begin end;
initialization
finalization
  dep_00867D48;
  dep_009052AC.Free;
  if dep_00905274 <> nil then dep_00905274.Free;
  dep_00406270(dep_008FAD30, dep_00401118, 12);
  dep_00406270(dep_008FAD24, dep_00401118, 3);
  dep_00406270(dep_008FAD14, dep_00401118, 4);
  dep_00406270(dep_008FACF4, dep_00401118, 8);
  dep_00406270(dep_008FACD4, dep_00401118, 8);
end.
