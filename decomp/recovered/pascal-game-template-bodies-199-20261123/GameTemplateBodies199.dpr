library GameTemplateBodies199;
uses
  GB0040342C,
  GB0040343C,
  GB0040346C,
  GB00403B84,
  GB00405130,
  GB00405AB0,
  GB00405C60,
  GB004066AC;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB0040342C._SIN;
  Keep[1] := @GB0040343C._FRAC;
  Keep[2] := @GB0040346C._TRUNC;
  Keep[3] := @GB00403B84._ReadLString;
  Keep[4] := @GB00405130._InitWideStrings;
  Keep[5] := @GB00405AB0._LStrOfChar;
  Keep[6] := @GB00405C60._WStrFromWChar;
  Keep[7] := @GB004066AC._Dispose;
end.
