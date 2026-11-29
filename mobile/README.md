# RondiTrack Mobile — Assignment 10.1

## Contract notes (API snapshot)

Contract source: `contract/openapi-v1.json`, read against API commit
`53c30a601969c95a9f0c14a36fec95c0776a4e14`.

- Home endpoint: `GET /api/v1/me/home`.
- `HomeResponse` contains `currentUserId` and `stokvels`.
- Each `StokvelHomeItem` contains `stokvelId`, `name`, `role`, nullable
  `currentCycle`, `amountPaidThisCycleCents`, `amountOwedCents`, nullable
  `nextPayoutDateUtc`, and `arrearsCents`. The API sends amounts in integer
  cents; the mobile layer must not recompute paid, owed or arrears.
- Membership role belongs to `(UserId, StokvelId)`, not to a user or JWT role.
  Exact API role strings are `Member`, `Treasurer`, and `Chairperson`.
- `ContributionCycleResponse.Status` is a string mapped by the API to exactly
  `Open`, `Closed`, or `PaidOut` (`PayoutProcessedAtUtc` wins over
  `ClosedAtUtc`). The API does not expose a cycle-status enum type.
- `ContributionResponse` has no status field. `ContributionStatus` in this
  client is therefore a local presentation concept; no API status string is
  assumed. A future backend status is a contract change and needs its own API
  PR, tests and OpenAPI update.
- `/me/home` resolves the caller from `sub`, falling back to
  `ClaimTypes.NameIdentifier`.
- `nextPayoutDateUtc` is nullable and represented as a date-time instant, not
  a date-only value.
- Capstone personas: Lerato Dlamini (`lerato@example.com`) is Treasurer of
  Ubuntu Savings Club and Member of Mzanzi Monthly Stokvel; Sibusiso Ndlovu
  (`sibusiso@example.com`) is a Member of Ubuntu Savings Club; Thabo Mokoena
  (`thabo@example.com`) has no memberships. These fake personas are used only
  by the mobile capstone demo.
- Record contribution route: `POST /api/v1/stokvels/{stokvelId}/cycles/{cycleId}/contributions`;
  JSON fields `userId`, `amountInCents`, and `Idempotency-Key` header.

## Run

Use Flutter 3.47.7 and Dart 3.13.5. From `mobile/`:

```bash
flutter pub get
 dart run build_runner build
 dart format --output=none --set-exit-if-changed .
 dart analyze --fatal-infos
 flutter test
```

Example Android commands (replace example URLs with environment endpoints):

```bash
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define-from-file=config/dev.json
flutter run --flavor staging --dart-define=APP_FLAVOR=staging --dart-define-from-file=config/staging.json
flutter run --flavor prod --dart-define=APP_FLAVOR=prod --dart-define-from-file=config/prod.json
```

Config files contain only `APP_ENV` and `API_BASE_URL`; no credentials or
secrets. Startup rejects missing values, a native/config flavor mismatch,
invalid URLs, and non-HTTPS production URLs.

## Architecture and generated code

Feature-first structure. `HomeRepository` is declared in `features/home/domain/`;
its fake implementation and provider binding live in `features/home/data/`.
Widgets import presentation/controller APIs only. Week 11 should replace the
single `homeRepositoryProvider` implementation binding, not widget code.
Freezed and Riverpod generated files are committed so the checked-in app can be
built from a clean checkout after code generation is verified. CI regenerates
them before analysis and tests.

## Money

`Cents` wraps integer cents. The formatter uses integer arithmetic and the
South African comma decimal separator, with U+00A0 no-break spaces for grouping
and after `R`. The parser accepts `150`, `150,50`, `R150`, `R 1 500`,
`1 500,50` and NBSP grouping. It rejects `1,500.50`, three decimal places,
`150.`, empty input, letters and negatives. A full stop is deliberately **not**
a decimal separator: the keyboard should use a comma; silently interpreting a
full stop could turn a malformed amount into a different value.

## Status evolution and action policy

Cycle status mapping recognises only `Open`, `Closed`, and `PaidOut`; all other
wire values become `unknown`. Contribution responses currently have no status,
so contribution UI states are local and are not deserialized from the API.
Role mapping recognises only the three exact role strings. Unknown roles/statuses
never grant privileged actions. The detail fake repository now supplies cycle totals and contribution records
using the fields represented by `ContributionCycleResponse` and
`ContributionResponse`. The API response does not supply contribution status,
so the detail screen never invents one. Role/status actions are displayed as
disabled previews: the assignment's product action policy is not a server
authorization contract, and no action should be enabled until its API workflow
and authorization rules are implemented. Labels are exhaustive so every enum
case has words as well as any visual treatment.

