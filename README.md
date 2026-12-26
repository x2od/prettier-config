# `@x2od/prettier-config`

> A shared [Prettier](https://prettier.io) config for [X-Squared on Demand](https://www.x2od.com).

## Installation

```bash
npm install --save-dev @x2od/prettier-config
```

This config needs Prettier 3.6.0 or later. With an older version, npm stops the install with `ERESOLVE`.

## Basic Usage

Prettier supports multiple ways to reference this config in a project. Choose one:

**Via `package.json`:**

<!-- prettier-ignore -->
```json
{
  "prettier": "@x2od/prettier-config"
}
```

**Via `.prettierrc` (JSON or YAML):**

<!-- prettier-ignore -->
```json
"@x2od/prettier-config"
```

**Via `prettier.config.js` or `.prettierrc.js`:**

<!-- prettier-ignore -->
```js
module.exports = '@x2od/prettier-config';
```

**Via `prettier.config.mjs`, or `.prettierrc.mjs`:**

<!-- prettier-ignore -->
```js
import x2odPrettierConfig from '@x2od/prettier-config' with { type: 'json' };
export default x2odPrettierConfig;
```

### If Prettier cannot find the plugins

With pnpm, or another install that does not hoist dependencies, Prettier can stop with `Cannot find package 'prettier-plugin-apex'`. Use the `resolved.mjs` entry instead. It is the same config, with each plugin resolved from this package.

<!-- prettier-ignore -->
```json
{
  "prettier": "@x2od/prettier-config/resolved.mjs"
}
```

To extend it, import it without a type attribute: `import x2odPrettierConfig from '@x2od/prettier-config/resolved.mjs';`.

## Default Configuration

This config includes sensible defaults optimized for Salesforce development and general web projects:

**Base settings:**

- **printWidth**: 180
- **tabWidth**: 2
- **useTabs**: true
- **singleQuote**: false
- **trailingComma**: "none"
- **bracketSpacing**: true
- **bracketSameLine**: true
- **endOfLine**: "lf"

**File-specific overrides** are included for:

- `.{cmp,component,page,app,auradoc,design,evt,intf,tokens}` — Aura bundle files and Visualforce pages/components
  - Aura bundle files under `**/aura/**` use printWidth 80. Visualforce pages and components keep printWidth 180.
  - `.{auradoc,design,evt,intf,tokens}` also use whitespace-insensitive formatting, because these files never render as a page. Components, pages and apps keep Prettier's default whitespace handling, so inline text such as `Hello <b>{!name}</b>,` never gains a visible space.
  - Visualforce pages and components keep the CSS, JavaScript, and event handlers inside them as written. Formatting can break a merge field that stands alone, such as `{!remoteCall};`. To format them in your project, see [Formatting CSS and JavaScript in Visualforce](#formatting-css-and-javascript-in-visualforce).
- `.{cls,trigger}` — Apex classes and triggers (tabs; triggers use printWidth: 200)
- `*.apex` — Anonymous Apex (tabs)
- `*.xml` — XML; Salesforce metadata (`*-meta.xml`) and manifests (`manifest/*.xml`, `package.xml`, `destructiveChanges*.xml`) use 4-space indentation to match Salesforce output
- `.{yml,yaml}` — YAML files. The override states the Prettier defaults explicitly, so YAML formatting does not change if the global options change: `bracketSpacing: true`, `endOfLine: "lf"`, `printWidth: 80`, `proseWrap: "preserve"`, `quoteProps: "as-needed"`, `semi: true`, `singleQuote: false`, `tabWidth: 2`, `useTabs: false`
- `*.json` — JSON files (printWidth: 80)
- `*.json5` — JSON5 files, formatted with the `json5` parser (printWidth: 80)
- `package.json` — `json-stringify` parser (printWidth: 80); fields are sorted by `prettier-plugin-pkg`
- `*.{js,cjs,mjs,jsx,ts,cts,mts,tsx}` — JavaScript and TypeScript use single quotes
- `.prettierrc*` and `prettier.config.{js,cjs,mjs,ts}` — Prettier config files (printWidth: 80). JavaScript config files use the JavaScript quotes and tabs.
- `*.md` — Markdown (spaces, not tabs)
- `.html` — HTML files: `doc*` with custom attribute grouping; LWC templates with the `lwc` parser
- `*.sh` — Shell scripts (spaces, `indent: 2`, via `prettier-plugin-sh`)

> [!NOTE]
> Standalone SOQL files (`*.soql`) are not formatted. No Prettier plugin parses bare SOQL, so add them to your `.prettierignore` (see below), or [ignore them in your Prettier config](#ignoring-files-in-the-prettier-config).

**Plugins:**

- `prettier-plugin-apex` — Apex language support
- `@prettier/plugin-xml` — XML formatting
- `prettier-plugin-ignored` — [Ignores files from the Prettier config](#ignoring-files-in-the-prettier-config)
- `prettier-plugin-organize-attributes` — HTML attribute organization
- `prettier-plugin-pkg` — `package.json` field sorting
- `prettier-plugin-sh` — Shell / Bash script formatting

## Recommended `.prettierignore`

Prettier won't format these, or shouldn't, in a Salesforce project. Start with this list and add project-specific paths:

```gitignore
# Salesforce CLI state
.sf/
.sfdx/
.localdevserver/

# Static resources are often minified or vendored
**/staticresources/**

# No Prettier parser for standalone SOQL
*.soql

# Build and test output
coverage/
node_modules/
```

## Ignoring Files in the Prettier Config

Many projects can share one Prettier config, but they cannot share a `.prettierignore` file. This config includes [`prettier-plugin-ignored`](https://github.com/tobysmith568/prettier-plugin-ignored), so that you can name ignored files in the config instead. The plugin adds a parser named `ignored`, which returns a file as it is.

> [!WARNING]
> Use this parser only for text files. Prettier still reads each file as text and can write it back. A wide pattern such as `**/staticresources/**` also matches images and ZIP files, and `prettier --write` can damage them. Keep those folders in `.prettierignore`.

The config does not ignore any file by itself. To ignore files, add an override that sets `parser: 'ignored'` for them:

<!-- prettier-ignore -->
```javascript
// .prettierrc.mjs or prettier.config.mjs
import x2odPrettierConfig from '@x2od/prettier-config' with { type: 'json' };

/**
 * @see https://prettier.io/docs/configuration
 * @type {import("prettier").Config}
 */
export default {
  ...x2odPrettierConfig,
  overrides: [
    ...x2odPrettierConfig.overrides,
    {
      files: ['*.soql', '**/generated/**/*.json'],
      options: {
        parser: 'ignored'
      }
    }
  ]
};
```

Put your override after `...x2odPrettierConfig.overrides`. When two overrides match a file, the later one wins.

- **Line endings:** Prettier changes CRLF line endings to LF before the plugin gets the file. The rest of the file stays the same.
- **pnpm and other installs that do not hoist:** extend the [`resolved.mjs` entry](#if-prettier-cannot-find-the-plugins) instead. It resolves this plugin from this package.

## Upgrading to 0.5.0

Version 0.5.0 changes the formatting output for these files. The first `prettier --write` after upgrading reformats them:

- **JSON5** (`*.json5`) uses the `jsonc` parser instead of `json5`.
- **Aura bundle markup** (`**/aura/**/*.{cmp,app,auradoc,design,evt,intf,tokens}`) uses printWidth 80 instead of 180. Visualforce pages and components keep 180.
- **package.json** uses printWidth 80 instead of 180.

Follow the same steps as in [Upgrading to 0.2.0](#upgrading-to-020) to keep this reformat out of `git blame`.

## Upgrading to 0.2.0

The first `prettier --write` after upgrading to 0.2.0 will reformat many files in your project:

- **Apex** (`*.cls`, `*.trigger`, `*.apex`) switches from spaces to tabs, so every Apex file changes.
- **Aura bundle files** (`*.app`, `*.auradoc`, `*.design`, `*.evt`, `*.intf`, `*.tokens`) are formatted for the first time. Apps use Prettier's default whitespace handling, like components; the other five use whitespace-insensitive formatting, which nests one tag per line.
- **Manifests** (`manifest/*.xml`, `package.xml`, `destructiveChanges*.xml`) switch from tabs to 4-space indentation, matching Salesforce metadata files.
- **SOQL files** (`*.soql`) are no longer matched by any override. Add `*.soql` to your `.prettierignore` (see above), or `prettier --check` will report errors for them.

To keep this reformat out of `git blame`:

1. Upgrade the package, run `prettier --write .`, and commit the result on its own, with no other changes.
2. Add that commit's full SHA to a `.git-blame-ignore-revs` file in the repository root:

   ```text
   # Reformat for @x2od/prettier-config 0.2.0
   <full commit SHA>
   ```

3. Run `git config blame.ignoreRevsFile .git-blame-ignore-revs` locally. GitHub reads this file automatically in its blame view.

## Extending Shared Configurations

While this configuration is designed to be used as-is, you can extend it if your project requires custom overrides. Prettier does not offer an "extends" mechanism like ESLint.

Prettier uses [cosmiconfig](https://github.com/davidtheclark/cosmiconfig) for
configuration file support. This means you can configure prettier via:

- A `.prettierrc` file, written in YAML or JSON, with optional extensions: `.yaml/.yml/.json`.
- A `prettier.config.js`, `.prettierrc.js`,`prettier.config.mjs`, or `.prettierrc.mjs` file that exports an object.
- A `"prettier"` key in your `package.json` file.

To extend the configuration, import/require it in a JavaScript config file and export your modifications:

**With CommonJS (`.js`):**

<!-- prettier-ignore -->
```javascript
// prettier.config.js or .prettierrc.js
const x2odPrettierConfig = require('@x2od/prettier-config');

/**
 * @see https://prettier.io/docs/configuration
 * @type {import("prettier").Config}
 */
module.exports = {
  ...x2odPrettierConfig,
  printWidth: 100,
  overrides: [
    ...x2odPrettierConfig.overrides,
    {
      files: '*.toml',
      options: {
        useTabs: false
      }
    }
  ],
  plugins: [...x2odPrettierConfig.plugins, 'prettier-plugin-toml']
};
```

If you only need to change top-level options, you can inline the `require()` call:

<!-- prettier-ignore -->
```javascript
// prettier.config.js
/**
 * @see https://prettier.io/docs/configuration
 * @type {import("prettier").Config}
 */
module.exports = {
  ...require('@x2od/prettier-config'),
  printWidth: 120
};
```

> [!WARNING]
> Don't set `overrides` or `plugins` in the inline form. A key you set replaces the package's value entirely instead of adding to it, so you would lose every built-in override (Apex, XML, LWC, and so on) or plugin. To add overrides or plugins, use the form above and spread `...x2odPrettierConfig.overrides` and `...x2odPrettierConfig.plugins`.

**With ES modules (`.mjs`):**

<!-- prettier-ignore -->
```javascript
// .prettierrc.mjs or prettier.config.mjs ESM
import x2odPrettierConfig from '@x2od/prettier-config' with { type: 'json' };
// The json type specification is because this package has a JSON configuration file.
// If your package exports javascript, you will not need this.

/**
 * @see https://prettier.io/docs/configuration
 * @type {import("prettier").Config}
 */
const config = {
  ...x2odPrettierConfig,
  $schema: 'https://json.schemastore.org/prettierrc',
  printWidth: 180,
  overrides: [
    ...x2odPrettierConfig.overrides,
    {
      files: '*.toml',
      options: {
        useTabs: false
      }
    }
  ],
  plugins: [...x2odPrettierConfig.plugins, 'prettier-plugin-toml']
};

export default config;
```

Note that additional plugins must be added as devDependencies in the project (for example, `npm install --save-dev prettier-plugin-toml`).

## Formatting CSS and JavaScript in Visualforce

You can use CSS and JavaScript in Visualforce pages and components with this config. Prettier keeps them as you wrote them, and only moves each block to match the indentation around it.

The config does this because Prettier can read a merge field that stands alone as JavaScript. It then changes `{!remoteCall};` to `{ !remoteCall; }`, and the page stops working. Prettier shows no error.

To format CSS and JavaScript in your project, turn the option on:

<!-- prettier-ignore -->
```javascript
// .prettierrc.mjs or prettier.config.mjs
import x2odPrettierConfig from '@x2od/prettier-config' with { type: 'json' };

/**
 * @see https://prettier.io/docs/configuration
 * @type {import("prettier").Config}
 */
export default {
  ...x2odPrettierConfig,
  overrides: [
    ...x2odPrettierConfig.overrides,
    {
      files: '*.{page,component}',
      options: {
        embeddedLanguageFormatting: 'auto'
      }
    }
  ]
};
```

> [!WARNING]
> Before you format, protect each merge field that stands alone. Put `<!-- prettier-ignore -->` before the `<script>` block, or before the element that has the event handler. Then review the changes before you commit them.

<!-- prettier-ignore -->
```html
<!-- prettier-ignore -->
<script>
  {!remoteCall};
</script>

<!-- prettier-ignore -->
<input type="button" value="Run" onclick="{!jsCall}" />
```

- **A block that does not change can still be at risk.** One line that is not valid JavaScript makes Prettier leave the whole block. When you correct that line, Prettier formats the block.
- **Quotes can change.** Prettier can change `'{!Account.Name}'` to `"{!Account.Name}"`. A value that contains `"` then breaks the script, so use `JSENCODE` for record values.

## Configuration Considerations

When adding overrides, prefer a single string pattern with curly-brace alternation for extensions that share a stem:

<!-- prettier-ignore -->
```json
{
  "files": "*.{yaml,yml}",
  "options": {
    "singleQuote": true
  }
}
```

`files` also accepts an array of patterns, which is the right choice when the globs can't be expressed as one alternation (e.g. `["**/pmd/*.xml", "ruleset.xml", "pmd*.xml"]`).

When extending sections like `overrides` and `plugins`, be sure to spread the original config's values (`...x2odPrettierConfig.overrides` and `...x2odPrettierConfig.plugins`) to preserve them. If adding plugins, install them as local devDependencies.

## Testing the Configuration

The `templates/` folder holds one unformatted sample per file type. The `expected/` folder holds the reviewed Prettier output for each sample.

1. Change the configuration in `index.json` or `.prettierrc.mjs`.
2. Run `npm run test:format`. It copies `templates/` into `test/`, formats `test/` with the current configuration, and compares the result with `expected/`. Any differences are printed.
3. If the differences are correct, run `npm run test:format:update` to replace `expected/` with the new output. Review the changes before you commit them.
4. Run `npm run test:idempotence`. It formats each template twice and fails if any file changes on the second pass or has no parser.

To add a sample, put the file in `templates/`, then run `npm run test:format` and review the output. Run `npm run test:format:update` once you accept it.

`test/` is ignored by Git, so do not edit it. Make changes in `templates/` instead.

`npm run test:format` hides the `DEP0190` deprecation warning from `prettier-plugin-apex`. The plugin starts a shell with unescaped arguments. No newer plugin release fixes this yet.
