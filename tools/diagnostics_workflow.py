#!/usr/bin/env python3
"""Shared task board for script-error diagnostics; never publishes product code.

Uses the existing recovery-coordination Git transaction and owner capabilities.
Native VA ownership and source acceptance remain with tools/recovery.py.
"""
import argparse
import copy
import json
import secrets
import subprocess
import sys
import uuid
from pathlib import Path, PurePosixPath

from recovery_coordination import Repository, Refusal, digest, encoded, now

KEY = 'diagnostics_script_errors_v1'
PREFIX = 'diagnostics:script-errors:v1:'
PLAN = 'docs/SCRIPT_ERROR_DIAGNOSTICS_ROADMAP.md'
GUIDE = 'docs/DIAGNOSTICS_COORDINATION.md'


def spec(title, dependencies, area, coordinator=False):
    return dict(title=title, dependencies=dependencies, resources=[PREFIX + area],
                coordinator_only=coordinator)


TASKS = {
    'G0': spec('Shared formats, ABI and integration contracts', [], 'contracts', True),
    'A0': spec('Static research: source loading, includes and mods', [], 'source'),
    'B0': spec('Static research: code offsets and generation lifetime', [], 'code'),
    'A': spec('Source provenance and merged-text map', ['G0', 'A0'], 'source'),
    'B': spec('Final instruction map and generation registry', ['G0', 'B0'], 'code'),
    'C': spec('Exception capture and report persistence', ['G0'], 'capture'),
    'D': spec('Offline resolver and mixed stack', ['G0'], 'resolve'),
    'E': spec('Recovered Pascal line maps', ['G0'], 'pascal'),
    'I': spec('Combined static integration of script diagnostics', ['A', 'B', 'C', 'D'], 'integration', True),
}
DEFINITION_HASH = digest(encoded(TASKS))


def require(condition, code, message):
    if not condition:
        raise Refusal(code, message)


def note(value):
    require(bool(value and value.strip()), 'empty_note', 'Supply a nonempty explanation')
    return value.strip()