When a new status is added, update the enum mapping, labels, action match and
unit tests in one change. Exhaustive switches should fail analysis until the
new status is handled. An older installed app cannot understand a newly added
wire value; it maps it to `unknown`, shows the unknown label and grants no
privileged action rather than crashing. Backend must preserve this forward-
compatibility expectation.

## Detail model

`StokvelDetail` combines the membership-scoped Home item with a current-cycle
snapshot and that cycle's contribution records. The cycle fields mirror the
API response (`id`, `periodNumber`, dates, target, status, totals and closure /
payout timestamps). Contribution fields mirror the API response (`id`,
`userId`, `cycleId`, amount represented as integer cents in the client, and
recorded time). The fake data is a UI fixture, not a claim that these values
were fetched from the backend. The detail family is keyed by stokvel ID and
returns `null` for both an unknown ID and a non-member ID.

## Provider lifetimes

| Provider | Lifetime | Holds | Trade-off |
|---|---|---|---|
| `homeRepositoryProvider` | keepAlive | Repository/fake persona binding | Tiny retained object; avoids rebuilding the repository binding while navigating. |
| `homeControllerProvider` | autoDispose | Current user's home response | Frees cards when Home is no longer watched; returning may refetch/show loading. |
| `stokvelDetailProvider(id)` | autoDispose family | One stokvel's detail lookup | Prevents old stokvel data being retained; switching IDs creates isolated state and may refetch. |

On sign-out in Week 11, invalidate session-scoped providers (including Home
and any keep-alive user/session repositories) before navigating to the login
screen. Never retain one household member's state for the next person using a
shared phone. Any provider observer must log IDs only, never names or amounts.

## CI and evidence

`.github/workflows/mobile-ci.yml` runs on mobile pull requests using Flutter
3.47.7: dependency resolution, format check, code generation,
`dart analyze --fatal-infos`, then tests. `flutter analyze` alone does not run
analyzer plugins, so it is not a substitute for `dart analyze` with
`riverpod_lint` configured.

## Remaining verification before submission

This source bundle was inspected in a Linux environment without Flutter/Dart
or Xcode installed. Therefore no claim is made that `dart analyze`, `flutter
test`, Android builds, or iOS builds have passed. Android dev/staging/prod
product flavors are present. iOS still needs three Xcode schemes/configurations
with distinct bundle identifiers and display names, then a build on macOS.
Still required before submission: explicit red/green Riverpod-lint CI evidence,
provider-disposal evidence, family-sharing/frame-switch widget tests, complete
Home/detail loading-empty-data-failure widget coverage, iOS flavor schemes and
a macOS iOS build, plus emulator screenshots/recording. The current local tests
cover the detail data and not-found state but do not claim all of these
acceptance tests are complete.


# Assignment 10.2 — Every Screen Has an Address

## Routes

| Address | Screen and tab | Signed out | Not a member | Back goes to |
|---|---|---|---|---|
| `/home` | Home tab | Sign-in, then Home | Not applicable | Previous platform route / Home root |
| `/stokvels` | Stokvel list tab | Sign-in, then Home | Empty list | Home branch root |
| `/stokvels/:id` | Stokvel detail, Stokvels tab | Sign-in, then Home | `Not found` (same as unknown ID) | Stokvel list |
| `/stokvels/:id/cycles/:cycleId` | Cycle detail nested under stokvel | Sign-in, then Home | `Not found` | Parent stokvel detail |
| `/stokvels/:id/cycles/:cycleId/payout-order` | Server-ordered payout rotation | Sign-in, then Home | `Not found` | Parent cycle detail |
| `/activity` | Activity tab | Sign-in, then Home | Empty activity | Activity root |
| `/profile` | Profile tab | Sign-in, then Home | Not applicable | Profile root |
| `/join/:code` | Invite preview outside the shell | Sign-in, then the remembered invite | Invite preview is shown; joining is a fake demo action | Previous in-app address, or Home after cold-start sign-in |
| `/sign-in` | Fake sign-in | Sign-in | Not applicable | No signed-in page is reachable by Back after sign-out |

