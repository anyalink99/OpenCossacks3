unit GB004D14F4;
interface
type TRect = record L, T, R, B: Integer; end;
TD004C2214 = class(TObject)
  constructor dep_004C2214;
  procedure dep_004C26F8(A: Integer);
  procedure dep_004C272C(A: Integer);
  procedure dep_004C2B68(const R: TRect);
end;
TD004C2214C = class of TD004C2214;
TS = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure dep_004C0464;
  procedure dep_004C04C8;
end;
TW = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TS;
  Pad1: array[0..$108-$24-1] of Byte;
  F108: Integer;
  F10C: Integer;
  Pad2: array[0..$13C-$110-1] of Byte;
  F13C: TW;
  function sub_004D14F4: TD004C2214;
end;
var dep_004C1FAC: TD004C2214C;
function dep_004236A8(L, T, R, B: Integer): TRect;

implementation
constructor TD004C2214.dep_004C2214; begin end;
procedure TD004C2214.dep_004C26F8(A: Integer); begin end;
procedure TD004C2214.dep_004C272C(A: Integer); begin end;
procedure TD004C2214.dep_004C2B68(const R: TRect); begin end;
procedure TS.dep_004C0464; begin end;
procedure TS.dep_004C04C8; begin end;
function dep_004236A8(L, T, R, B: Integer): TRect; begin end;
function TX.sub_004D14F4: TD004C2214;
var SA: Pointer absolute Self;
begin
  Result := dep_004C1FAC.dep_004C2214;
  Result.dep_004C26F8(F108);
  Result.dep_004C272C(F10C);
  if (F13C <> nil) and (F13C.F5C <> nil) then
  begin
    F20.dep_004C0464;
    F20.V11;
    try
      Result.dep_004C2B68(dep_004236A8(0, 0, F108, F10C));
    finally
      F20.dep_004C04C8;
    end;
  end;
end;
end.
