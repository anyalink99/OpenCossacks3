library PlayerRestoreProbe;uses C3PlayerRestore;procedure Force;begin TPlayers(nil).Prepare;TPlayers(nil).Finish;end;exports Force;begin end.
