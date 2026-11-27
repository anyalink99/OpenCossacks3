library GameTemplateBodies126;
uses
  GB00868138,
  GB0086835C,
  GB00677F98;
var Keep: array[0..8] of Pointer;
begin
  Keep[0] := @GB00868138.TX.sub_00868138;
  Keep[1] := @GB0086835C.TX.sub_0086835C;
  Keep[2] := @GB00677F98.sub_00677F98;
  Keep[3] := Pointer(GB00868138.TC008670D4);
  Keep[4] := Pointer(GB0086835C.TC008670D4);
  Keep[5] := Pointer(GB00677F98.TC005F4650);
  Keep[6] := Pointer(GB00677F98.TC005A8E28);
  Keep[7] := Pointer(GB00677F98.TC005A7CC0);
  Keep[8] := Pointer(GB00677F98.TC005F4458);
end.
