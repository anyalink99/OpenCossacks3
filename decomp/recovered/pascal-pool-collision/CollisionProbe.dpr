library CollisionProbe;
uses C3PoolCollision;
var P:TPool;C:TCell;M:TMask;B:Boolean;
begin C:=TCell.Create;P:=TPool.Create(0,0);P.Clear;P.ResetLabels;B:=P.Blocked(0,0);P.Refresh;P.SetLabel(0,0,0);P.ApplyMask(M,0,0,0,0);P.RefreshRect(0,0,0,0);B:=P.GetBlocked(0,0);P.Resize(0,0);end.
