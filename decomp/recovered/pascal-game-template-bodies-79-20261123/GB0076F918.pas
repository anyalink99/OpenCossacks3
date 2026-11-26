unit GB0076F918;
interface
type
TEv = procedure of object;
{$A1}
TR = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  Pad1: array[0..$B0-$10-1] of Byte;
  FB0: Integer;
  Pad2: array[0..$130-$B4-1] of Byte;
  F130: TEv;
  F138: TEv;
  Pad3: array[0..$174-$140-1] of Byte;
  F174: AnsiString;
  Pad4: array[0..$228-$178-1] of Byte;
  F228: TEv;
  F230: TEv;
  F238: TEv;
  Pad5: array[0..$288-$240-1] of Byte;
  F288: TEv;
  F290: TEv;
  F298: TEv;
end;
{$A8}
T268 = class(TObject)
  function dep_0057E75C(B: TObject; P: Integer): TR;
end;
TX = class(TObject)
  Pad0: array[0..$268-$4-1] of Byte;
  F268: T268;
  Pad1: array[0..$274-$26C-1] of Byte;
  F274: Integer;
  procedure dep_0076D868;
  procedure dep_0076DACC;
  procedure dep_0076DD38;
  procedure dep_0076DFB4;
  procedure dep_0076E0CC;
  procedure dep_0076E318;
  procedure dep_0076E470;
  procedure dep_0076E5C8;
  function sub_0076F918(P: Integer; const S: AnsiString; A: Integer; B: TObject): TR;
end;
implementation
function T268.dep_0057E75C(B: TObject; P: Integer): TR; begin Result := nil; end;
procedure TX.dep_0076D868; begin end;
procedure TX.dep_0076DACC; begin end;
procedure TX.dep_0076DD38; begin end;
procedure TX.dep_0076DFB4; begin end;
procedure TX.dep_0076E0CC; begin end;
procedure TX.dep_0076E318; begin end;
procedure TX.dep_0076E470; begin end;
procedure TX.dep_0076E5C8; begin end;
function TX.sub_0076F918(P: Integer; const S: AnsiString; A: Integer; B: TObject): TR;
begin
  if (F268 <> nil) and (B <> nil) then
  begin
    Result := F268.dep_0057E75C(B, P);
    Result.F290 := dep_0076D868;
    Result.F288 := dep_0076DACC;
    Result.F298 := dep_0076DD38;
    Result.F130 := dep_0076DFB4;
    Result.F138 := dep_0076E0CC;
    Result.F174 := S;
    Result.F228 := dep_0076E318;
    Result.F230 := dep_0076E470;
    Result.F238 := dep_0076E5C8;
    if Result.FB0 < 1 then Result.FB0 := F274;
    Result.FC := A;
  end
  else
    Result := nil;
end;
end.
