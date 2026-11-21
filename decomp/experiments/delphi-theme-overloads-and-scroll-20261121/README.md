# Delphi theme overloads and SynEdit scrolling

Two scoped Delphi probes produce five bodies and 3,014 unique installed
bytes, including 1,988 outside the historical index. The source covers
`TThemeServices.GetElementDetails` for tabs, track bars and windows, plus
the horizontal and vertical SynEdit scroll message handlers.

Detailed MAP lines preserve all three full overload declarations. The tab
and window overloads have exact accepted callers. The TrackBar overload has
a paired dynamic message slot and the same typed `ttbThumbTics` input and
details output at both call sites. The retained parameterless
`GetScrollHint` routine is paired at both vertical-scroll calls and carries
no byte credit.

Run `verify.py` for fresh Pascal/MAP, ownership, ABI, complete guarded
dispatch graphs, relocation and exact replay. The source-edit and runtime
stages remain pending.
