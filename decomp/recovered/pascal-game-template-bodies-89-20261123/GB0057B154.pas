unit GB0057B154;
//SYM TX.sub_0057B154
interface
type
TX = class(TObject)
  Pad0: array[0..$65-5] of Byte;
  F65: Boolean;
  Pad1: array[0..1] of Byte;
  F68: Integer;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v38(P: TObject); virtual; abstract;
  procedure sub_0057B154;
end;
implementation
procedure TX.sub_0057B154;
begin
  Dec(F68);
  if F68 = 0 then begin
    if F65 then v38(Self);
  end else if F68 < 0 then F68 := 0;
end;
end.
