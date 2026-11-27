unit GB00815A78jpa;
interface
type
TA = class(TObject)
  F4: Pointer;
  F8: Pointer;
end;
TB = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  Pad1: array[0..$AC-$A4-1] of Byte;
  FAC: Pointer;
  Pad2: array[0..$17C-$B0-1] of Byte;
  F17C: TB;
  procedure dep_00816F70(A, B: Integer; P: Integer);
  procedure dep_00816258(A, B: Integer; P: Integer);
  procedure sub_00815A78(A, B: Integer; P: Integer);
end;
implementation
procedure TX.dep_00816F70(A, B: Integer; P: Integer); begin end;
procedure TX.dep_00816258(A, B: Integer; P: Integer); begin end;
procedure TX.sub_00815A78(A, B: Integer; P: Integer);
begin
  P := P;
    if (FA0 <> nil) and (FA0.F4 <> nil) and (FA0.F8 <> nil) and (FAC <> nil) then
        if F17C.FA8 then
          dep_00816F70(A, B, P)
        else
          dep_00816258(A, B, P);
end;
end.
