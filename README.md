# Rybbit (unofficial) – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [Rybbit](https://rybbit.com/) web analytics, cloud or
self-hosted. It replaces Custom HTML snippets:

- **Initialization** – loads Rybbit with optional consent check
- **Events to dataLayer** – ready event with feature flags
- **Actions** – identify / traits / clear user ID, pageviews, custom events and session replay control via
  the [Rybbit JavaScript API](https://rybbit.com/docs)

This template is not affiliated with or supported by Rybbit.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/rybbit-tag) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/rybbit-tag) ![License](https://img.shields.io/github/license/mbaersch/rybbit-tag)


## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize Rybbit*, enter site ID (`siteId` or `data-site-id` of your
   snippet) and fire it on *Initialization – All Pages*. Remove any Custom HTML tag that loads Rybbit.
3. Create **action tags** as needed, e.g. identify after login or events on conversions.

Init and actions can be combined in one tag. Firing an init tag again is safe: Rybbit is loaded only once per
page.

## How loading works

The template injects `script.js?siteId=<site ID>`. Rybbit reads the site ID from this URL and derives its
API host from the part before `/script.js`. All tracking settings (pageviews, single page app navigation,
outbound links, web vitals, errors, session replay, button clicks, copy and form tracking) come from the site
settings in Rybbit, not from the tag.

Options that Rybbit only reads from `data-*` attributes of the script tag cannot be set by a sandboxed
template: namespace (always `rybbit`), skip and mask patterns, debounce and session replay fine tuning.

`script.js` provides `window.rybbit` right away and buffers calls itself until its config is loaded. Actions
that fire before the script has loaded are buffered by the template.

## Initialization

| Field | Description |
|---|---|
| Site ID | `siteId` from your Rybbit snippet |
| Script URL | default `https://app.rybbit.io/api/script.js` – see below |

### Self-hosted Rybbit

Enter the script URL of your instance, e.g. `https://rybbit.example.com/api/script.js` (must end with
`/script.js`), and add it to permission *Injects scripts* of the template (*Templates → Rybbit (unofficial) →
Permissions*), e.g. as `https://rybbit.example.com/api/script.js*`. Otherwise GTM blocks the script.

### Consent

The template loads Rybbit **only with consent**:

| Consent check | Behavior |
|---|---|
| None | Rybbit is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads selected consent type (default `analytics_storage`). If consent is granted later on same page, a consent listener loads Rybbit. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

If consent is revoked:

- **while Rybbit is loading**: the template sets `window.__RYBBIT_OPTOUT__ = true`, so `script.js` installs a
  no-op API and does not track on this page. Buffered actions are dropped. If consent is granted again before
  the script has run, the flag is reset and Rybbit loads normally; otherwise tracking resumes with the next
  page load.
- **after Rybbit has loaded**: the template stops a running session replay and calls `clearUserId()`, which
  removes the user ID stored by identify. Actions of this template are dropped. Rybbit has no stop method, so
  its automatic tracking stays active until the next page load. If consent is granted again on the same page,
  actions run again and a session replay stopped by the revoke is restarted.

Rybbit does not use cookies. Identify stores the user ID in localStorage (`rybbit-user-id`); with feature
flags enabled for the site, Rybbit also stores a visitor ID (`rybbit-visitor-id`).

## Events to dataLayer

When enabled, the template registers a `rybbit.onReady` callback, which runs after tracking config and
feature flags are loaded:

```js
{event: 'rybbit_ready', rybbit_flags: {checkout: 'variant-b'}}
```

`rybbit_flags` is optional and contains `rybbit.flags()`: flag keys with their values for this visitor, e.g.
for A/B tests with GTM triggers and variables. It is empty if the site uses no feature flags. The event name
can be changed.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | Rybbit API |
|---|---|---|
| 1 | User: identify | `rybbit.identify(userId, traits)` |
| 1 | User: set traits | `rybbit.setTraits(traits)` – requires an identified user |
| 1 | User: clear user ID (logout) | `rybbit.clearUserId()` |
| 2 | Track pageview | `rybbit.pageview()` – for single page apps without automatic pageviews |
| 3 | Track event | `rybbit.event(name, properties)` |
| 4 | Session replay | `rybbit.startSessionReplay()` / `stopSessionReplay()` – requires session replay in site settings |

Values from variables keep their type. Avoid names or email addresses as user ID. Not offered:
`rybbit.error()` (needs an `Error` object, which sandboxed templates cannot create) and
`rybbit.trackOutbound()` (outbound links are tracked automatically).

While Rybbit is loading, actions are buffered and run after the script has loaded, so actions in the init tag
itself or in tags firing shortly after it need no tag sequencing. Actions without consent or before the init
tag has fired are dropped, not replayed after a later consent: if an action tag can fire before the init tag,
use tag sequencing (init tag as setup tag). If Rybbit was loaded in another way (e.g. the official snippet),
the template calls `window.rybbit` directly; consent handling and ready event then do not apply.

## Debugging

All steps are written to the browser console in GTM preview mode, prefixed with `[Rybbit tag]`. Invalid
input (e.g. identify without user ID) makes the tag report *Failed* in Tag Assistant.

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://app.rybbit.io/api/script.js*` |
| Accesses global variables | `dataLayer` (read/write/execute), `rybbit` (read), `rybbit.<method>` for every method used (read/execute), `__RYBBIT_OPTOUT__` (read/write) |
| Accesses consent state | read only, standard consent types |
| Accesses template storage | loading and consent state, buffered actions per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
