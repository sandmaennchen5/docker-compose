# Code-Server Changelog

## 4.151.0 — 2026.12.27

**Upstream:** `linuxserver/docker-code-server:4.151.0-ls387`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.151.0-ls387/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.151.0-ls386...4.151.0-ls387

**Remote Changes:**

Code v1.151.0

### Fixed

- A malformed session cookie that looks like a password hash no longer makes
  every request fail with a 500. It is now treated as an invalid cookie.

### Changed

- Update to Code 1.151.0
- Cookies will now set `Secure` if the `Forwarded` or `X-Forwarded-Proto`
  headers indicate `https`, and will not be set when those headers indicate
  `http`. If those headers are missing or malformed, then `Secure` is set only
  when code-server itself is handling https (essentially, when using
  `--cert`). If you find code-server is or is not setting `Secure` as expected
  with your reverse proxy, check your forwarding headers.
- When checking argon2 hashes in the login cookie against the plain text
  password, if the hash has different parameters than expected, the hash is
  rejected. This is only the case when using a plain text password; hashed
  passwords are not affected.


## 4.151.0 — 2026.12.20

**Upstream:** `linuxserver/docker-code-server:4.151.0-ls386`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.151.0-ls386/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.151.0-ls385...4.151.0-ls386

**Remote Changes:**

Code v1.151.0

### Fixed

- A malformed session cookie that looks like a password hash no longer makes
  every request fail with a 500. It is now treated as an invalid cookie.

### Changed

- Update to Code 1.151.0
- Cookies will now set `Secure` if the `Forwarded` or `X-Forwarded-Proto`
  headers indicate `https`, and will not be set when those headers indicate
  `http`. If those headers are missing or malformed, then `Secure` is set only
  when code-server itself is handling https (essentially, when using
  `--cert`). If you find code-server is or is not setting `Secure` as expected
  with your reverse proxy, check your forwarding headers.
- When checking argon2 hashes in the login cookie against the plain text
  password, if the hash has different parameters than expected, the hash is
  rejected. This is only the case when using a plain text password; hashed
  passwords are not affected.


## 4.151.0 — 2026.12.18

**Upstream:** `linuxserver/docker-code-server:4.151.0-ls385`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.151.0-ls385/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.150.0-ls384...4.151.0-ls385

**Remote Changes:**

Code v1.151.0

### Fixed

- A malformed session cookie that looks like a password hash no longer makes
  every request fail with a 500. It is now treated as an invalid cookie.

### Changed

- Update to Code 1.151.0
- Cookies will now set `Secure` if the `Forwarded` or `X-Forwarded-Proto`
  headers indicate `https`, and will not be set when those headers indicate
  `http`. If those headers are missing or malformed, then `Secure` is set only
  when code-server itself is handling https (essentially, when using
  `--cert`). If you find code-server is or is not setting `Secure` as expected
  with your reverse proxy, check your forwarding headers.
- When checking argon2 hashes in the login cookie against the plain text
  password, if the hash has different parameters than expected, the hash is
  rejected. This is only the case when using a plain text password; hashed
  passwords are not affected.


## 4.150.0 — 2026.12.13

**Upstream:** `linuxserver/docker-code-server:4.150.0-ls384`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.150.0-ls384/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.150.0-ls383...4.150.0-ls384

**Remote Changes:**

Code v1.150.0

### Changed

- Update to Code 1.150.0


## 4.150.0 — 2026.12.11

**Upstream:** `linuxserver/docker-code-server:4.150.0-ls383`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.150.0-ls383/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.149.1-ls382...4.150.0-ls383

**Remote Changes:**

Code v1.150.0

### Changed

- Update to Code 1.150.0


## 4.149.1 — 2026.12.10

**Upstream:** `linuxserver/docker-code-server:4.149.1-ls382`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.149.1-ls382/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.149.0-ls381...4.149.1-ls382

**Remote Changes:**

Code v1.149.1

### Changed

- Update to Code 1.149.1

### Added

- New flag `--app-icon` that sets the favicon and PWA icon from a PNG or SVG
  file, so an instance renamed with `--app-name` can show a matching icon.

### Fixed

