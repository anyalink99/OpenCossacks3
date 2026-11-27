unit GB007793EC;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TD = class(TObject)
  procedure dep_0059C704(X, Y: Integer; A1, A2, A3: Byte; const C: TVec4; A5: Byte; P: Single);
end;
T114 = class(TObject)
  Pad: array[0..$CF] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  Pad: array[0..$A3] of Byte;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TD;
  Pad2: array[0..$113-$C8] of Byte;
  F114: T114;
  F118: Single;
  procedure sub_007793EC(B1, B2: Byte; X, Y: Single; C: TVec4; B3, B4: Byte; P: Single);
end;
implementation
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A6AA0(S: Single): Integer; begin Result := 0; end;
procedure TD.dep_0059C704(X, Y: Integer; A1, A2, A3: Byte; const C: TVec4; A5: Byte; P: Single); begin end;
procedure TX.sub_007793EC(B1, B2: Byte; X, Y: Single; C: TVec4; B3, B4: Byte; P: Single);
var IX, IY: Integer;
begin
  if F114 <> nil then
  begin
  IX := dep_004A6AA0(X * 2 + F114.FD4 + dep_004A698C(F118 * 2));
  IY := dep_004A6AA0(Y * 2 - F114.FD8);
  FA8.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(X * 2 + F114.FD4);
  IY := dep_004A6AA0(Y * 2 - F114.FD8);
  FAC.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(X * 2 - F114.FD4);
  IY := dep_004A6AA0(Y * 2 - F114.FD8);
  FB0.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(dep_004A698C(F118 * 2) + (X * 2 + F114.FD4));
  IY := dep_004A6AA0(Y * 2 + F114.FD8);
  FB4.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(X * 2 - F114.FD4);
  IY := dep_004A6AA0(Y * 2 + F114.FD8);
  FB8.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(dep_004A698C(F118 * 2) + (X * 2 + F114.FD4));
  IY := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
  FBC.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(X * 2 + F114.FD4);
  IY := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
  FC0.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  IX := dep_004A6AA0(X * 2 - F114.FD4);
  IY := dep_004A6AA0(dep_004A698C(F118 * 2) + (Y * 2 + F114.FD8));
  FC4.dep_0059C704(IX, IY, B3, B4, B1, C, B2, P);
  end;
end;
end.
