unit GB00811468;
interface
type
TR = record A, B, C: Single; end;
TC = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Pointer;
  Pad1: array[0..$54-$3C-1] of Byte;
  F54: Byte;
  Pad2: array[0..$18C-$55-1] of Byte;
  F18C: TR;
  F198: TR;
  procedure dep_004C9F24;
  procedure dep_00815A78(P: Integer; var A: TR; var B: TR);
end;
TX = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TC;
  procedure sub_00811468(P: Integer);
end;
procedure dep_004AFDCC; stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004AFDBC; stdcall;
implementation
procedure TC.dep_004C9F24; begin end;
procedure TC.dep_00815A78(P: Integer; var A: TR; var B: TR); begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure TX.sub_00811468(P: Integer);
begin
  dep_004AFDCC;
  if FCC.F54 and 1 <> 0 then FCC.dep_004C9F24;
  dep_004AFD7C(FCC.F38);
  FCC.dep_00815A78(P, FCC.F18C, FCC.F198);
  dep_004AFDBC;
end;
end.
