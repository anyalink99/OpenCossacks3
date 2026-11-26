unit GB00534E78;
interface
type
TQ = packed record Pad: array[0..$14] of Byte; F15: Integer; F19: Integer; end;
PQ = ^TQ;
TW = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: PQ;
end;
TX = class(TObject)
  Pad: array[0..$3C-5] of Byte;
  F3C: TW;
  procedure dep_00534ED0(P: Pointer; const Args: array of const);
  procedure sub_00534E78(P: Pointer; const S, T: AnsiString);
end;
implementation
procedure TX.dep_00534ED0(P: Pointer; const Args: array of const); begin end;
procedure TX.sub_00534E78(P: Pointer; const S, T: AnsiString);
begin
  dep_00534ED0(P, [F3C.F24^.F19, F3C.F24^.F15, S, T]);
end;
end.
