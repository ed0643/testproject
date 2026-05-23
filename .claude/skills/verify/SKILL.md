---
name: verify
description: Launch the Next.js dev server and confirm a feature works in the browser before reporting complete. Use after implementing any UI change, new route, or API endpoint.
disable-model-invocation: true
---

When asked to verify a change:

1. Check if the dev server is already running on port 3000. If not, start it with `npm run dev` in the background.
2. Wait for the server to be ready (look for "Ready" in output).
3. Open the relevant URL in the browser (default: http://localhost:3000).
4. Navigate to the affected route or feature.
5. Test the golden path: confirm the feature works as intended.
6. Check for console errors or network failures.
7. Test at least one edge case (empty state, error state, or boundary condition if applicable).
8. Report: what was tested, what worked, and any issues found. If issues are found, fix them before reporting complete.