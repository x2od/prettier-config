# `@x2od/prettier-config`

> A shared [Prettier](https://prettier.io) config for [X-Squared on Demand](https://www.x2od.com).

## Installation

```bash
npm install --save-dev prettier @x2od/prettier-config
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

**Via `prettier.config.cjs` or `.prettierrc.cjs`:**

<!-- prettier-ignore -->
```js
module.exports = '@x2od/prettier-config';
```

**Via `prettier.config.mjs` or `.prettierrc.mjs`:**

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
- **singleAttributePerLine**: false
- **experimentalTernaries**: true
- **embeddedLanguageFormatting**: "auto"
- **endOfLine**: "lf"
- **apexInsertFinalNewline**: false
- **xmlSelfClosingSpace**: true
- **xmlWhitespaceSensitivity**: "preserve"

**File-specific overrides** are included for the files below. A setting that a line does not name comes from the base settings.

- `*.{cmp,component,page,app,auradoc,design,evt,intf,tokens}` — Aura bundle files, and Visualforce pages and components
  - `**/aura/**` — Aura bundle files use printWidth 80. Visualforce pages and components keep printWidth 180.
  - `**/aura/**/*.{auradoc,design,evt,intf,tokens}` — These files also use spaces and whitespace-insensitive formatting, because they never render as a page. Components, pages, and apps keep Prettier's default whitespace handling, so inline text such as `Hello <b>{!name}</b>,` never gains a visible space.
  - `**/aura/**/*.{cmp,app}` — Aura components and apps keep the CSS, JavaScript, and event handlers inside them as written.
  - `*.{page,component}` — Visualforce pages and components also keep the CSS, JavaScript, and event handlers inside them as written. Formatting can break a merge field that stands alone, such as `{!remoteCall};`. To format them in your project, see [Formatting CSS and JavaScript in Visualforce](#formatting-css-and-javascript-in-visualforce).
- `*.{cls,trigger}` — Apex classes and triggers (tabs, single quotes; triggers use printWidth 200)
- `*.apex` — Anonymous Apex (tabs, single quotes)
- `*.xml` — XML (tabs, printWidth 120)
  - `*-meta.xml`, `**/manifest/*.xml`, `manifest*.xml`, `package*.xml`, `destructiveChanges*.xml` — Salesforce metadata and manifests (4 spaces, to match Salesforce output; printWidth 180)
- `*.{yml,yaml}` — YAML files. The override states the Prettier defaults explicitly, so YAML formatting does not change if the global options change: `bracketSpacing: true`, `endOfLine: "lf"`, `printWidth: 80`, `proseWrap: "preserve"`, `quoteProps: "as-needed"`, `semi: true`, `singleQuote: false`, `tabWidth: 2`, `useTabs: false`
- `*.{json,json5,jsonc}` — JSON, JSON5, and JSONC files (spaces, printWidth 80)
  - `release*.json` — printWidth 140
- `package.json` — `json-stringify` parser (spaces, printWidth 80); `prettier-plugin-pkg` sorts the fields
- `*.{js,cjs,mjs,jsx,ts,cts,mts,tsx}` — JavaScript and TypeScript (tabs, single quotes)
- `.prettierrc*` and `prettier.config.{js,cjs,mjs,ts}` — Prettier config files (printWidth 80). JavaScript config files use the JavaScript quotes and tabs. Other config files use spaces.
- `*.css` — CSS (tabs, double quotes)
- `*.md` — Markdown (spaces)
- `doc*/**/*.html` — HTML in a top folder whose name starts with `doc` (tabs, printWidth 150, Code Guide attribute order)
- `**/lwc/**/*.html` — LWC templates, with the `lwc` parser (tabs, printWidth 120)
- `*.{sh,bash,zsh,bats}`, `.bash*`, `.zsh*`, `.profile`, `.envrc` — Shell scripts (spaces, `indent: 2`, via `prettier-plugin-sh`)
- `.env`, `.env.*`, `*.env`, `*.properties` — Not formatted. `prettier-plugin-sh` reads these files as shell scripts and can change their values, so the config uses the [`ignored` parser](#ignoring-files-in-the-prettier-config) for them.

**Other files:** the plugins also format the files below. They use the base settings.

- `*.svg` and other XML types, such as `*.xsd` and `*.plist` — via `@prettier/plugin-xml`
- `Dockerfile`, `.gitignore` and similar ignore files, `.gitattributes`, `CODEOWNERS`, and shell scripts with no extension — via `prettier-plugin-sh`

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

The config uses this parser for `.env` and `.properties` files only. To ignore other files, add an override that sets `parser: 'ignored'` for them:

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

## Keeping a Reformat Out of `git blame`

A new version of this package can change the format of many files. To keep that change out of `git blame`:

1. Upgrade the package, run `prettier --write .`, and commit the result on its own, with no other changes.
2. Add the full SHA of that commit to a `.git-blame-ignore-revs` file in the repository root:

   ```text
   # Reformat for a new version of @x2od/prettier-config
   <full commit SHA>
   ```

3. Run `git config blame.ignoreRevsFile .git-blame-ignore-revs` locally. GitHub reads this file automatically in its blame view.

## Extending Shared Configurations

You can use this configuration as it is, or extend it for your project. Prettier has no `extends` option like ESLint, so import the config in a JavaScript config file and export your changes. For all the config file names that Prettier accepts, see [Configuration File](https://prettier.io/docs/configuration) in the Prettier documentation.

When you extend the config:

- Spread `...x2odPrettierConfig.overrides` and `...x2odPrettierConfig.plugins`. A key that you set replaces the package's value.
- Install each plugin that you add as a devDependency in your project, for example `npm install --save-dev prettier-plugin-toml`.
- Use 1 pattern with braces for similar extensions, such as `*.{yaml,yml}`. Use an array when 1 pattern cannot match all the files, such as `["**/pmd/*.xml", "ruleset.xml", "pmd*.xml"]`.

**With CommonJS (`.cjs`):**

<!-- prettier-ignore -->
```javascript
// prettier.config.cjs or .prettierrc.cjs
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
// prettier.config.cjs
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
// .prettierrc.mjs or prettier.config.mjs
import x2odPrettierConfig from '@x2od/prettier-config' with { type: 'json' };
// The type attribute is necessary because the main entry of this package is a JSON file.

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

### Long merge fields in page text

Prettier reads a merge field in page text as words, so it can put a line break inside a long one, even inside a quoted string. This applies to Visualforce and to Aura components, which use printWidth 80. To keep a long merge field on 1 line, put `<!-- prettier-ignore -->` before the element that contains it:

<!-- prettier-ignore -->
```html
<!-- prettier-ignore -->
<p>{!IF(LEN(Account.Name) > 10, "A long label that must stay on 1 line", "Another long label")}</p>
```

## Testing the Configuration

The `templates/` folder holds one unformatted sample per file type. The `expected/` folder holds the reviewed Prettier output for each sample.

1. Change the configuration in `index.json` or `.prettierrc.mjs`.
2. Run `npm run test:format`. It copies `templates/` into `test/`, formats `test/` with the current configuration, and compares the result with `expected/`. Any differences are printed.
3. If the differences are correct, run `npm run test:format:update` to replace `expected/` with the new output. Review the changes before you commit them.
4. Run `npm run test:idempotence`. It formats each template twice and fails if any file changes on the second pass or has no parser.
5. Run `npm run test:resolved`. It formats 1 sample for each plugin with the `resolved.mjs` entry, from a folder where the plugin names cannot be found, and compares the result with `expected/`.

To add a sample, put the file in `templates/`, then run `npm run test:format` and review the output. Run `npm run test:format:update` once you accept it.

`test/` is ignored by Git, so do not edit it. Make changes in `templates/` instead.

`npm run test:format` hides the `DEP0190` deprecation warning from `prettier-plugin-apex`. The plugin starts a shell with unescaped arguments. No newer plugin release fixes this yet.