- When the inner code-server process is killed by signal, exit with 128+signal
  instead of zero.
- Previously, when using `--proxy-domain`, code-server could mistakenly think a
  domain like `vscode.example.com` was a sub-domain of a proxy domain like
  `{{port}}.code.example.com`, causing it to send a cookie set to
  `code.example.com` which the browser rejects on `vscode.example.com`. The
  sub-domain matching has been fixed and now code-server will correctly set the
  domain in this scenario to `vscode.example.com`.
- The install script did not correctly detect if the npm prefix was writable and
  was always escalating to sudo. It now only does this if the npm prefix is
  actually unwritable.


## 4.149.0 — 2026.12.07

**Upstream:** `linuxserver/docker-code-server:4.149.0-ls381`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.149.0-ls381/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.146.0-ls380...4.149.0-ls381

**Remote Changes:**

Code v1.149.0

### Added

- New flag `--cookie-max-age-seconds` that allows persisting the cookie beyond a
  single session.

### Changed

- Update to Code 1.149.0
- Paths proxied through the path proxy (`/proxy/{port number}/{path}`) will now
  be normalized before being proxied to the application on that port.
- When opening a file from an external command line, code-server looks for an
  existing window that has a folder open which contains that file and opens it
  there. If no windows contain the file it would error. Now, before erroring
  code-server will first check if there is a window open that has no folder
  open, and use that window as a fallback to open the file.

### Fixed

- Fix a race when opening a remote workspace for the first time that caused the
  file explorer to be empty.
- Quoted hosts in the `Forwarded` header will now work.
- Fix a race that could cause code-server to think it was inactive despite
  having web sockets actively connected. This affected both the sentinel file
  and the idle timeout.


## 4.146.0 — 2026.12.06

**Upstream:** `linuxserver/docker-code-server:4.146.0-ls380`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.146.0-ls380/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.146.0-ls379...4.146.0-ls380

**Remote Changes:**

Code v1.146.0

### Changed

- Update to Code 1.146.0
- For anyone building code-server, note that we switched to pnpm to match
  upstream VS Code. npm is no longer supported for building from source.
- The NPM package no longer ships with shrinkwraps, since shrinkwrap support is
  removed in npm v12 and the pnpm switch makes generating the shrinkwraps
  difficult. Although the shrinkwrap removal makes it easier for end users to
  get updated dependencies, it also may not result in the same dependency tree
  that was tested at release and can lead to unexpected behavior. To avoid this,
  you can download the prebuilt source `package.tar.gz` from a GitHub release
  and run `pnpm install` in the unpacked root directory to build and install the
  dependencies, or build entirely from source.

### Added

- New flag `--wait` that waits for the opened files to be closed before
  returning, so `code-server --wait` can be used as `EDITOR` or `GIT_EDITOR`.
  Before, code-server's own script failed with `Unknown option --wait`, so this
  only worked when the integrated terminal found the `remote-cli` script first.

### Fixed

- Requests against the built-in proxy will now be rewritten correctly against
  the base URL on Windows. Previously it was trying to split the request on
  backslashes instead of forward slashes.


## 4.146.0 — 2026.11.29

**Upstream:** `linuxserver/docker-code-server:4.146.0-ls379`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.146.0-ls379/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.146.0-ls378...4.146.0-ls379

**Remote Changes:**

Code v1.146.0

### Changed

- Update to Code 1.146.0
- For anyone building code-server, note that we switched to pnpm to match
  upstream VS Code. npm is no longer supported for building from source.
- The NPM package no longer ships with shrinkwraps, since shrinkwrap support is
  removed in npm v12 and the pnpm switch makes generating the shrinkwraps
  difficult. Although the shrinkwrap removal makes it easier for end users to
  get updated dependencies, it also may not result in the same dependency tree
  that was tested at release and can lead to unexpected behavior. To avoid this,
  you can download the prebuilt source `package.tar.gz` from a GitHub release
  and run `pnpm install` in the unpacked root directory to build and install the
  dependencies, or build entirely from source.

### Added

- New flag `--wait` that waits for the opened files to be closed before
  returning, so `code-server --wait` can be used as `EDITOR` or `GIT_EDITOR`.
  Before, code-server's own script failed with `Unknown option --wait`, so this
  only worked when the integrated terminal found the `remote-cli` script first.

