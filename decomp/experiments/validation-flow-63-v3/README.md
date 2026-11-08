# Guarded log location adapter

Use `driver.py validate` with the same arguments as the unchanged v2 driver.
The existing guarded protocol writes command logs in its checkout root. Epoch62
correctly refuses those new root inputs. This operational adapter relocates only
that log destination to the checkout's ignored `.local`, which setup creates.

The original source hash is checked by the unchanged short-path adapter. The
entire AST is compared after reversing the single log-location edit; the same
audited short directory name is then applied. All claim, current-upstream,
clean-HEAD, interval, command execution, exit status, receipt and final freshness
checks remain. A changed original protocol is rejected, including a trailing
newline. No checker, frozen evidence or preservation rule is modified.

The v2 driver still supplies the same four validation commands and authenticated
epoch context. This adapter changes no proof result or source coverage. Logs,
machine profiles and launchers remain local. Historical and new obligations keep
their existing execution and cache rules.