Navigation uses `go_router` with `TypedStatefulShellRoute` and `go_router_builder`.
Widgets navigate with generated typed route objects; no `Navigator.push` or raw path strings are used in presentation widgets. Reselecting the active tab returns that branch to its initial location. Other tabs retain their independent navigation stacks.

## The gate

`authRedirect` is a pure function and is unit tested without a widget. Signed-out navigation is sent to `/sign-in`. Only a safe, internal `/join/:code` path is stored in the sign-in query. After sign-in the router refreshes through `refreshListenable` and returns to that invite. Any external URL, malformed path or non-invite destination is discarded and lands on `/home`. Signing out changes the auth provider, refreshes the router and sends the user to sign-in; protected pages cannot be revisited with Back.

The fake sign-in accepts `lerato@example.com`, `sibusiso@example.com` and `thabo@example.com`. Lerato has Treasurer and Member memberships in separate stokvels; Sibusiso is a Member; Thabo is a Member of Ubuntu Savings Club. The persona switcher is built only when `APP_ENV=dev`; it is absent in staging and production. The fake repository selects the matching seeded persona from auth state. The join button is a local demo action only; Week 11 will replace it with the API workflow.

## Deep links

The custom URI scheme is `ronditrack:///`. The Android manifest registers the `ronditrack` scheme for browsable VIEW intents, and iOS `Info.plist` registers the same URL scheme. There is no verified HTTPS App Link because this project does not own and host a domain plus `/.well-known/assetlinks.json`. A verified App Link would require that domain, the asset-links file containing each app signing certificate fingerprint, and matching intent filters. An `adb` command proves Android can dispatch the URI to the installed package; it does not prove domain ownership, App Links verification, or a real tap from another app.

Use these commands from a computer with the relevant flavour installed. Force-stop before each command to test cold start:

```bash
# DEV: application id za.co.ronditrack.ronditrack_mobile.dev
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.dev
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club' za.co.ronditrack.ronditrack_mobile.dev
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.dev
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club/cycles/ubuntu-cycle-5' za.co.ronditrack.ronditrack_mobile.dev
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.dev
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///join/UBUNTU-INVITE' za.co.ronditrack.ronditrack_mobile.dev

# STAGING: application id za.co.ronditrack.ronditrack_mobile.staging
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.staging
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club' za.co.ronditrack.ronditrack_mobile.staging
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.staging
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club/cycles/ubuntu-cycle-5' za.co.ronditrack.ronditrack_mobile.staging
adb shell am force-stop za.co.ronditrack.ronditrack_mobile.staging
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///join/UBUNTU-INVITE' za.co.ronditrack.ronditrack_mobile.staging

# PROD: application id za.co.ronditrack.ronditrack_mobile
adb shell am force-stop za.co.ronditrack.ronditrack_mobile
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club' za.co.ronditrack.ronditrack_mobile
adb shell am force-stop za.co.ronditrack.ronditrack_mobile
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///stokvels/ubuntu-savings-club/cycles/ubuntu-cycle-5' za.co.ronditrack.ronditrack_mobile
adb shell am force-stop za.co.ronditrack.ronditrack_mobile
adb shell am start -a android.intent.action.VIEW -d 'ronditrack:///join/UBUNTU-INVITE' za.co.ronditrack.ronditrack_mobile
```

## Theme and status tokens

Seed colour: `#176B57`. The app follows the system theme (`ThemeMode.system`). Widgets read semantic colours from `RondiStatusColors`; status text is always shown alongside colour.

| Token | Light foreground / background | Light contrast | Dark foreground / background | Dark contrast |
|---|---|---:|---|---:|
| Open | `#0B5D45` / `#E1F4EC` | 6.88:1 | `#A6E9CD` / `#173B31` | 8.88:1 |
| Closed | `#424242` / `#EEEEEE` | 8.66:1 | `#E0E0E0` / `#3A3A3A` | 8.62:1 |
| Paid out | `#174EA6` / `#E8F0FE` | 6.85:1 | `#B7D1FF` / `#1C3558` | 7.99:1 |
| Arrears | `#8A1C1C` / `#FCE8E6` | 7.87:1 | `#FFB4AB` / `#5A1B1B` | 7.70:1 |
| Contribution paid | `#0B5D45` / `#E1F4EC` | 6.88:1 | `#A6E9CD` / `#173B31` | 8.88:1 |
| Contribution pending | `#704500` / `#FFF4D6` | 7.54:1 | `#FFD58A` / `#503700` | 8.02:1 |

