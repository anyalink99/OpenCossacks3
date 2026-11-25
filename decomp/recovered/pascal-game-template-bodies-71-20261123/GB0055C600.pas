unit GB0055C600;
{$G+}
interface
uses GC0055C600;
type
TW8 = class(TObject)
  Pad0: array[0..96] of Byte;
  F65: Byte;
  F66: Byte;
end;
TWC = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004C06C0;
end;
TV0055C600 = class(TObject)
  F4: Integer;
  F8: TW8;
  FC: TWC;
  procedure sub_0055C600;
end;
var dep_008F62B4: array[0..1] of Integer; dep_008F62BC: array[0..4] of Integer; dep_008F62D0: array[0..255] of Integer;
procedure dep_004AFB0C(T, Id: Integer); stdcall;
procedure dep_004AFC4C(T, P, V: Integer); stdcall;
function dep_004A698C(S: Single): Integer;
implementation
procedure TWC.dep_004C06C0; begin end;
procedure dep_004AFB0C(T, Id: Integer); stdcall; begin end;
procedure dep_004AFC4C(T, P, V: Integer); stdcall; begin end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
procedure TV0055C600.sub_0055C600;
var M: Integer;
begin
  if FC.F8 = 0 then begin
    FC.dep_004C06C0;
    dep_004AFB0C($DE1, FC.F8);
    if dep_00901BA9 then M := $812F else M := $2900;
    dep_004AFC4C($DE1, $2802, M);
    dep_004AFC4C($DE1, $2803, M);
    dep_004AFC4C($DE1, $2801, dep_008F62BC[F8.F66]);
    dep_004AFC4C($DE1, $2800, dep_008F62B4[F8.F65]);
    if dep_00901BAD and (dep_008F4C8C > 0) and (dep_008F5AAC <> 0) then
      if dep_008F62D0[dep_008F5AAC] <= dep_008F4C8C then
        dep_004AFC4C($DE1, $84FE, dep_008F62D0[dep_008F5AAC])
      else
        dep_004AFC4C($DE1, $84FE, dep_004A698C(dep_008F4C8C));
  end;
end;
end.
