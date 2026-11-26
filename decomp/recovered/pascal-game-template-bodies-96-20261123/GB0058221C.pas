unit GB0058221C;
//va=58221C
//size=34
//sym=TX.sub_0058221C
//keep=@TX.sub_0058221C
//kc=TC004C86F8
interface
type
TC004C86F8 = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: Integer;
end;
TX = class(TObject)
  procedure dep_00581C48(A: Integer; var P: TObject);
  procedure sub_0058221C(A: Integer; var P: TObject);
end;
implementation
procedure TX.dep_00581C48(A: Integer; var P: TObject); begin end;
procedure TX.sub_0058221C(A: Integer; var P: TObject);
begin
  dep_00581C48((P as TC004C86F8).F50, P);
end;
end.
