unit GB0059B2B4;
interface
type
TW0059B2B4_0 = class;
TV0059B2B4 = class;
TW0059B2B4_2 = class;
TW0059B2B4_0 = class(TObject)
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008967B4(const P0: AnsiString; P1: Byte): Integer;
  function dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV0059B2B4 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW0059B2B4_2;
  Pad1: array[0..15] of Byte;
  FB8: Single;
  FBC: Single;
  FC0: Single;
  FC4: Single;
  FC8: Single;
  FCC: Single;
  FD0: Single;
  FD4: Single;
  procedure dep_0059B22C(P0: Integer);
  procedure dep_0059B504(const P0: AnsiString);
  procedure sub_0059B2B4(A: TW0059B2B4_0; B: Integer);
end;
TW0059B2B4_2 = class(TObject)
  procedure dep_008776B8(P0: Integer);
end;
implementation
function TW0059B2B4_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
function TW0059B2B4_0.dep_008967B4(const P0: AnsiString; P1: Byte): Integer;
begin Result := 0; end;
function TW0059B2B4_0.dep_00896BAC(const P0: AnsiString; P1: Integer): AnsiString;
begin Result := ''; end;
function TW0059B2B4_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV0059B2B4.dep_0059B22C(P0: Integer);
begin end;
procedure TV0059B2B4.dep_0059B504(const P0: AnsiString);
begin end;
procedure TW0059B2B4_2.dep_008776B8(P0: Integer);
begin end;
procedure TV0059B2B4.sub_0059B2B4(A: TW0059B2B4_0; B: Integer);
begin
  if A = nil then Exit;
  FB8 := A.dep_00896B1C('ArrowWidth', 0.10000000149011612);
  FBC := A.dep_00896B1C('ArrowHeight', 0.30000001192092896);
  FC0 := A.dep_00896B1C('ArrowThickBase', 0.05000000074505806);
  FC4 := A.dep_00896B1C('ArrowThickMiddle', 0.05000000074505806);
  FC8 := A.dep_00896B1C('ArrowThickTop', 0.05000000074505806);
  FCC := A.dep_00896B1C('ArrowMaterialWidth', 1.0);
  FD0 := A.dep_00896B1C('ArrowOffsetBase', 0.05000000074505806);
  FD4 := A.dep_00896B1C('ArrowOffsetTop', 0.05000000074505806);
  dep_0059B22C(A.dep_008967B4('Procedural', 1));
  dep_0059B504(A.dep_00896BAC('MaterialName', 0));
  FA4.dep_008776B8(A.dep_008959F8('LineSetup'));
end;
end.