class Workflow:
    def __init__(self, repo):
        self.repo = repo

    def board(self, state):
        require(KEY in state, 'not_initialized', 'Integrator must initialize the diagnostics board')
        board = state[KEY]
        require(board.get('schema') == 1 and board.get('definition_sha256') == DEFINITION_HASH,
                'workflow_version', 'Fetch the coordinator tool version recorded by this board')
        return board

    def claim_row(self, state, identity, owned=True):
        row = next((r for r in state['claims'] if r['id'] == identity), None)
        require(row is not None, 'unknown_claim', str(identity))
        require(row['status'] == 'active', 'inactive_claim', 'Claim is ' + row['status'])
        if owned:
            self.repo.owner(row, identity)
        return row

    def coordinator(self, state, board):
        return self.claim_row(state, board['coordinator_claim'])

    def capability(self, actor, title, resources):
        actor = note(actor)
        identity, token = str(uuid.uuid4()), secrets.token_hex(32)
        self.repo.token_path(identity).write_bytes(encoded({'id': identity, 'token': token}))
        return dict(id=identity, actor=actor, task=title, targets=[], resources=resources,
                    status='active', created_at=now(), renewed_at=now(),
                    owner_token_sha256=digest(token.encode()), ownership_note='Diagnostics workflow resource only')

    def register(self, state, base, accepted, row):
        # Ordinary resource claims see these locks too. They grant no native intervals.
        for other in state['claims']:
            if other['status'] in ('active', 'publishing'):
                require(not set(row['resources']) & set(other['resources']), 'claim_conflict',
                        'Resource is owned by ' + other['id'] + ' (' + other['task'] + ')')
        row = copy.deepcopy(row)
        row.update(base_sha=base, binary_sha256=accepted['binary_sha256'],
                   index_sha256=accepted['index_sha256'])
        state['claims'].append(row)
        return row

    def snapshot(self):
        base, parent = self.repo.fetch()
        self.repo.accepted(base)
        state = self.repo.state(parent)
        return state, self.board(state), base

    def init(self, actor):
        require(not self.repo.dirty(), 'dirty_worktree', 'Commit the tool and plan before initialization')
        head = self.repo.rev()
        require(self.repo.tree_object(head, PLAN) and self.repo.tree_object(head, GUIDE),
                'plan_missing', 'The committed roadmap and coordination guide are required')
        row = self.capability(actor, 'Diagnostics coordinator', [PREFIX + 'coordinator'])

        def apply(state, base, accepted):
            require(KEY not in state, 'already_initialized', 'Use status; never overwrite an existing board')
            claim = self.register(state, base, accepted, row)
            board = dict(schema=1, definition_sha256=DEFINITION_HASH, bootstrap_commit=head,
                         bootstrap_branch=self.repo.git('branch', '--show-current').stdout.strip(),
                         bootstrap_clone=str(self.repo.root), scope='static-only', created_at=now(),
                         coordinator_claim=claim['id'], tasks={})
            for task, definition in TASKS.items():
                board['tasks'][task] = dict(**copy.deepcopy(definition), status='planned',
                                           claim=None, history=[])
            state[KEY] = board
            return board
        return self.repo.mutate(apply, 'Initialize diagnostics workflow')

    @staticmethod
    def missing(board, task):
        return [dep for dep in task['dependencies'] if board['tasks'][dep]['status'] != 'accepted']

    @staticmethod
    def event(task, action, **details):
        task['history'].append(dict(at=now(), action=action, **details))

    def task(self, board, key):
        require(key in board['tasks'], 'unknown_task', key)
        return board['tasks'][key]

    def check_dependencies(self, board, task):
        missing = self.missing(board, task)
        require(not missing, 'dependencies_pending', ', '.join(missing))
        for dep in task['dependencies']:
            sha = board['tasks'][dep]['submission']['commit']
            require(self.repo.git('merge-base', '--is-ancestor', sha, 'HEAD', check=False).returncode == 0,
                    'dependency_not_integrated', 'Fetch and merge accepted dependency ' + dep + ': ' + sha)

    def status(self):
        state, board, base = self.snapshot()
        result = copy.deepcopy(board)
        result['remote_main'] = base
        result['next'] = []
        for key, task in result['tasks'].items():
            task['waiting_for'] = self.missing(board, task)
            if task['claim']:
                row = next((r for r in state['claims'] if r['id'] == task['claim']), None)
                task['claim_status'] = row['status'] if row else 'missing'
                task['actor'] = row['actor'] if row else None
            if task['status'] == 'planned' and not task['waiting_for']:
                result['next'].append(key)
        return result

    def take(self, key, actor):
        require(key in TASKS, 'unknown_task', key)
        row = self.capability(actor, 'Diagnostics ' + key + ': ' + TASKS[key]['title'],
                              TASKS[key]['resources'])

        def apply(state, base, accepted):
            board = self.board(state)
            task = self.task(board, key)
            if task['coordinator_only']:
                self.coordinator(state, board)
            require(task['status'] == 'planned', 'task_busy', key + ' is ' + task['status'])
            self.check_dependencies(board, task)
            claim = self.register(state, base, accepted, row)
            task.update(status='active', claim=claim['id'], clone=str(self.repo.root),
                        branch=self.repo.git('branch', '--show-current').stdout.strip(),
                        dependency_commits={d: board['tasks'][d]['submission']['commit']
                                            for d in task['dependencies']})
            self.event(task, 'take', actor=actor, claim=claim['id'])
            return dict(task=key, claim=claim, dependency_commits=task['dependency_commits'])
        return self.repo.mutate(apply, 'Take diagnostics task ' + key)

    def update(self, key, action, explanation, report=None):
        explanation = note(explanation)
        submission = None
        if action == 'submit':
            require(not self.repo.dirty(), 'dirty_worktree', 'Commit your result before submission')
            relative = PurePosixPath((report or '').replace('\\', '/'))
            require(bool(report) and not relative.is_absolute() and '..' not in relative.parts
                    and ':' not in str(relative), 'report_path', 'Use a repository-relative tracked report')
            head = self.repo.rev()
            obj = self.repo.git('cat-file', '-t', head + ':' + relative.as_posix(), check=False)
            require(obj.returncode == 0 and obj.stdout.strip() == 'blob',
                    'report_missing', 'The report must be a file in the submitted commit')
            submission = dict(commit=head, report=relative.as_posix(), summary=explanation,
                              clone=str(self.repo.root),
                              branch=self.repo.git('branch', '--show-current').stdout.strip(), at=now())

        def apply(state, base, accepted):
            board = self.board(state)
            task = self.task(board, key)
            if action in ('accept', 'return'):
                self.coordinator(state, board)
                claim = self.claim_row(state, task['claim'], owned=False)
                require(task['status'] == 'ready', 'wrong_status', 'Only ready results can be reviewed')
                if action == 'accept':
                    require(not self.repo.dirty(), 'dirty_worktree', 'Commit the integrated result first')
                    sha = task['submission']['commit']
                    require(self.repo.git('merge-base', '--is-ancestor', sha, 'HEAD', check=False).returncode == 0,
                            'not_integrated', 'Fetch and merge the submitted commit before acceptance')
                    self.check_dependencies(board, task)
                    task.update(status='accepted', integrated_commit=self.repo.rev(), accepted_at=now())
                    claim.update(status='released', finished_at=now(),
                                 reason='Diagnostics task accepted locally; not native source acceptance')
                else:
                    task['status'] = 'active'
            else:
                claim = self.claim_row(state, task['claim'])
                if action == 'block':
                    require(task['status'] == 'active', 'wrong_status', 'Only an active task can be blocked')
                    task['status'] = 'blocked'
                elif action == 'resume':
                    require(task['status'] == 'blocked', 'wrong_status', 'Only a blocked task can resume')
                    self.check_dependencies(board, task)
                    task['status'] = 'active'
                elif action == 'submit':
                    require(task['status'] == 'active', 'wrong_status', 'Only an active task can be submitted')
                    self.check_dependencies(board, task)
                    task.update(status='ready', submission=submission)
                elif action == 'release':
                    require(task['status'] in ('active', 'blocked', 'ready'), 'wrong_status', 'Task is not owned')
                    claim.update(status='released', finished_at=now(), reason=explanation)
                    task.update(status='planned', claim=None)
                    task.pop('submission', None)
                elif action == 'renew':
                    require(task['status'] in ('active', 'blocked', 'ready'), 'wrong_status', 'Task is not owned')
                else:
                    raise Refusal('unknown_action', action)
            claim['renewed_at'] = now()
            self.event(task, action, note=explanation, claim=claim['id'],
                       submission=submission if submission else None)
            return dict(task=key, state=task)
        return self.repo.mutate(apply, 'Diagnostics ' + action + ' ' + key)

    def run(self, key, command):
        state, board, _ = self.snapshot()
        task = self.task(board, key)
        require(task['status'] == 'active', 'wrong_status', 'Run requires an active task')
        self.claim_row(state, task['claim'])
        self.check_dependencies(board, task)
        # Same ancestry/accepted-ledger checks as ordinary recovery run.
        # This is a cooperative guard, not a sandbox or a runtime authorization.
        return self.repo.run(task['claim'], command, maintenance=True)

    def handoff(self, tasks, explanation):
        """Owner-authorized move to another clone, without transporting secrets."""
        explanation = note(explanation)
        require(not self.repo.dirty(), 'dirty_worktree', 'Commit the portable checkpoint before handoff')
        require(len(tasks) == len(set(tasks)), 'duplicate_task', 'List each task once')
        checkpoint = self.repo.rev()

        def apply(state, base, accepted):
            board = self.board(state)
            coordinator = self.coordinator(state, board)
            selected = []
            for key in tasks:
                task = self.task(board, key)
                require(task['status'] in ('active', 'blocked'), 'wrong_status',
                        'Only active/blocked work can be requeued for migration: ' + key)
                selected.append((key, task, self.claim_row(state, task['claim'])))
            # Validate every owner before mutating anything. Foreign task/VA
            # claims and accepted work are never released by this operation.
            for key, task, claim in selected:
                claim.update(status='released', finished_at=now(), reason=explanation)
                self.event(task, 'handoff', note=explanation, claim=claim['id'], checkpoint=checkpoint)
                task.update(status='planned', claim=None)
            coordinator.update(status='released', finished_at=now(), reason=explanation)
            offer = dict(status='open', offered_at=now(), from_claim=coordinator['id'],
                         checkpoint=checkpoint, branch=self.repo.git('branch', '--show-current').stdout.strip(),
                         tasks=list(tasks), note=explanation)
            board['coordinator_handoff'] = offer
            board.setdefault('coordinator_history', []).append(dict(action='handoff', **copy.deepcopy(offer)))
            return offer
        return self.repo.mutate(apply, 'Offer diagnostics coordinator handoff')

    def adopt(self, actor):
        require(not self.repo.dirty(), 'dirty_worktree', 'Use a committed checkout for adoption')
        row = self.capability(actor, 'Diagnostics coordinator', [PREFIX + 'coordinator'])

        def apply(state, base, accepted):
            board = self.board(state)
            offer = board.get('coordinator_handoff', {})
            require(offer.get('status') == 'open', 'handoff_not_open',
                    'Current coordinator must explicitly offer handoff first')
            old = next((r for r in state['claims'] if r['id'] == board['coordinator_claim']), None)
            require(old is not None and old['status'] == 'released' and old['id'] == offer['from_claim'],
                    'handoff_inconsistent', 'Previous coordinator was not released by this offer')
            require(self.repo.git('merge-base', '--is-ancestor', offer['checkpoint'], 'HEAD', check=False).returncode == 0,
                    'handoff_not_integrated', 'Fetch and merge handoff checkpoint ' + offer['checkpoint'])
            claim = self.register(state, base, accepted, row)
            board['coordinator_claim'] = claim['id']
            offer.update(status='adopted', adopted_at=now(), to_claim=claim['id'], actor=actor,
                         clone=str(self.repo.root))
            board.setdefault('coordinator_history', []).append(dict(action='adopt', **copy.deepcopy(offer)))
            return dict(coordinator_claim=claim['id'], handoff=offer)
        return self.repo.mutate(apply, 'Adopt diagnostics coordinator handoff')


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--remote', default='origin')
    commands = parser.add_subparsers(dest='action', required=True)
    init = commands.add_parser('init'); init.add_argument('--actor', required=True)
    commands.add_parser('status'); commands.add_parser('next')
    handoff = commands.add_parser('handoff')
    handoff.add_argument('--tasks', nargs='*', choices=TASKS, default=[])
    handoff.add_argument('--note', required=True)
    adopt = commands.add_parser('adopt'); adopt.add_argument('--actor', required=True)
    take = commands.add_parser('take'); take.add_argument('task', choices=TASKS)
    take.add_argument('--actor', required=True)
    for action in ('renew', 'block', 'resume', 'submit', 'accept', 'return', 'release'):
        command = commands.add_parser(action); command.add_argument('task', choices=TASKS)
        command.add_argument('--note', required=True)
        if action == 'submit':
            command.add_argument('--report', required=True)
    run = commands.add_parser('run'); run.add_argument('task', choices=TASKS)
    run.add_argument('command', nargs=argparse.REMAINDER)
    args = parser.parse_args(argv)
    flow = Workflow(Repository(args.repo, remote=args.remote))
    if args.action == 'init':
        result = flow.init(args.actor)
    elif args.action in ('status', 'next'):
        result = flow.status()
        if args.action == 'next':
            result = dict(available=[dict(task=k, **TASKS[k]) for k in result['next']],
                          scope=result['scope'], bootstrap_commit=result['bootstrap_commit'])
    elif args.action == 'take':
        result = flow.take(args.task, args.actor)
    elif args.action == 'handoff':
        result = flow.handoff(args.tasks, args.note)
    elif args.action == 'adopt':
        result = flow.adopt(args.actor)
    elif args.action == 'run':
        command = args.command[1:] if args.command[:1] == ['--'] else args.command
        if command and command[0].lower() in ('python', 'python.exe'):
            command[0] = sys.executable
        result = flow.run(args.task, command)
    else:
        result = flow.update(args.task, args.action, args.note, getattr(args, 'report', None))
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return result.get('exit_code', 0)


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (Refusal, ValueError, FileNotFoundError) as error:
        print(json.dumps(dict(status='refused', code=getattr(error, 'code', 'input_error'),
                              message=str(error)), ensure_ascii=False), file=sys.stderr)
        raise SystemExit(2)
