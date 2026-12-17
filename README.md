# Ziex on Linux x86-64

A stateless Ziex site with a nested route and a public stylesheet. The build checks the Zig 0.17.0 archive checksum before compiling the pinned Ziex revision. The runtime needs the complete bundle, including static assets.

## Run locally

With Docker available, run these commands in the repository root. On an ARM machine, the Ziex build would require Linux amd64 emulation.

```sh
docker build --platform linux/amd64 -t ziex-example .
docker run --platform linux/amd64 --rm -p 127.0.0.1:8080:8080 -e PORT=8080 ziex-example
```

## Check the result

From a second shell, set `BASE=http://127.0.0.1:8080` or use the HTTPS address of your deployed app without a trailing slash.

```sh
curl -fsS "$BASE/" | grep -F 'Take the pier route'
curl -fsS "$BASE/pier" | grep -F 'red lighthouse'
curl -fsS "$BASE/walks.css" | grep -F '#e6f1f5'
curl -sS -o /dev/null -w '%{http_code}\n' "$BASE/missing"
```

Expect three successes and a 404. Use `/ready.txt` for readiness. The build configuration is adapted from the [Ziex project template](https://github.com/ziex-dev/template-railway/tree/a8da8e67f6df1c4934dc4f3f0622a6154f4d600f). See [LICENSE](LICENSE).

## Deploy

[Deploy this sample on Gregale](https://gregale.dev/deploy?repo=https://github.com/gregale-dev/ziex-starter) or use the [Gregale CLI](https://gregale.dev/docs/cli) in this directory. Pick an unused name and check the plan before confirming. Only use public access for this disposable, read-only sample. Hosting uses your account allowance.

```sh
gregale deploy --name YOUR_UNIQUE_SLUG --source=worktree --dry-run
gregale deploy --name YOUR_UNIQUE_SLUG --source=worktree --no-require-authn
```

After testing, remove only the app you created with `gregale apps rm YOUR_UNIQUE_SLUG`. No database or credentials are required by the sample.
