unit SpatialSortPasses91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialPasses91;
type
 TSortChildren91=class(TObject)Reserved:Integer;Items:PSpatialPassChildren91;Count:Integer;end;
 TSpatialSortPasses91=class(TObject)
  Gap004:array[0..191]of Byte;Children:TSortChildren91;
  Gap0C8:array[0..143]of Byte;Objects:TSpatialPassObjects91;Distances:TSpatialPassDistances91;
  function ChildCount:Integer;
  procedure ProcessA(const Context:TSpatialPassContext91);
 end;
implementation
function TSpatialSortPasses91.ChildCount:Integer;begin raise Exception.Create('Native scene child count');end;
procedure TSpatialSortPasses91.ProcessA(const Context:TSpatialPassContext91);
var I:Integer;Child:TSpatialPassChild91;
begin
 case Context.SortMode of
  1:for I:=Children.Count-1 downto 0 do with Children.Items^[I]do if Owner.Visible then PassA(Context);
  2..4:begin
   if ChildCount+Children.Count>Distances.Capacity then begin
    I:=ChildCount+Children.Count;Distances.Capacity:=I;Objects.Reserve:=I;
   end;
   case Context.SortMode of
    3:for I:=Children.Count-1 downto 0 do begin
     Child:=Children.Items^[I];
     if Child.Owner.Visible then
      if not Child.Owner.Deferred then Child.PassA(Context)
      else begin Objects.Add(Child.Owner);Distances.Add(Child.Distance(Context.Position)+1);end;
    end;
    2:for I:=Children.Count-1 downto 0 do begin
     Child:=Children.Items^[I];
     if Child.Owner.Visible then begin Objects.Add(Child.Owner);Distances.Add(Child.Distance(Context.Position)+1);end;
    end;
    4:for I:=Children.Count-1 downto 0 do begin
     Child:=Children.Items^[I];
     if Child.Owner.Visible then begin Objects.Add(Child.Owner);Distances.Add(-1-Child.Distance(Context.Position));end;
    end;
   end;
  end;
 end;
end;
end.