Contrast figures are calculated using the WCAG relative-luminance formula (the same ratio used by the WebAIM Contrast Checker) for each foreground/background pair. They exceed 4.5:1 for normal text. Recalculate with a contrast checker before submission if any token changes.

## Layouts

Breakpoints are defined once in `core/layout/window_class.dart`, using available width: compact below 600 dp; medium 600–839 dp; expanded 840 dp and wider. Compact windows use a labelled bottom navigation bar. Medium and expanded windows use a labelled navigation rail. At 840 dp and wider, a stokvel detail address displays the list and selected detail side by side; the selected stokvel remains in the URL when the window is resized.

## Dependencies

Pinned exactly (no caret ranges): `go_router 18.1.1` and `go_router_builder 4.5.2`. The generated route file is created by the existing build_runner pipeline:

```bash
dart pub get
dart run build_runner build --delete-conflicting-outputs
dart format .
dart analyze --fatal-infos
flutter test
```

## Assignment 10.2 evidence still required

Capture real emulator screenshots of Home and a stokvel in light and dark; compact 360 dp at 200% text; expanded tablet list/detail; and the non-member not-found state. Record cold-start cycle deep link then Back, and `/join/:code` signed out through sign-in to invite preview. Run adb cold-start tests for all three flavours. The source bundle cannot supply real emulator screenshots or recordings, and CI must be observed green on GitHub before the PR is ready.


# Assignment 10.3 — Payout Rotation

## Contract notes

- `GET /api/v1/stokvels/{stokvelId}/cycles/{cycleId}/payout-order` returns the canonical ordered list. Each entry contains `memberId`, `memberName`, `position`, `amountInCents`, `payoutDateUtc`, and `status`.
- Status wire values are exactly `next`, `upcoming`, `paid`, and `unknown`. The client maps unknown values to `PayoutStatus.unknown` and displays a safe label.
- The backend selects the next recipient. The client preserves `entries` order and does not sort, count paid entries, sum the pot, or calculate a recipient.
- A non-member receives the same 404 response as an unknown stokvel.
- Only the Treasurer may `POST /api/v1/stokvels/{stokvelId}/cycles/{cycleId}/payout`; other members receive 403. Membership role is read from the database, not token claims.
- Contract implementation rule: membership join order (`JoinedAtUtc`, then `UserId`) defines the stable rotation. Cycle periods rotate through that order. The payout amount is the cycle's `TargetAmount`; the scheduled payout date is the cycle end date. This rule is explicitly implemented in the API and must be confirmed against the product's intended stokvel rules before production use.

## Routes

| Route | Purpose |
|---|---|
| `/stokvels/:id/cycles/:cycleId/payout-order` | View the server-provided payout order for one cycle |

## Theme tokens

| Payout state | Light foreground/background | Dark foreground/background |
|---|---|---|
| Next recipient | `paidOutForeground` / `paidOutBackground` | `paidOutForeground` / `paidOutBackground` |
| Upcoming | `closedForeground` / `closedBackground` | `closedForeground` / `closedBackground` |
| Paid | `contributionPaidForeground` / `contributionPaidBackground` | `contributionPaidForeground` / `contributionPaidBackground` |
| Unknown | `colorScheme.onSurface` / `surfaceContainerHighest` | `colorScheme.onSurface` / `surfaceContainerHighest` |

The payout view reads the existing measured status pairs from `RondiStatusColors`; no feature widget declares a new colour.

## Architecture boundaries

- `features/payouts/domain/` owns typed payout entries, cents, status mapping and the repository interface.
- `features/payouts/data/` owns the fake repository and cycle-keyed provider family.
- `features/payouts/presentation/` owns the screen only; it imports no API persistence or database implementation.
- The provider family key is a stable Dart record `(stokvelId, cycleId)`. It watches persona-scoped home membership before loading data, so another persona receives not-found and auth changes rebuild the provider.
- The API owns ordering, recipient selection, amount and date.

## Assignment 10.1 implementation baseline

The fake repositories and presentation architecture documented in this section
were the Week 10 baseline. Assignment 11.1 below adds the API-backed transport,
repositories, authentication, payout action and fake/API switch without moving
Dio or wire DTOs into domain or presentation code.

# Assignment 11.1 — Real Data

## Contract notes (API contract snapshot)

Contract file: `mobile/contract/openapi-v1.json`. The snapshot must be byte-for-byte
identical to the API repository's `openapi/v1.json`. Record the exact API commit
used for this assignment before opening the pull request:

