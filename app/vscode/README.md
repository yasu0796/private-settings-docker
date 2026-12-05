# VS Code serve-web

- [Running Visual Studio Code on Linux](https://code.visualstudio.com/docs/setup/linux)

## Issue

- [Error: Uncaught Error: !!! NLS MISSING: 16444 !!! when starting VS Code 1.110.0 in serve-web mode via the CLI · Issue #299425 · microsoft/vscode](https://github.com/microsoft/vscode/issues/299425)

So set browser language to English instead of Japanese.

- [&quot;Signature verification failed with 'UnknownError' error&quot; when installing any extension · Issue #338194 · microsoft/vscode](https://github.com/microsoft/vscode/issues/338194)

Need `openssl3-libs`

## Memo

```
--host <HOST>
    Host to listen on, defaults to 'localhost'
--port <PORT>
    Port to listen on. If 0 is passed a random free port is picked [default: 8000]
```