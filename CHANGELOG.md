# Changelog

## [5.0.0](https://github.com/tmux-revamped/tmux-time-revamped/compare/v4.0.1...v5.0.0) (2026-12-28)

* feat!: shorten and hide clocks on narrow clients ([a0bf369](https://github.com/tmux-revamped/tmux-time-revamped/commit/a0bf3691dc040e08f463e8153f0e248e883e5111))

### Bug Fixes

* **ci:** keep node_modules out of coverage gate ([dd8a63f](https://github.com/tmux-revamped/tmux-time-revamped/commit/dd8a63fecc51d2b32541fa5767f2577c19ab45f2))
* offer no file after a fish option's value ([a051871](https://github.com/tmux-revamped/tmux-time-revamped/commit/a0518715a3b2e488c437c2087b96bdcfc771280d))

### Features

* notify when the countdown reaches its target ([c49603b](https://github.com/tmux-revamped/tmux-time-revamped/commit/c49603bd9c4f54dc65cc97ef8b624952aa9bf685))

### BREAKING CHANGES

* @time_revamped_compact, --compact and
TIME_REVAMPED_COMPACT now name the placeholders a narrow client keeps.
The 0/1 switch for short city labels they used to set is
@time_revamped_short_cities, --short-cities and
TIME_REVAMPED_SHORT_CITIES, with the same values; a configuration that
sets @time_revamped_compact to 1 must rename it.

## [4.0.1](https://github.com/tmux-revamped/tmux-time-revamped/compare/v4.0.0...v4.0.1) (2026-12-01)

### Bug Fixes

* meet the family's lint and test rules ([629c1ea](https://github.com/tmux-revamped/tmux-time-revamped/commit/629c1ead9d6b67bf571fcaf295622221fcc029a6))

## [4.0.0](https://github.com/tmux-revamped/tmux-time-revamped/compare/v3.0.0...v4.0.0) (2026-11-19)

* feat!: rewrite the plugin in POSIX sh ([76f1233](https://github.com/tmux-revamped/tmux-time-revamped/commit/76f1233eac5570a5a53a7b6ea15203b38af1d1bc))

### BREAKING CHANGES

* the script moved from src/time.sh to
bin/time-revamped. A placeholder is printed by "time-revamped status
NAME", where it was "time.sh NAME", and "time.sh start" is now
"time-revamped apply". bash is no longer required, and the calendar
popup runs without it. A 12 hour clock prints AM and PM under the C
locale, where it used to follow the locale. doctor prints one row per
dependency, where it printed OK and BAD lines. The environment knobs
GEOIP_TIMEOUT, TIME_ZONEINFO_DIR, TICKER_MAX_TICKS and CACHE_* are
gone.

## [3.0.0](https://github.com/tmux-revamped/tmux-time-revamped/compare/v2.0.0...v3.0.0) (2026-11-18)

### Bug Fixes

* **family:** fail when git cannot read a mode ([bf831c5](https://github.com/tmux-revamped/tmux-time-revamped/commit/bf831c5158962483e9d7a79c2dbbc0779d08ff41))
* **family:** honor only active exceptions ([3c3c5bf](https://github.com/tmux-revamped/tmux-time-revamped/commit/3c3c5bf6c3349466e111e3f2d3fedd56eb5074f9))
* **family:** reject unquoted replacements ([3b87367](https://github.com/tmux-revamped/tmux-time-revamped/commit/3b873672438683f0304d7685b98cc80bab43e32b))
* **family:** require executable entry points ([de79809](https://github.com/tmux-revamped/tmux-time-revamped/commit/de79809c8c56d902ad0d849b9fa4490497d645c9))

### Documentation

* add the settings and value rules ([e569333](https://github.com/tmux-revamped/tmux-time-revamped/commit/e5693333fe9d9aa4607687740b7ea33e8320daa0))

### Features

* add a shared desktop notifier ([1b954bb](https://github.com/tmux-revamped/tmux-time-revamped/commit/1b954bb236dc8fbfe58d4ebbc4a849ab47ea9465))
* **family:** accept bot updates in the audit ([edd045b](https://github.com/tmux-revamped/tmux-time-revamped/commit/edd045bbe5187a5e99b344f25696a9efa525d6e8))

### BREAKING CHANGES

* decided on its own, apart from the alias rule, which
is about names.

## [2.0.0] - 2026-10-17

### Added

* `@time_revamped_render 'options'` replaces the `#()` calls with tmux option
  reads, written by one background process per server once a minute, just after the minute changes. tmux reruns a `#()` call on every redraw, so a
  shared bar ran each clock about once a second and painted them one by one.
* `@time_revamped_icon_position`. Set to `before`, each clock leads with its
  time-of-day icon, then the place and the time.

### Changed

* **Breaking:** the actions menu moves from `prefix + T` to `prefix + M-t`, the
  key the family allocation gives this plugin, so `T` goes back to tmux's own
  binding. Set `@time_revamped_menu_key` to `T` to keep the old key. The
  calendar, copy and mark actions stay unbound by default.
* The options-mode background process reads every option it needs in one tmux
  call per tick, sends its cache writes and published values in a second, and
  keeps its functions out of the environment of the commands it runs. Options
  mode wakes once a minute, one second after the minute changes, instead of
  every few seconds.

### Fixed

* The DST warning ran `date --version` once for every day of its horizon on
  every render, fifteen extra processes with the default horizon. The date
  flavor is now detected once per process.
* The calendar popup ran its `read -rsn1 -p` under tmux's default shell, which
  zsh and dash reject, so with either as the default shell the popup closed at
  once or printed an error. The popup now runs its script with bash.
* With `@time_revamped_local_source 'geoip'`, the city from the network
  response reached the status line unfiltered except for `<`, `>` and `{`, so
  a response holding `#(...)` ran a command through tmux. A city is now
  accepted only when it holds letters, digits, spaces, UTF-8 characters and `.
  , ' -`, and any `#` is doubled before tmux sees it.
* In options mode, running the entry point a second time, as two overlapping
  config reloads do, found no placeholders left in the status line and
  published nothing, which froze every value. A metric whose option read is
  already on the status line now counts as used.

## [1.2.0] - 2026-06-30

### Added

* Developer time formats: `#{time_epoch}` (unix seconds), `#{time_iso}`
  (ISO 8601 with a colon in the offset), and `#{time_offset}` (the local UTC
  offset as `UTC+02:00`).
* Calendar fields: `#{time_week}` (ISO 8601 week number) and `#{time_doy}`
  (day of the year).
* `#{time_until}`: a countdown to `@time_revamped_countdown_target`, with an
  optional label and a "done" message once the target passes.
* `#{time_elapsed}`: a stopwatch since the mark stored by the mark action.
* `#{time_dst}`: a "DST in Nd" warning when a zone's UTC offset is about to
  change within `@time_revamped_dst_horizon` days.
* `#{time_overlap}`: the shared working-hours window across the configured
  zones, expressed in the local zone, or a "no overlap" message.
* World-clock decorations: a relative-day badge per zone
  (`@time_revamped_relative_day`), dimming a zone outside working hours
  (`@time_revamped_work_hours` with `@time_revamped_work_start` and
  `@time_revamped_work_end`), and a highlight on the primary zone
  (`@time_revamped_primary`).
* Interactive actions, bound through a mockable seam: a prefix menu
  (`prefix + T`), a calendar popup, copy the timestamp to the tmux buffer and
  the system clipboard, set a stopwatch mark, and a `doctor` report that
  validates the configured timezone names.

All date arithmetic is pure shell, identical on BSD and GNU `date`, and every
clock read sits behind a seam so the work stays non-blocking and the live model
is unchanged.

## [1.1.1] - 2026-06-23

### Changed

* Self-audit for the family hardening pass. Alongside the clock and date, the
  plugin renders additional time zones for distributed teams, and the colors are
  named colors safe under tmux 3.7 format expansion. No code change needed.

## [1.1.0] - 2026-06-20

### Added

* Separate `sunrise` and `sunset` period icons. World-clock icons now use seven
  hour buckets instead of five, so a dawn glyph (`@time_revamped_sunrise_icon`,
  hours 05 to 08) and a dusk glyph (`@time_revamped_sunset_icon`, hours 18 to 20)
  can be configured independently. Color buckets are unchanged, and every icon
  option still defaults to empty.

## [1.0.0] - 2026-06-20

### Added

* Local clock placeholders: `#{time}`, `#{time_date}`, `#{time_clock}`, with
  configurable date and time formats, including a `hide` option for each.
* World clocks via `#{time_zones}`: any number of timezones, each rendered with
  its abbreviation or a compact city label and the local time.
* Time-of-day coloring per timezone: morning, day, afternoon, evening, and night
  buckets, with a weekend override and an optional per-period icon.
* Non-blocking design: the clock is computed live from a single `date` call, with
  no temp files and all configuration in tmux server options.
