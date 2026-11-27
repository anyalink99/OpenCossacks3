unit GB0059DE20e;
interface
type
TE = class(TObject)
  Pad: array[0..$50-4-1] of Byte;
  F50: Pointer;
  procedure dep_004CFEF4;
  procedure dep_004CFEF8;
end;
TBase = class(TObject)
  procedure dep_004CBF58(A, B: Integer; C: Boolean);
end;
{$A1}
TX = class(TBase)
  Pad: array[0..$5C-4-1] of Byte;
  F5C: TE;
  Pad2: array[0..$A0-$60-1] of Byte;
  FA0: Boolean;
  FA1: Boolean;
  procedure dep_0059D330;
  procedure sub_0059DE20(A, B: Integer; C: Boolean);
end;
{$A8}
implementation
procedure TE.dep_004CFEF4; begin end;
procedure TE.dep_004CFEF8; begin end;
procedure TBase.dep_004CBF58(A, B: Integer; C: Boolean); begin end;
procedure TX.dep_0059D330; begin end;
procedure TX.sub_0059DE20(A, B: Integer; C: Boolean);
begin
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  B := B;
  A := A;
  A := A;
  A := A;
  A := A;
  A := A;
  A := A;
  A := A;
  A := A;
  A := A;
  if FA1 and (F5C <> nil) and (F5C.F50 <> nil) then
  begin
    F5C.dep_004CFEF4;
    dep_0059D330;
    F5C.dep_004CFEF8;
  end;
  if FA0 then
    inherited dep_004CBF58(A * 1, B, C);
end;
end.