```powershell
git -C <path-to-api-repository> rev-parse HEAD
```

**API commit used for the final review: `FILL_IN_FROM_API_CHECKOUT`**. The source
archive used while preparing this mobile change does not contain the API Git
metadata, so this value must be captured from the actual API checkout; it must
not be guessed.

1. **Pagination.** `nextPageToken` is a required string. An empty string (`""`)
   means the page is finished. Continuation tokens are bound to the stokvel,
   cycle, filters and sort settings; reusing a token with different parameters
   is rejected with `400 Bad Request`. The data-layer `ApiPageCursor` converts
   the empty string to the domain meaning “no next page”.
2. **Stale writes.** The API uses the integer `Version` field on versioned
   resources and returns `409 Conflict` for a stale version. The mobile domain
   keeps the returned version unchanged. No ETag or `412` convention is used by
   this contract.
3. **Exact wire values.** Membership roles are `Member`, `Treasurer`, and
   `Chairperson`. Cycle statuses are `Open`, `Closed`, and `PaidOut`.
   Payout-order entries use `next`, `upcoming`, and `paid`; the mobile mapper
   maps any unrecognised future value to `unknown`. `ContributionResponse` has
   no status property. Unknown values never grant privileged actions.
4. **Authentication lifetime.** The refresh cookie is named `refresh_token`.
   Access tokens last 15 minutes; refresh tokens last 7 days. Refresh-token
   reuse revokes the token family and has no grace window. This assignment's
   access token is held in memory only. The refresh cookie is held in an
   in-memory cookie jar only; neither is written to persistent storage.
5. **Correlation IDs.** The API returns `X-Correlation-ID` in the response
   header. The ProblemDetails OpenAPI schema does not declare the dynamic
   `correlationId` extension consistently, so the Failure mapper checks the raw
   response body and then the response header. Logs contain the ID but no
   request headers, cookies, query values or bodies.
6. **Membership and role authorization.** A caller who is not a member gets
   `404 Not Found` on membership-protected stokvel/cycle routes, indistinguishably
   from an unknown resource. A member without the required Treasurer role gets
   `403 Forbidden` on treasurer-only actions. A 403 does not clear the session.
7. **Rate limits.** Login is limited to 5 requests per 60 seconds per client IP;
   invites to 10 per minute per authenticated subject (or IP fallback);
   contributions to 25 per 60 seconds per subject; and payout processing to 5
   per 60 seconds per subject. A 429 response supplies `Retry-After` in seconds.
   The client displays that header value; when the header is absent or invalid,
   it does not invent a wait duration.

## Client and data mapping

The mobile client uses hand-written Freezed DTOs rather than Retrofit/swagger
parser generation. The app only calls a small, known set of endpoints; explicit
DTOs avoid generating unused endpoints and the invalid file-download code path
called out in the assignment. `api_contract_models.dart` is the source for
Freezed/JSON generated files. Generated types are confined to
`core/network/data/`. Repositories map DTOs to domain types before providers or
presentation see them. `mobile/tool/check-api-models.py` fails when an OpenAPI
response property is missing from its DTO. `mobile/tool/check-generated.sh`
regenerates the committed client and fails on modified or untracked generated
files.

The data layer maps server-owned integer cents directly to `Cents`; decimal
Rand contribution amounts are converted to cents at the API boundary. UTC
instants remain UTC. API date-only cycle dates are normalized to South African
calendar dates. Roles, statuses and unknown future values are mapped in the
feature data layer; widgets do not import Dio or generated DTOs.

## Transport and environment

One non-auto-dispose Dio provider is shared by the app. Timeouts are 10 seconds
for connect, 15 seconds for receive and 10 seconds for send. The receive timeout
allows for the API's database-backed requests; the client does not add its own
retry loop on top of the API's database retry policy. Only a no-answer GET may
be manually retried after the user selects **Try again**. A write is never
replayed, and 4xx/5xx responses are final. A 401 clears the in-memory session;
a 403 does not.

The logging interceptor emits only method, path, status, elapsed milliseconds
and correlation ID. It never logs headers, cookies, bodies or query values.
The Android `dev` flavor permits cleartext only for the emulator host
`10.0.2.2`; the host-run live test uses `localhost`. Staging and production
require HTTPS. `INTERNET` is declared in
the main manifest so release builds can reach HTTPS APIs. A physical Android
phone needs its laptop LAN address added to both the dev allow-list and the dev
network security XML, plus a local firewall rule.

