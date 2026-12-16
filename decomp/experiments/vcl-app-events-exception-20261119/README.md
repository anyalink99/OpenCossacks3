# VCL AppEvnts Exception Filter

`TCustomApplicationEvents.DoException` is installed totaling 47 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay are verified. A separate [DPR](../../recovered/pascal-vcl-app-events-20261119/VCLAppEventsProbe.dpr) explicitly retains the weak class `EAbort` so the handler's reference resolves to a verified VMT. [Bounds](forecast.json) · [Proofs](proof.json)

The handler receives a borrowed exception reference. For `EAbort`, it skips the event. For other exceptions, it invokes the assigned `OnException` handler if present.

After editing, build the [full EXE](../../recovered/README.md). Test normal exception delivery, `EAbort` filtering, and the unassigned-handler case. These checks remain pending.
