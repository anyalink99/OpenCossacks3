library StockProbe;
uses
  math in '..\pascal-fast-rtl-108\Math.pas',
  typinfo in '..\pascal-fast-rtl-108\TypInfo.pas';

var
  Arg0: Double;
  Arg1: Single;
  Arg2: Extended;
  Arg3: Integer;
  Arg4: Int64;
  Arg5: TObject;
  Arg6: string;
  Arg7: TTypeKinds;
  Arg8: TClass;
  Arg9: PTypeInfo;
  Arg10: PPropInfo;
  Arg11: Longint;
  Arg12: Variant;
  Arg13: TMethod;

procedure Keep;
begin
  math.IsNan(Arg0);
  math.IsNan(Arg1);
  math.IsNan(Arg2);
  math.Min(Arg3, Arg3);
  math.Min(Arg4, Arg4);
  math.Min(Arg1, Arg1);
  math.Min(Arg0, Arg0);
  math.Min(Arg2, Arg2);
  math.Max(Arg3, Arg3);
  math.Max(Arg4, Arg4);
  math.Max(Arg1, Arg1);
  math.Max(Arg0, Arg0);
  math.Max(Arg2, Arg2);
  math.Sign(Arg3);
  math.Sign(Arg4);
  math.Sign(Arg0);
  math.InRange(Arg3, Arg3, Arg3);
  math.InRange(Arg4, Arg4, Arg4);
  math.InRange(Arg0, Arg0, Arg0);
  typinfo.GetPropInfo(Arg5, Arg6, Arg7);
  typinfo.GetPropInfo(Arg8, Arg6, Arg7);
  typinfo.GetPropInfo(Arg9, Arg6);
  typinfo.GetPropInfo(Arg9, Arg6, Arg7);
  typinfo.IsStoredProp(Arg5, Arg6);
  typinfo.IsStoredProp(Arg5, Arg10);
  typinfo.GetOrdProp(Arg5, Arg6);
  typinfo.GetOrdProp(Arg5, Arg10);
  typinfo.SetOrdProp(Arg5, Arg6, Arg11);
  typinfo.SetOrdProp(Arg5, Arg10, Arg11);
  typinfo.GetVariantProp(Arg5, Arg6);
  typinfo.GetVariantProp(Arg5, Arg10);
  typinfo.SetVariantProp(Arg5, Arg6, Arg12);
  typinfo.SetVariantProp(Arg5, Arg10, Arg12);
  typinfo.GetMethodProp(Arg5, Arg6);
  typinfo.GetMethodProp(Arg5, Arg10);
  typinfo.SetMethodProp(Arg5, Arg6, Arg13);
  typinfo.SetMethodProp(Arg5, Arg10, Arg13);
  typinfo.GetInt64Prop(Arg5, Arg6);
  typinfo.GetInt64Prop(Arg5, Arg10);
  typinfo.SetInt64Prop(Arg5, Arg6, Arg4);
  typinfo.SetInt64Prop(Arg5, Arg10, Arg4);
end;
exports Keep;
begin
end.
