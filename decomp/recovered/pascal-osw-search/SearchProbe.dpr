library SearchProbe;
uses C3OSWSearch;
procedure Retain(N:TOSWNodeMethods;K:AnsiString);
begin N.CopyFrom(N,True);N.FindExtended(K);end;
exports EnumIndex,EnumNode,NodeEnabled,HasChar,Retain;
begin end.
