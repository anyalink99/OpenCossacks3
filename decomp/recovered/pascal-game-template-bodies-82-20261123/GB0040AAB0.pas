unit GB0040AAB0;
interface
type
TR12 = record A, B, C: Integer; end;
var
  dep_008FF884: TR12;
  dep_008FF890: Pointer;
  dep_008FF894: Pointer;
  dep_008FF898: Pointer;
  dep_008FF89C: Boolean;
  dep_008FF89D: Boolean;
procedure dep_00409A38;
procedure dep_00409D48;
procedure dep_00409EFC;
procedure dep_00402F1C(var R: TR12);
procedure dep_00402F38(var P: Pointer);
procedure sub_0040AAB0;
implementation
procedure dep_00409A38; begin end;
procedure dep_00409D48; begin end;
procedure dep_00409EFC; begin end;
procedure dep_00402F1C(var R: TR12); begin end;
procedure dep_00402F38(var P: Pointer); begin end;
procedure sub_0040AAB0;
begin
  if not dep_008FF89C then begin
    dep_008FF890 := @dep_00409A38;
    dep_008FF894 := @dep_00409D48;
    dep_008FF898 := @dep_00409EFC;
    dep_008FF89D := True;
    dep_00402F1C(dep_008FF884);
    dep_00402F38(dep_008FF890);
    dep_008FF89C := True;
  end;
end;
end.
