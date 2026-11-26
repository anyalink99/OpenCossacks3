//877624 148 OSWObjects.sub_00877624 TX.sub_00877624
unit GB00877624;
interface
type
TGL = record A, B: Integer; end;
PGL = ^TGL;
TCtx = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: PGL;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$B8-$4-1] of Byte;
  FB8: Single;
  FBC: Integer;
  FC0: Word;
  Pad1: array[0..$C4-$C2-1] of Byte;
  FC4: array[0..3] of Single;
  FD4: Boolean;
  FD5: Boolean;
  FD6: Boolean;
  FD7: Boolean;
  FD8: Boolean;
  FD9: Boolean;
  procedure sub_00877624(P: TCtx);
end;
{$A8}
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_0088FBC0(const G: TGL; V: Single);
procedure dep_0088F0E0(const G: TGL; K: Byte; B: Boolean);
procedure dep_0088FBE8(const G: TGL; V: Integer);
procedure dep_0088FC08(const G: TGL; V: Word);
procedure dep_0088FB78(const G: TGL; A, B: Boolean);
implementation
procedure dep_004AFCA4(P: Pointer); stdcall; begin end;
procedure dep_0088FBC0(const G: TGL; V: Single); begin end;
procedure dep_0088F0E0(const G: TGL; K: Byte; B: Boolean); begin end;
procedure dep_0088FBE8(const G: TGL; V: Integer); begin end;
procedure dep_0088FC08(const G: TGL; V: Word); begin end;
procedure dep_0088FB78(const G: TGL; A, B: Boolean); begin end;
procedure TX.sub_00877624(P: TCtx);
begin
  dep_004AFCA4(@FC4);
  dep_0088FBC0(P.F64^, FB8);
  dep_0088F0E0(P.F64^, 9, FD7);
  dep_0088FBE8(P.F64^, FBC);
  dep_0088FC08(P.F64^, FC0);
  dep_0088F0E0(P.F64^, 2, FD9);
  dep_0088FB78(P.F64^, FD4, FD5);
  dep_0088F0E0(P.F64^, 10, FD8);
  dep_0088F0E0(P.F64^, 8, FD6);
end;
end.
