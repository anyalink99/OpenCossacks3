# C3Agent playtest NN - matchup

- Date:
- Result: in progress / victory / defeat / aborted
- Human player slot:
- Agent nation:
- Enemy players:
- Map/settings/fog:
- `c3agent.exe` commit/hash:
- Controller protocol:

This file belongs only to this match. Do not add later-match events here.

## Technical prelude

Game/controller startup, injection version, errors before the match, and any
human actions required to establish the test.

## Timeline and decisions

Record important game-time checkpoints, observations, intended plan, commands,
and verified outcomes. Routine repeated orders can be summarized by phase.

## User corrections

Record every fact or strategic correction supplied by the user and the state
that prompted it.

## Agent mistakes

For every mistake include:

- observed state;
- decision and command;
- why it was wrong;
- game consequence;
- recovery;
- code, telemetry, or playbook change that should prevent recurrence.

## Engine and MCP behavior

Crashes, hangs, rejected commands, commands accepted but not queued/executed,
unexpected native mechanics, stale handles, performance, and missing state.

Record `poll_events` evidence for attack/capture alarms, famine, rebellion,
missing resources/ammunition, and whether the controller reacted before the
condition caused losses.

## Economy and production

Opening, worker distribution, housing, Mines, trades, production queues,
building-cost comparisons, research, resource bottlenecks, and verification
that every completed production building received a useful infinite queue.

## Combat

Army composition, staging, engagements, Mine capture, siege capability,
reinforcement behavior, and enemy elimination.

## Result and evidence

Final `session_state.match_result`, game time, surviving state, and human
confirmation when applicable.

## Requirements for the next revision

Prioritized changes to MCP code, microcontroller alerts, strategy instructions,
and the next live test.
