# Development Loop

Use a small, repeatable loop while building the controller.

1. Edit one small piece of code or documentation.
2. Restart Ableton so the remote script reloads.
3. Watch `Log.txt`.
4. Test one behavior.
5. Record the result.
6. Commit when the milestone passes.

## Log Location

- Windows: `%AppData%\Ableton\Live x.x.x\Preferences\Log.txt`
- Replace `Live x.x.x` with the installed Ableton Live version folder.
- Needs investigation: exact local version path for this machine.

## Principles

- Make one small change at a time.
- Prefer observable behavior over assumptions.
- Keep notes close to the repository.
- Do not begin a new behavior until the current one is understood.
- Commit at milestone boundaries or after a clearly passing checkpoint.
