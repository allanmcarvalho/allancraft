# Changelog

## [1.0.0] - 2026-12-21

### Features

- **Manage version and README metadata with Artisan Toolbox Maintainer** (`6179b1d`)
  Moves version and README metadata management into Artisan Toolbox Maintainer. The repository configuration lets maintainers choose separate AI providers and models for commit messages, release type suggestions, release notes, and changelog updates. Providers default to OpenAI, the project locale defaults to English, and Git diffs default to line-by-line output. Quality presets cover Rector, Pint, Pest, Vite+, Vue type checking, and PHPStan; Pest parallelism is off by default, and PHPStan defaults to a 2 GB memory limit. This is marked as a breaking change to the repository's release tooling; maintainers should use Maintainer for version and README metadata updates.

- **Activate AllanCraft automatically for web development tasks** (`8d2c892`)
  Adds a Laravel Boost guideline that tells Codex and Claude Code to load the `allancraft` skill before web development work and consult only the skills relevant to the task. The guideline defers to project-specific instructions and the tools already installed. Direct GitHub imports copy skills only, so users installing that way must add the activation guideline manually.

- **Expand the AllanCraft Boost skill library** (`ad47585`)
  Adds guidance for framework-native architecture, explicit module contracts, mobile-first and WCAG 2.2 AA frontend work, repository hygiene, English Conventional Commits, Laravel and PHP development, and version-aware Inertia integration. The Laravel and Inertia skills cover entity-grouped CRUD, invokable controllers, typed actions and forms, compatible migrations, retry-safe jobs, partial reloads, and Reverb/Echo subscriptions. Stack and operations references help teams check installed versions, reuse existing tools, and configure deployment, queues, caching, and broadcasting. The frontend guidance recommends Tailwind CSS and the Awesome tooling for new projects and authorized migrations while preserving PrimeVue and existing preferences and formatting integrations in legacy projects.

- **Introduce the AllanCraft web development skill catalog** (`fb579b6`)
  Packages the initial Codex and Claude Code skill catalog as the proprietary `allanmcarvalho/allancraft` Composer library, requiring PHP `^8.5`, Laravel Boost `^2.0`, and Artisan Toolbox Maintainer `^1.15`. The README recommends installing `1.x-dev` as a development dependency through a Composer VCS repository and running `boost:install` or `boost:update`. It also documents listing or importing skills from GitHub and authenticating to a private repository with `boost.github.token` or `services.github.token`. With Boost 2.11.2, remote imports must be refreshed by rerunning `boost:add-skill`; when switching to Composer, remove or update old copies in `.ai/skills/`. The catalog includes an accessibility skill for auditing existing interfaces against WCAG 2.2 AA. Its audit script uses pinned axe and pa11y versions for URLs and pa11y for local files, supports text and JSON reports, and exits nonzero rather than reporting a violation total when a required scan fails or its report is invalid. The skill also requires manual keyboard, screen-reader, and visual checks.

### Continuous Integration

- **Require the validation workflow for releases** (`a71f9d8`)
  Makes `validate.yml` a required workflow in Artisan Toolbox Maintainer's release configuration, with a default timeout of 900 seconds. Release maintainers must now account for the validation result before completing a release.
