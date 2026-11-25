unit GB00877478;
interface
type
TS = set of 0..7;
TSt = record
  Pad0: array[0..$8C-1] of Byte;
  F8C: TS;
  F8D: TS;
  Pad1: array[0..$131-$8E-1] of Byte;
  F131: Byte;
  F132: Byte;
  F133: Byte;
  F134: Integer;
  F138: Integer;
  F13C: Word;
end;
PSt = ^TSt;
TA = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PSt;
end;
TM = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Single;
  function dep_004E9BEC: Integer;
end;
TV00877478 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TM;
  FAC: Word;
  Pad1: array[0..1] of Byte;
  FB0: Single;
  FB4: Boolean;
  Pad2: array[0..2] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Word;
  Pad3: array[0..1] of Byte;
  FC4: Integer;
  Pad4: array[0..$D4-$C8-1] of Byte;
  FD4: Byte;
  FD5: Byte;
  FD6: Boolean;
  FD7: Boolean;
  FD8: Boolean;
  FD9: Boolean;
  procedure sub_00877478(A: TA);
end;
procedure dep_0088EFE8(var S: TSt; B: Byte);
procedure dep_0088EF90(var S: TSt; B: Byte);
procedure dep_0088FB78(var S: TSt; A, B: Byte);
procedure dep_0088FBE8(var S: TSt; I: Integer);
procedure dep_0088FC08(var S: TSt; W: Word);
procedure dep_0088FBC0(var S: TSt; F: Single);
procedure dep_004AFBBC(P: Cardinal; Q: Pointer); stdcall;
procedure dep_004AFCA4(I: Integer); stdcall;
procedure dep_004AFC94(I: Integer); stdcall;
implementation
procedure dep_0088EFE8(var S: TSt; B: Byte); begin end;
procedure dep_0088EF90(var S: TSt; B: Byte); begin end;
procedure dep_0088FB78(var S: TSt; A, B: Byte); begin end;
procedure dep_0088FBE8(var S: TSt; I: Integer); begin end;
procedure dep_0088FC08(var S: TSt; W: Word); begin end;
procedure dep_0088FBC0(var S: TSt; F: Single); begin end;
function TM.dep_004E9BEC: Integer; begin Result := 0; end;
procedure dep_004AFBBC(P: Cardinal; Q: Pointer); stdcall; begin end;
procedure dep_004AFCA4(I: Integer); stdcall; begin end;
procedure dep_004AFC94(I: Integer); stdcall; begin end;
procedure TV00877478.sub_00877478(A: TA);
begin
  FD6 := 0 in A.F64^.F8D;
  FD8 := 2 in A.F64^.F8D;
  FD9 := 2 in A.F64^.F8C;
  FD4 := A.F64^.F131;
  FD5 := A.F64^.F133;
  FC0 := A.F64^.F13C;
  FBC := A.F64^.F138;
  FD7 := 1 in A.F64^.F8D;
  FB8 := A.F64^.F134;
  dep_004AFBBC($B00, @FC4);
  dep_0088EFE8(A.F64^, 8);
  if FAC <> $FFFF then
  begin
    dep_0088EF90(A.F64^, $A);
    dep_0088EF90(A.F64^, 2);
    dep_0088FB78(A.F64^, 6, 7);
    dep_0088FBE8(A.F64^, 1);
    dep_0088FC08(A.F64^, FAC);
  end
  else
    dep_0088EFE8(A.F64^, $A);
  if FB4 then
  begin
    dep_0088EF90(A.F64^, 9);
    dep_0088EF90(A.F64^, 2);
    dep_0088FB78(A.F64^, 6, 7);
  end
  else
    dep_0088EFE8(A.F64^, 9);
  dep_0088FBC0(A.F64^, FB0);
  if FA8.F24 <> 1 then
  begin
    if not FB4 then
    begin
      dep_0088EF90(A.F64^, 2);
      dep_0088FB78(A.F64^, 6, 7);
    end;
    dep_004AFCA4(FA8.dep_004E9BEC);
  end
  else
    dep_004AFC94(FA8.dep_004E9BEC);
end;
end.