## Running against a freshly seeded API

1. Copy the root `.env.example` to `.env` and replace the placeholder with a
   local demo password. `.env` is ignored by Git. Do not add the password or a
   password hash to source control.
2. Start the API from the repository root:

   ```powershell
   docker compose up -d --build
   ```

   `DemoUsers__Password` is passed to the API only in Development. It is hashed
   for the three starter personas if they do not already have a password hash.
   To reset local seed data, `docker compose down -v` is destructive: it
   deletes the local database volume. Run it only when you intentionally want a
   fresh database, then start Compose again.
3. Run the Android dev flavor from `mobile/` (replace the placeholder with the
   same local password from `.env`):

   ```powershell
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   dart format lib test
   dart analyze --fatal-infos
   flutter test
   flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define-from-file=config/dev.json --dart-define=DEV_SEED_PASSWORD=<local-password>
   ```

   The development sign-in buttons appear only in the API-backed dev flavor.
   Production builds contain no persona switcher. The `DEV_SEED_PASSWORD` is a
   runtime build define, never a committed value.

## Failure mapping

| API response | Mobile Failure | What the person sees |
|---|---|---|
| 400/422 | `ValidationFailure` or `RuleFailure` | Field messages, or a safe validation message |
| 401 | `UnauthenticatedFailure` | Please sign in again; session cleared |
| 403 | `ForbiddenFailure` | API's safe permission detail; session retained |
| 404 | `NotFoundFailure` | `Not found` |
| 409 | `ConflictFailure` | The information changed; refresh and try again |
| 429 | `RateLimitedFailure` | Wait duration from `Retry-After` when supplied |
| 5xx / HTML proxy response | `ServerFailure` | Apology and correlation reference when available |
| No response / timeout | `NoAnswerFailure` | “You're offline, or we couldn't reach the server”, with Try again for GET |
| Unexpected / malformed response | `ServerFailure` | Safe generic error; no raw stack trace or body |

A single mapper in `core/network/failure.dart` handles Dio errors, proxy HTML,
malformed bodies and `ParallelWaitError`. A 404 nested in parallel calls still
wins so membership-hidden resources stay indistinguishable from missing ones.
Repositories return the sealed `AppResult<T>` (`Success`/`Failed`); providers
unwrap a failure into Riverpod `AsyncError<Failure>`.

## Decisions and verification

- **Result:** sealed `AppResult<T>` was chosen over records so repository
  success/failure branches are exhaustive and carry the domain `Failure` type.
- **Models:** hand-written Freezed/JSON DTOs were selected instead of
  Retrofit/swagger-parser because the app consumes a deliberately small set of
  endpoints and needs no generated HTTP service. DTOs are data-layer only.
- **Timeouts:** connect 10s, send 10s, receive 15s; automatic app retries are
  deliberately disabled; the inspected API configuration does not enable
  EF Core `EnableRetryOnFailure`. Only a user-initiated
  no-answer GET retry is offered; writes and HTTP failures are never replayed.
- **CI:** one check compares mobile's contract snapshot with the API repository's
  `openapi/v1.json`; another compares the snapshot properties with the DTOs and
  regenerates the committed Freezed client. Manual `workflow_dispatch` inputs
  allow the API repository/branch to be selected for the cross-repository check.
- **Retry timing measurement:** capture the API's database-down failure duration
  against the 15-second receive timeout during the live run and enter the measured
  value in the pull request. No measured duration is claimed from this source-only
  review; no EF Core retry policy was found in the inspected API `UseNpgsql` setup.

## Required pull-request evidence (capture from the actual runner/device)

Attach screenshots of Lerato's real Home, non-member `Not found`, the member's
403 message, the 429 wait and a 5xx failure reference beside the same API log
reference. Attach the two intentionally red contract-twist runs, the analyzer
message after the response-field rename, the live-test output, the swap commit
file list, three tests shown failing after their guarded code is deliberately
broken, and the final green CI run. These are environment-generated artefacts;
they must be captured from the real API, device and CI and are not fabricated
by this source patch.

Run the live test only against a fresh local API seed:

```powershell
flutter test --tags live --dart-define=RUN_LIVE_TESTS=true --dart-define=API_BASE_URL=http://localhost:8080 --dart-define=DEV_SEED_PASSWORD=<local-password>
```

The normal test suite skips this tagged live test. Use the exact same password
as the local API `.env` setting.
