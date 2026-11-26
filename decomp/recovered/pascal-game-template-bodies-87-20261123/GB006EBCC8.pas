unit GB006EBCC8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TI = class(TObject)
  F4: Integer;
  Pad0: array[0..$10-8-1] of Byte;
  F10: Integer;
  Pad1: array[0..$1C-$14-1] of Byte;
  F1C: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
  procedure M;
end;
procedure dep_004AFBBC(A: Integer; P: Pointer); stdcall;
procedure dep_004AFC6C(A: Integer); stdcall;
procedure dep_004AFCA4(P: Pointer); stdcall;
procedure dep_004AFE9C(P: Pointer); stdcall;
procedure dep_004AFCD4; stdcall;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure dep_004AFBBC(A: Integer; P: Pointer); begin end;
procedure dep_004AFC6C(A: Integer); begin end;
procedure dep_004AFCA4(P: Pointer); begin end;
procedure dep_004AFE9C(P: Pointer); begin end;
procedure dep_004AFCD4; begin end;
procedure TX.M;
var C: TV4; I: Integer; X: TI;
begin
  dep_004AFBBC($B00, @C);
  dep_004AFC6C(1);
  for I := F48.FC - 1 downto 0 do begin
    X := F48.dep_0089DF30(I);
    dep_004AFCA4(@X.F1C);
    dep_004AFE9C(@X.F4);
    dep_004AFE9C(@X.F10);
  end;
  dep_004AFCD4;
  dep_004AFCA4(@C);
end;
end.