### Fixed

- Requests against the built-in proxy will now be rewritten correctly against
  the base URL on Windows. Previously it was trying to split the request on
  backslashes instead of forward slashes.


## 4.146.0 — 2026.11.22

**Upstream:** `linuxserver/docker-code-server:4.146.0-ls378`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.146.0-ls378/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.145.2-ls377...4.146.0-ls378

**Remote Changes:**

Code v1.146.0

### Changed

- Update to Code 1.146.0
- For anyone building code-server, note that we switched to pnpm to match
  upstream VS Code. npm is no longer supported for building from source.
- The NPM package no longer ships with shrinkwraps, since shrinkwrap support is
  removed in npm v12 and the pnpm switch makes generating the shrinkwraps
  difficult. Although the shrinkwrap removal makes it easier for end users to
  get updated dependencies, it also may not result in the same dependency tree
  that was tested at release and can lead to unexpected behavior. To avoid this,
  you can download the prebuilt source `package.tar.gz` from a GitHub release
  and run `pnpm install` in the unpacked root directory to build and install the
  dependencies, or build entirely from source.

### Added

- New flag `--wait` that waits for the opened files to be closed before
  returning, so `code-server --wait` can be used as `EDITOR` or `GIT_EDITOR`.
  Before, code-server's own script failed with `Unknown option --wait`, so this
  only worked when the integrated terminal found the `remote-cli` script first.

### Fixed

- Requests against the built-in proxy will now be rewritten correctly against
  the base URL on Windows. Previously it was trying to split the request on
  backslashes instead of forward slashes.


## 4.145.2 — 2026.11.15

**Upstream:** `linuxserver/docker-code-server:4.145.2-ls377`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.145.2-ls377/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.145.2-ls376...4.145.2-ls377

**Remote Changes:**

Code v1.145.2

### Changed

- Update to Code 1.145.2


## 4.145.2 — 2026.11.08

**Upstream:** `linuxserver/docker-code-server:4.145.2-ls376`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.145.2-ls376/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.145.0-ls375...4.145.2-ls376

**Remote Changes:**

Code v1.145.2

### Changed

- Update to Code 1.145.2


## 4.145.0 — 2026.11.06

**Upstream:** `linuxserver/docker-code-server:4.145.0-ls375`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.145.0-ls375/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.144.0-ls374...4.145.0-ls375

**Remote Changes:**

Code v1.145.0

### Security

- Strip code-server's cookie from web socket requests going over the built-in
  proxy. We were already doing this for regular proxied HTTP requests, but not
  for proxied web sockets.
- Add HttpOnly to cookies to prevent them from being accessed by JavaScript
  proxied over the built-in proxy.

### Changed

- Update to Code 1.145.0

### Added

- Vietnamese locale.
- New flag `--disable-file-cache` that keeps workspace files out of the browser
  cache. It stops the webview service worker from storing them in Cache Storage
  and serves them from `/vscode-remote-resource` with `Cache-Control: no-store`.
  Extension files will still be cached.


## 4.144.0 — 2026.10.30

**Upstream:** `linuxserver/docker-code-server:4.144.0-ls374`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.144.0-ls374/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.143.1-ls373...4.144.0-ls374

**Remote Changes:**

Code v1.144.0

### Changed

- Update to Code 1.144.0

### Fixed

- `--socket-fd` now works: the inherited socket is passed on to the process
  that listens, and the address is logged as `fd:<n>`. Previously code-server
  failed with `listen EEXIST` or `Server has no address`.
- The cookie domain was not being set against the shared root host of proxy
  domains when proxy domains contained template variables like `{{port}}`,
  resulting in having to sign in multiple times per domain instead of only once
  as originally intended.
- When doing the web socket origin check, if the host does not already contain a
  port, fall back to `X-Forwarded-Port`.
- Fix default ports not matching in the web socket origin check (for example
  `https://coder.com` will now match `https://coder.com:443`).


## 4.143.1 — 2026.10.25

**Upstream:** `linuxserver/docker-code-server:4.143.1-ls373`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.143.1-ls373/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.141.1-ls372...4.143.1-ls373

**Remote Changes:**

Code v1.143.1

### Changed

- Update to Code 1.143.1


## 4.143.1 — 2026.10.25

**Upstream:** `linuxserver/docker-code-server:4.143.1-ls373`

**UI Maker:** v0.28.4 (coolshrimp/WinForm-GUI-Maker)

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.143.1-ls373/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.141.1-ls372...4.143.1-ls373

**Remote Changes:**

Code v1.143.1

### Changed

- Update to Code 1.143.1


## 4.143.1 — 2026.10.25

**Upstream:** `linuxserver/docker-code-server:4.143.1-ls373`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.143.1-ls373/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.141.1-ls372...4.143.1-ls373

**Remote Changes:**

Code v1.143.1

### Changed

- Update to Code 1.143.1


## 4.143.1 — 2026.10.25

**Upstream:** `linuxserver/docker-code-server:4.143.1-ls373`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.143.1-ls373/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.141.1-ls372...4.143.1-ls373

**Remote Changes:**

Code v1.143.1

### Changed

- Update to Code 1.143.1


## 4.141.1 — 2026.10.24

**Upstream:** `linuxserver/docker-code-server:4.141.1-ls372`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.141.1-ls372/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.141.0-ls371...4.141.1-ls372

**Remote Changes:**

### Security

- Update bundled Node.js to 24.22.1 to fix a remote code execution bug in the
  Brotli decoder (CVE-2026-111497).
- Reject compressed request bodies (`Content-Encoding: br`, `gzip`, or
  `deflate`) instead of decompressing them.

### Fixed

- Boolean flags in the `--flag=false` form and in the config file now respect
  being set to false.

### Added

- Turkish locale.

### Changed

- Expand values from path options in the config file that start with a tilde.


## 4.141.0 — 2026.10.09

**Upstream:** `linuxserver/docker-code-server:4.141.0-ls369`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.141.0-ls369/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.140.0-ls368...4.141.0-ls369

**Remote Changes:**

Updating to 4.141.0


## 4.140.0 — 2026.10.02

**Upstream:** `linuxserver/docker-code-server:4.140.0-ls368`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.140.0-ls368/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.139.1-ls367...4.140.0-ls368

**Remote Changes:**

Updating to 4.140.0


## 4.139.1 — 2026.09.27

**Upstream:** `linuxserver/docker-code-server:4.139.1-ls367`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.139.1-ls367/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.138.0-ls366...4.139.1-ls367

**Remote Changes:**

Updating to 4.139.1


## 4.138.0 — 2026.09.20

**Upstream:** `linuxserver/docker-code-server:4.138.0-ls365`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.138.0-ls365/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.137.0-ls364...4.138.0-ls365

**Remote Changes:**

Updating to 4.138.0


## 4.137.0 — 2026.09.12

**Upstream:** `linuxserver/docker-code-server:4.137.0-ls364`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.137.0-ls364/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.136.2-ls363...4.137.0-ls364

**Remote Changes:**

Updating to 4.137.0


## 4.136.2 — 2026.09.10

**Upstream:** `linuxserver/docker-code-server:4.136.2-ls363`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.136.2-ls363/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.135.0-ls362...4.136.2-ls363

**Remote Changes:**

Updating to 4.136.2


## 4.135.0 — 2026.08.28

**Upstream:** `linuxserver/docker-code-server:4.135.0-ls361`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.135.0-ls361/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.134.0-ls360...4.135.0-ls361

**Remote Changes:**

Updating to 4.135.0


## 4.134.0 — 2026.08.26

**Upstream:** `linuxserver/docker-code-server:4.134.0-ls360`

### Upstream Changelog

**CI Report:**

https://ci-tests.linuxserver.io/linuxserver/code-server/4.134.0-ls360/index.html

**LinuxServer Changes:**

**Full Changelog**: https://github.com/linuxserver/docker-code-server/compare/4.133.0-ls359...4.134.0-ls360

**Remote Changes:**

Updating to 4.134.0


> Wird automatisch aus den LinuxServer-Upstream-Release-Notes gepflegt.
