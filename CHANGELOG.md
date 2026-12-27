# Changelog

## [0.9.1](https://github.com/x2od/prettier-config/compare/v0.9.0...v0.9.1) (2026-12-27)


### 🐛 Bug Fixes

* **husky:** Lint commit messages with the current rules ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))
* **husky:** Skip lint-staged when it is not installed ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))
* **scripts:** Run renovate:validate without a change to package.json ([#142](https://github.com/x2od/prettier-config/issues/142)) ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))


### ✅ Tests

* **resolved:** Load each plugin through the resolved.mjs entry ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))
* **scripts:** Add a test script that runs all the tests ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))


### 🔧 Miscellaneous Chores

* **scripts:** Remove the minor and patch version scripts ([ec42f29](https://github.com/x2od/prettier-config/commit/ec42f2939502665ea90be82933195f28823e64f5))

## [0.9.0](https://github.com/x2od/prettier-config/compare/v0.8.1...v0.9.0) (2026-12-27)


### ✨ Features

* **config:** Apply the Salesforce manifest style to more manifests ([526fa58](https://github.com/x2od/prettier-config/commit/526fa58de1564d08602f8f6653dec26887b84be5))
* **config:** Indent all common shell files with 2 spaces ([526fa58](https://github.com/x2od/prettier-config/commit/526fa58de1564d08602f8f6653dec26887b84be5))
* **config:** Keep .env and .properties values as written ([#139](https://github.com/x2od/prettier-config/issues/139)) ([526fa58](https://github.com/x2od/prettier-config/commit/526fa58de1564d08602f8f6653dec26887b84be5))
* **prettier-plugin-ignored:** Enable the plugin to ignore files from a Prettier config ([#137](https://github.com/x2od/prettier-config/issues/137)) ([ffc931a](https://github.com/x2od/prettier-config/commit/ffc931ab27d11445f34260568f04ea6f0ae8d4d3))


### 🔧 Miscellaneous Chores

* **renovate:** Open pull requests for all GitHub Actions updates ([49682da](https://github.com/x2od/prettier-config/commit/49682da827156c94eb0ada106f207c2cab7b48fc))
* **vscode:** Turn on strict mode for Better Comments ([ffc931a](https://github.com/x2od/prettier-config/commit/ffc931ab27d11445f34260568f04ea6f0ae8d4d3))


### 📝 Documentation

* **readme:** Correct the install, extend, and file type sections ([526fa58](https://github.com/x2od/prettier-config/commit/526fa58de1564d08602f8f6653dec26887b84be5))
* **readme:** Correct the override list and remove old upgrade notes ([ffc931a](https://github.com/x2od/prettier-config/commit/ffc931ab27d11445f34260568f04ea6f0ae8d4d3))
* **visualforce:** Explain how to format embedded CSS and JavaScript ([ffc931a](https://github.com/x2od/prettier-config/commit/ffc931ab27d11445f34260568f04ea6f0ae8d4d3))


### 👷 Continuous Integration

* **release-please:** Publish to npm from a separate job with no token ([#140](https://github.com/x2od/prettier-config/issues/140)) ([49682da](https://github.com/x2od/prettier-config/commit/49682da827156c94eb0ada106f207c2cab7b48fc))
* **release-please:** Start release pull request checks without approval ([#141](https://github.com/x2od/prettier-config/issues/141)) ([4c260cb](https://github.com/x2od/prettier-config/commit/4c260cbe0b162675a79637a3540da0ac355bd495))

## [0.8.1](https://github.com/x2od/prettier-config/compare/v0.8.0...v0.8.1) (2026-12-26)


### 🐛 Bug Fixes

* **config:** Apply the config file rule only to Prettier config files ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))
* **config:** Keep Visualforce merge fields intact ([#134](https://github.com/x2od/prettier-config/issues/134)) ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))
* **plugins:** Add an entry that finds the plugins with pnpm ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))
* **prettier:** Require Prettier 3.6.0 or later ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))


### ✅ Tests

* Idempotence` pass. ([f957270](https://github.com/x2od/prettier-config/commit/f9572709a567cd2a6fc0ea583e5c8f4e53a46255))


### 👷 Continuous Integration

* **format-check:** Combine the two formatting-check workflows ([#136](https://github.com/x2od/prettier-config/issues/136)) ([f957270](https://github.com/x2od/prettier-config/commit/f9572709a567cd2a6fc0ea583e5c8f4e53a46255))
* **format-check:** Test every pull request for format changes ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))
* **prettier:** Rename the verify job to prettier-verify ([fdd8c42](https://github.com/x2od/prettier-config/commit/fdd8c42ff8d3dde8631301023defff1a033c5101))
* **release-please:** Keep a new run from cancelling a package upload ([73b4cc8](https://github.com/x2od/prettier-config/commit/73b4cc8f85855434f4a00b4bd539ad2c2367e8cb))

## [0.8.0](https://github.com/x2od/prettier-config/compare/v0.7.0...v0.8.0) (2026-12-26)


### ⚠ BREAKING CHANGES

* **prettier-plugin-apex:** `prettier-plugin-apex` 3.0.0 changes the layout of Apex code to match Prettier core, so most Apex codebases will see formatting changes the next time Prettier runs, and no option keeps the 2.x layout.

### ✨ Features

* **json:** Widen printWidth for release configuration files ([#120](https://github.com/x2od/prettier-config/issues/120)) ([55aed55](https://github.com/x2od/prettier-config/commit/55aed55938eff1498b42666bc955b63dccf550c4))


### ✅ Tests

* **apex:** Add format samples for prettier-plugin-apex 3.0.0 ([#133](https://github.com/x2od/prettier-config/issues/133)) ([999c19c](https://github.com/x2od/prettier-config/commit/999c19c6e1797be1f4e89323b33c751575d5c78c))


### 🔧 Miscellaneous Chores

* **config:** Migrate Renovate config ([#126](https://github.com/x2od/prettier-config/issues/126)) ([2881bdd](https://github.com/x2od/prettier-config/commit/2881bdd0ae7964ac2d7c6b37b043a44ba6aa19d7))


### 📦 Build System

* **deps:** Bump axios from 1.20.0 to 1.23.0 ([#132](https://github.com/x2od/prettier-config/issues/132)) ([5db194a](https://github.com/x2od/prettier-config/commit/5db194a7f6b7dea3a769e3075c23a9533d01f4e9))
* **deps:** Bump follow-redirects from 1.16.1 to 1.16.2 ([#119](https://github.com/x2od/prettier-config/issues/119)) ([8f001d8](https://github.com/x2od/prettier-config/commit/8f001d837a0f48932b31f5648c1eac66fd27a3cd))
* **deps:** Bump joi from 18.3.0 to 18.3.2 ([#123](https://github.com/x2od/prettier-config/issues/123)) ([fadb500](https://github.com/x2od/prettier-config/commit/fadb500d36fe44181ba821f2e52b872362c61422))
* **deps:** Remove release-please devDependency ([#130](https://github.com/x2od/prettier-config/issues/130)) ([1e8d192](https://github.com/x2od/prettier-config/commit/1e8d192acf9d39bd87f9ab8c13d02684c0f32a82))
* **lint-staged:** Update devDependency lint-staged from 17.6.0 to 17.7.1 ([#125](https://github.com/x2od/prettier-config/issues/125)) ([88803ca](https://github.com/x2od/prettier-config/commit/88803caa7a9e0c6db6c2757c07c0c7f7795117d1))
* **prettier-plugin-apex:** Update dependency prettier-plugin-apex from 2.3.0 to 3.0.0 ([#131](https://github.com/x2od/prettier-config/issues/131)) ([b274d92](https://github.com/x2od/prettier-config/commit/b274d92d657ca6308890f4992af7dbd1b6a53e16))
* **prettier:** Update devDependency prettier from 3.10.0 to 3.10.1 ([#124](https://github.com/x2od/prettier-config/issues/124)) ([2e8be26](https://github.com/x2od/prettier-config/commit/2e8be260b059c669e09724aa1eb7307325e3fac1))
* **prettier:** Update devDependency prettier from 3.10.1 to 3.10.3 ([#127](https://github.com/x2od/prettier-config/issues/127)) ([6535a09](https://github.com/x2od/prettier-config/commit/6535a0903dc2422d49c1d2f4bba72a1194702e39))
* **prettier:** Update devDependency prettier from 3.9.10 to 3.10.0 ([#121](https://github.com/x2od/prettier-config/issues/121)) ([740ddf7](https://github.com/x2od/prettier-config/commit/740ddf71a12994aa1eb0d21247c524894af1492c))

## [0.7.0](https://github.com/x2od/prettier-config/compare/v0.6.1...v0.7.0) (2026-10-29)


### ✨ Features

* **tabs:** Default to tabs for accessibility ([#117](https://github.com/x2od/prettier-config/issues/117)) ([141acb1](https://github.com/x2od/prettier-config/commit/141acb139e4890468616d23442302c6a4029d830))


### 📦 Build System

* Change recommended extensions ([af4d85f](https://github.com/x2od/prettier-config/commit/af4d85f8e7387be6772762459ef41cdedd0b8392))

## [0.6.1](https://github.com/x2od/prettier-config/compare/v0.6.0...v0.6.1) (2026-10-25)


### 🐛 Bug Fixes

* **test:** Ignore .DS_Store files in the format check ([93c6a6d](https://github.com/x2od/prettier-config/commit/93c6a6d194d3ba86896c8d8b87d2bfb2f0f40612))
* **yaml:** Change YAML styling to Prettier defaults ([#116](https://github.com/x2od/prettier-config/issues/116)) ([93c6a6d](https://github.com/x2od/prettier-config/commit/93c6a6d194d3ba86896c8d8b87d2bfb2f0f40612))


### 🎨 Styles

* **workflows:** Format workflow YAML with new Prettier config ([93c6a6d](https://github.com/x2od/prettier-config/commit/93c6a6d194d3ba86896c8d8b87d2bfb2f0f40612))


### 📦 Build System

* **deps:** Bump follow-redirects from 1.16.0 to 1.16.1 ([#114](https://github.com/x2od/prettier-config/issues/114)) ([4af7c7b](https://github.com/x2od/prettier-config/commit/4af7c7baf01409d0196612de2dea6ec78769b38d))

## [0.6.0](https://github.com/x2od/prettier-config/compare/v0.5.0...v0.6.0) (2026-10-20)


### ✨ Features

* **json5:** Remove json5 to jsonc parser override ([5cdbe00](https://github.com/x2od/prettier-config/commit/5cdbe00e57b3c01c44a57bc082b830e39ee25f7a))


### 🔧 Miscellaneous Chores

* **renovate:** Follow the shared x2od/.github Renovate preset ([#111](https://github.com/x2od/prettier-config/issues/111)) ([6e73063](https://github.com/x2od/prettier-config/commit/6e73063e2d245323c3ab88f971b798f92c76665f))


### 📝 Documentation

* **memory:** Point the commit conventions note to renovate.jsonc ([#113](https://github.com/x2od/prettier-config/issues/113)) ([61374ca](https://github.com/x2od/prettier-config/commit/61374ca181ded124a3d0a03e745e5fc3c43bbc32))

## [0.5.0](https://github.com/x2od/prettier-config/compare/v0.4.2...v0.5.0) (2026-10-20)


### ⚠ BREAKING CHANGES

* **format:** The Prettier output for Aura and Visualforce markup changes, because markup now formats at 80 columns instead of 180 columns. The next format run rewraps every line longer than 80 columns in `.cmp`, `.app`, `.component`, `.page`, `.evt`, `.intf`, `.design`, `.auradoc`, and `.tokens` files. The `.evt`, `.intf`, `.design`, `.auradoc`, and `.tokens` files in an `aura` folder also change from `htmlWhitespaceSensitivity: "css"` to `"ignore"`. Prettier now puts each of their tags on its own line. The Aura settings now apply only to files inside an `aura` folder. A project that runs `prettier --check` in CI or in a hook fails until the project formats these files again.
    #### Migration
    - Run `npx prettier --write .` after the upgrade, and commit the result
    on its own.
    - Read the diff of the `.page`, `.component`, `.cmp`, and `.app` files
    before you merge it, because white space between tags can change the
    rendered page.
    - Keep Aura bundles in an `aura` folder, as the Salesforce DX project
    layout requires.

### ✨ Features

* **aura:** Apply the Aura overrides only to files in an aura folder ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **aura:** Ignore white space between tags in five Aura file types ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **config:** Narrow Aura and Visualforce markup to 80 columns ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **format:** Add a test module for the Prettier configuration ([#108](https://github.com/x2od/prettier-config/issues/108)) ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))


### 🐛 Bug Fixes

* **aura:** Stop rewriting Aura expressions in .cmp and .app files ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **config:** Use jsonc for JSON5 and 80 columns for package.json ([#106](https://github.com/x2od/prettier-config/issues/106)) ([ed01ccd](https://github.com/x2od/prettier-config/commit/ed01ccdcfe0b348fbbcaba4797c67ca01ed77c11))
* **readme:** Update to include 0.5.0 breaking changes ([8b37cdc](https://github.com/x2od/prettier-config/commit/8b37cdce1ada17d864120cdf8f89583361c90c7a))


### ✅ Tests

* **format:** Add a check that a second format pass changes nothing ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **format:** Add sample templates and reviewed expected output ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **json5:** Cover JSON5 and JSONC syntax in the sample templates ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))


### 🔧 Miscellaneous Chores

* **husky:** Run the format check in the pre-commit hook ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **prettier:** Drop the local overrides from .prettierrc.mjs ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **renovate:** Use renovate.jsonc shared preset from x2od/.github ([4b4bddd](https://github.com/x2od/prettier-config/commit/4b4bddde5caa0f4937b34f53dd6d376df7b6f10d))
* **vscode:** Recommend better-json5 and map json5 files to it ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))


### 📝 Documentation

* **readme:** Add a Testing the Configuration section ([c1537a9](https://github.com/x2od/prettier-config/commit/c1537a9e54e7ba0f83b246e31dd6d8897829c4a7))
* **readme:** Document 0.5.0 formatting changes ([a89262d](https://github.com/x2od/prettier-config/commit/a89262df4a10a50b8b74f589a74d85365ad2d8af))


### ⏪ Reverts

* **visualforce:** Keep old VF print width, update tests ([e06b1c4](https://github.com/x2od/prettier-config/commit/e06b1c4fb7d39f8133e5add3d90739111caf3221))


### 👷 Continuous Integration

* **format:** Run the format check on index.json changes and on demand ([#109](https://github.com/x2od/prettier-config/issues/109)) ([d22c18f](https://github.com/x2od/prettier-config/commit/d22c18fc578c2e6d395843ebe8bb08281b6e7077))

## [0.4.2](https://github.com/x2od/prettier-config/compare/v0.4.1...v0.4.2) (2026-10-19)


### 🐛 Bug Fixes

* **json:** Set quoteProps to consistent ([1f74bcf](https://github.com/x2od/prettier-config/commit/1f74bcf2e88c70358e48b0d8c837cbcf696225c7))


### 📦 Build System

* **deps-dev:** Bump @xmldom/xmldom from 0.8.13 to 0.8.15 ([#103](https://github.com/x2od/prettier-config/issues/103)) ([d37c844](https://github.com/x2od/prettier-config/commit/d37c8449b477a6391dd575d705f7fc4f9d54a558))
* **deps-dev:** Bump js-yaml from 4.3.1 to 4.3.2 ([#104](https://github.com/x2od/prettier-config/issues/104)) ([7a1f19c](https://github.com/x2od/prettier-config/commit/7a1f19c707e385700f0cf0e4e2f5724a93b43fcb))

## [0.4.1](https://github.com/x2od/prettier-config/compare/v0.4.0...v0.4.1) (2026-10-19)


### ✨ Features

* **json:** Ensure JSON always uses double quotes ([5636171](https://github.com/x2od/prettier-config/commit/56361710c50ef82ecce5f5e68f2ec646b773dad7))


### 🔧 Miscellaneous Chores

* Release 0.4.1 ([0d75b22](https://github.com/x2od/prettier-config/commit/0d75b22ba3f5f7c1caa06611aeb616c8a4766516))


### 📦 Build System

* **deps-dev:** Bump brace-expansion from 5.0.7 to 5.0.12 ([#98](https://github.com/x2od/prettier-config/issues/98)) ([9ee0825](https://github.com/x2od/prettier-config/commit/9ee08252f530165d5571bbb8b1708ad4a256d409))
* **deps-dev:** Bump handlebars from 4.7.9 to 4.7.10 ([#100](https://github.com/x2od/prettier-config/issues/100)) ([08aed35](https://github.com/x2od/prettier-config/commit/08aed355f8b123b050a9c7f85b50ea2ffcf04900))
* **deps:** Bump axios from 1.18.1 to 1.20.0 ([#99](https://github.com/x2od/prettier-config/issues/99)) ([8655ba6](https://github.com/x2od/prettier-config/commit/8655ba6e919318f8e35a3b96720b2b6199f25211))
* **deps:** Bump joi from 18.2.3 to 18.3.0 ([#101](https://github.com/x2od/prettier-config/issues/101)) ([1112eec](https://github.com/x2od/prettier-config/commit/1112eecfabe5fef1a4d3ac89eb2ad7a3613bb918))

## [0.4.0](https://github.com/x2od/prettier-config/compare/v0.3.1...v0.4.0) (2026-10-17)


### ✨ Features

* **aura:** Use css whitespace sensitivity for auradoc-family files ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **config:** Refine per-language formatting overrides ([#96](https://github.com/x2od/prettier-config/issues/96)) ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **config:** Set singleQuote explicitly in every override ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **javascript:** Use single quotes for JavaScript and TypeScript ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **json:** Set printWidth to 180 for package.json ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **json:** Split JSON overrides and set quoteProps to preserve ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **xml:** Correct xmlWhitespaceSensitivity key spelling ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))
* **xml:** Set printWidth to 120 for XML and 180 for metadata XML ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))


### 📝 Documentation

* **readme:** Mark code examples with prettier-ignore ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))


### 📦 Build System

* **release please:** Add deps changelog section ([86b73c2](https://github.com/x2od/prettier-config/commit/86b73c248d10b951be201e65c00d5ab10483970f))

## [0.3.1](https://github.com/x2od/prettier-config/compare/v0.3.0...v0.3.1) (2026-10-10)


### 🔧 Miscellaneous Chores

* **renovate:** Disable dependency dashboard approval ([bf8df0e](https://github.com/x2od/prettier-config/commit/bf8df0e9b6ea8254aca9da3917b4185353717769))


### ♻️ Code Refactoring

* **config:** Merge with config from other projects, alphabetize again ([23b70c1](https://github.com/x2od/prettier-config/commit/23b70c14b231ed38330cec2545306468849ccc1e))
* **config:** Organize prettier configuration options ([#94](https://github.com/x2od/prettier-config/issues/94)) ([2fec63f](https://github.com/x2od/prettier-config/commit/2fec63fe6708a34578f42339d61b01f1d94ac415))


### 📦 Build System

* **prettier:** Update devdependency prettier from 3.9.9 to 3.9.10 ([#93](https://github.com/x2od/prettier-config/issues/93)) ([a5804e0](https://github.com/x2od/prettier-config/commit/a5804e05c6cf5d7bf0aa57e3d7c98b4d11033c8e))

## [0.3.0](https://github.com/x2od/prettier-config/compare/v0.2.0...v0.3.0) (2026-10-09)


### ✨ Features

* **config:** Incorporate Claude suggestions from DevSecOps project ([#90](https://github.com/x2od/prettier-config/issues/90)) ([14df70f](https://github.com/x2od/prettier-config/commit/14df70fdc9120bf2ad39a4b65e0fbcc2deea31f5))


### 📦 Build System

* **prettier-plugin-sh:** Update dependency prettier-plugin-sh from 0.20.0 to 0.20.2 ([#91](https://github.com/x2od/prettier-config/issues/91)) ([066c49f](https://github.com/x2od/prettier-config/commit/066c49f212b0d3ef5fcb75ce2b6bd1e254bb82e3))

## [0.2.0](https://github.com/x2od/prettier-config/compare/v0.1.0...v0.2.0) (2026-09-29)


### ✨ Features

* **config:** Apply the Salesforce metadata XML style to manifest files ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))
* **config:** Format Apex with tabs ([#88](https://github.com/x2od/prettier-config/issues/88)) ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))
* **config:** Format Aura bundle files (.app, .auradoc, .design, .evt, ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))
* **config:** Format LWC templates without whitespace sensitivity ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))
* **config:** Format non-rendered Aura files without whitespace sensitivity ([#89](https://github.com/x2od/prettier-config/issues/89)) ([2237117](https://github.com/x2od/prettier-config/commit/2237117f81f40a52d69db3ac4dd97543b69e22ec))
* **config:** Stop matching SOQL files, which Prettier cannot parse ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))


### 🐛 Bug Fixes

* **config:** Restore default whitespace handling for LWC templates ([2237117](https://github.com/x2od/prettier-config/commit/2237117f81f40a52d69db3ac4dd97543b69e22ec))


### 🔧 Miscellaneous Chores

* **release-please:** Add emoji to changelog section headers ([#74](https://github.com/x2od/prettier-config/issues/74)) ([59389df](https://github.com/x2od/prettier-config/commit/59389dfa8cdc7009df5846109fa144c6865d7da1))
* **scripts:** Add prune command to switch to main and delete merged branches ([748685a](https://github.com/x2od/prettier-config/commit/748685ad1a6128954d75d0bc3e902d5693c92e49))


### 🎨 Styles

* **prettier:** Add trailing newline to .prettierignore ([8aef505](https://github.com/x2od/prettier-config/commit/8aef5059d0362dbbad4f6cebbccd89f660b995c2))


### 📝 Documentation

* **readme:** Add a recommended .prettierignore and a 0.2.0 upgrade ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))
* **readme:** Fix the ESM import example and update the extension ([69d381b](https://github.com/x2od/prettier-config/commit/69d381b9178c31c7b251608e522df44d6d5b0d51))


### 👷 Continuous Integration

* **husky:** Add pre-commit prettier hook and commit-msg linter ([#72](https://github.com/x2od/prettier-config/issues/72)) ([97cffaa](https://github.com/x2od/prettier-config/commit/97cffaa39e9c77c883aa433829429bc67686e191))
* **prettier:** Add workflow verifying formatting on pull requests ([97cffaa](https://github.com/x2od/prettier-config/commit/97cffaa39e9c77c883aa433829429bc67686e191))
* **renovate:** Prevent automerge of prettier packages ([8aef505](https://github.com/x2od/prettier-config/commit/8aef5059d0362dbbad4f6cebbccd89f660b995c2))


### 📦 Build System

* **lint-staged:** Update devdependency lint-staged from 17.1.0 to 17.1.1 ([#77](https://github.com/x2od/prettier-config/issues/77)) ([578bd71](https://github.com/x2od/prettier-config/commit/578bd714d4b0f5a27525af53b492411b66aa67a4))
* **lint-staged:** Update devdependency lint-staged from 17.1.1 to 17.2.0 ([#78](https://github.com/x2od/prettier-config/issues/78)) ([8aebf80](https://github.com/x2od/prettier-config/commit/8aebf80dd6bfc1db770bb2477bd94e4bf09931dc))
* **lint-staged:** Update devdependency lint-staged from 17.2.0 to 17.3.0 ([#80](https://github.com/x2od/prettier-config/issues/80)) ([db701bd](https://github.com/x2od/prettier-config/commit/db701bd3f06fc030d3cb19852fe934b93f819b34))
* **lint-staged:** Update devdependency lint-staged from 17.3.0 to 17.4.1 ([#83](https://github.com/x2od/prettier-config/issues/83)) ([871c682](https://github.com/x2od/prettier-config/commit/871c6822345f12c78f1a0245d79ff6cc3532b3bb))
* **lint-staged:** Update devdependency lint-staged from 17.4.1 to 17.5.0 ([#84](https://github.com/x2od/prettier-config/issues/84)) ([e28182f](https://github.com/x2od/prettier-config/commit/e28182f749a3c151024552b1b96aca4b0541bdff))
* **lint-staged:** Update devdependency lint-staged from 17.5.0 to 17.5.1 ([#85](https://github.com/x2od/prettier-config/issues/85)) ([29cf6b4](https://github.com/x2od/prettier-config/commit/29cf6b4ff02f14f16bf16fe570464a6c55dc50e4))
* **lint-staged:** Update devdependency lint-staged from 17.5.1 to 17.6.0 ([#87](https://github.com/x2od/prettier-config/issues/87)) ([b719426](https://github.com/x2od/prettier-config/commit/b719426d4c255e4e1192e5193051cc5681cfe674))
* **prettier-plugin-sh:** Update dependency prettier-plugin-sh from 0.19.0 to 0.20.2 ([#86](https://github.com/x2od/prettier-config/issues/86)) ([9398ed4](https://github.com/x2od/prettier-config/commit/9398ed41a8bab2f6abfcdd477e32c3ecfc52ccae))
* **prettier:** Add prettier as a devDependency ([#71](https://github.com/x2od/prettier-config/issues/71)) ([8aef505](https://github.com/x2od/prettier-config/commit/8aef5059d0362dbbad4f6cebbccd89f660b995c2))
* **prettier:** Update devdependency prettier from 3.9.5 to 3.9.9 ([#75](https://github.com/x2od/prettier-config/issues/75)) ([dad7990](https://github.com/x2od/prettier-config/commit/dad79908da608029e9d69525a6cff88e25bcc76d))
* **release-please:** Update devdependency release-please from 17.10.3 to 17.10.4 ([#76](https://github.com/x2od/prettier-config/issues/76)) ([b9dd75d](https://github.com/x2od/prettier-config/commit/b9dd75dda2f021d7a2c2bd7d3f5cf19387c1ad32))
* **release-please:** Update devdependency release-please from 17.10.4 to 17.11.0 ([#79](https://github.com/x2od/prettier-config/issues/79)) ([9dad1cb](https://github.com/x2od/prettier-config/commit/9dad1cb67643a887e1200e235548679006e16aa0))
* **release-please:** Update devdependency release-please from 17.11.0 to 17.11.1 ([#81](https://github.com/x2od/prettier-config/issues/81)) ([2bc953d](https://github.com/x2od/prettier-config/commit/2bc953dd05723e4cd9bd08ce27c619e3e26b8534))
* **release-please:** Update devdependency release-please from 17.11.1 to 17.11.2 ([#82](https://github.com/x2od/prettier-config/issues/82)) ([f7fd449](https://github.com/x2od/prettier-config/commit/f7fd44907358fca5caca4021692b034c5f50be9f))

## [0.1.0](https://github.com/x2od/prettier-config/compare/v0.0.8...v0.1.0) (2026-07-19)


### Features

* **config:** Add prettier-plugin-sh for shell script formatting ([#70](https://github.com/x2od/prettier-config/issues/70)) ([b5147a9](https://github.com/x2od/prettier-config/commit/b5147a94afb740d3466a974396bdd7dd482e2e77))
* **config:** Format Apex and SOQL with spaces instead of tabs ([52a613f](https://github.com/x2od/prettier-config/commit/52a613f1a873d864bc369dd53fdb75f3ff3a7b55))
* **config:** Match Salesforce metadata files with *-meta.xml glob ([52a613f](https://github.com/x2od/prettier-config/commit/52a613f1a873d864bc369dd53fdb75f3ff3a7b55))


### Bug Fixes

* **release-please:** Deactivate bump patch for minor pre major ([77a1028](https://github.com/x2od/prettier-config/commit/77a10284f565241e806869a20186dba7b15930f9))


### Miscellaneous Chores

* **prettier:** Ignore package-lock.json and .claude ([#68](https://github.com/x2od/prettier-config/issues/68)) ([7b8d23f](https://github.com/x2od/prettier-config/commit/7b8d23f96f41fbf3322a466be7dc689047cc0de2))
* **prettier:** Refine local package.json prettier local override ([#64](https://github.com/x2od/prettier-config/issues/64)) ([17d5333](https://github.com/x2od/prettier-config/commit/17d533316c6bfafb86a8120f9b5cd0609a0214df))
* **release-please:** Exit prerelease ([55fbd47](https://github.com/x2od/prettier-config/commit/55fbd47f34a590c89fff1128a0f6dd1b2f1b6730))
* **release-please:** Remove unused deps changelog section ([#65](https://github.com/x2od/prettier-config/issues/65)) ([5a3008d](https://github.com/x2od/prettier-config/commit/5a3008d6aabb99f9371f4756b6ec5dc621d3b677))


### Documentation

* **claude:** Add project memory files ([#66](https://github.com/x2od/prettier-config/issues/66)) ([99c873b](https://github.com/x2od/prettier-config/commit/99c873bbfe2d71ee28840372928271ac8384f1eb))
* **claude:** Scope nested-commit rule to changes not named in the PR title ([#69](https://github.com/x2od/prettier-config/issues/69)) ([a327403](https://github.com/x2od/prettier-config/commit/a327403fc9be7b829b43a2ea5e43325b733b93e5))


### Continuous Integration

* **actions/checkout:** Update actions/checkout action from v6.0.3 to v7.0.0 ([#59](https://github.com/x2od/prettier-config/issues/59)) ([af49760](https://github.com/x2od/prettier-config/commit/af49760ee8132769879e00478da75034984a26aa))
* **actions/setup-node:** Update actions/setup-node action from v6.5.0 to v7.0.0 ([#60](https://github.com/x2od/prettier-config/issues/60)) ([c2de93c](https://github.com/x2od/prettier-config/commit/c2de93c8df02a3d4b524c2b9d64c5fbd35aa5771))
* **release-please:** Run on every push to main ([cc928c4](https://github.com/x2od/prettier-config/commit/cc928c4f8f9baf083fdd162710a3940cf70eb8de))
* **release-please:** Serialize runs with a cancel-in-progress concurrency group ([#67](https://github.com/x2od/prettier-config/issues/67)) ([02946a2](https://github.com/x2od/prettier-config/commit/02946a20f03cb8d4a0f5a17d6b36b1472608bc3a))
* **renovate:** Require manual approval for major prettier updates ([#63](https://github.com/x2od/prettier-config/issues/63)) ([046f66e](https://github.com/x2od/prettier-config/commit/046f66ed2a919d869786d7072a011d6a3c84d489))


### Build System

* **@x2od/prettier-config:** Update devdependency @x2od/prettier-config from 0.0.7 to 0.0.8 ([#57](https://github.com/x2od/prettier-config/issues/57)) ([21edfd9](https://github.com/x2od/prettier-config/commit/21edfd98e474376d0892db848c990950883a1fe6))
* **deps:** Remove self-referential @x2od/prettier-config devDependency ([#61](https://github.com/x2od/prettier-config/issues/61)) ([ff24c61](https://github.com/x2od/prettier-config/commit/ff24c612c9b16ffabc5a7a108fc5fd1aced4b08f))

## [0.0.8](https://github.com/x2od/prettier-config/compare/v0.0.7...v0.0.8) (2026-07-18)


### Features

* **config:** Reconfigure dependencies and refine tab/space rules ([#55](https://github.com/x2od/prettier-config/issues/55)) ([4bbfad4](https://github.com/x2od/prettier-config/commit/4bbfad487f77c66ff3aba3dd5a3b0e773810e479))
* **config:** Sort package.json fields via prettier-plugin-pkg ([4bbfad4](https://github.com/x2od/prettier-config/commit/4bbfad487f77c66ff3aba3dd5a3b0e773810e479))


### Bug Fixes

* **config:** Correct PMD ruleset glob from stringified array to real array ([4bbfad4](https://github.com/x2od/prettier-config/commit/4bbfad487f77c66ff3aba3dd5a3b0e773810e479))
* **config:** Use valid quoteProps key for *.json5 override ([4bbfad4](https://github.com/x2od/prettier-config/commit/4bbfad487f77c66ff3aba3dd5a3b0e773810e479))


### Miscellaneous Chores

* **release-please:** Add release-please devDependency ([225fead](https://github.com/x2od/prettier-config/commit/225feadaae6b3f8ad782293345f3afd30543b040))


### Documentation

* **readme:** Improve documentation and configuration ([#44](https://github.com/x2od/prettier-config/issues/44)) ([6932787](https://github.com/x2od/prettier-config/commit/6932787649e16711a564df14fbd398d8db2765e7))


### Build System

* **@x2od/prettier-config:** Update devdependency @x2od/prettier-config from 0.0.6 to 0.0.7 ([#41](https://github.com/x2od/prettier-config/issues/41)) ([337caba](https://github.com/x2od/prettier-config/commit/337cabadb94d404bba8680d8fbfe7d5d12407763))
* **deps:** Make prettier an optional peerDependency and add prettier-plugin-pkg ([4bbfad4](https://github.com/x2od/prettier-config/commit/4bbfad487f77c66ff3aba3dd5a3b0e773810e479))
* **prettier:** Update devdependency prettier from 3.8.3 to 3.8.3 ([#40](https://github.com/x2od/prettier-config/issues/40)) ([2dee9ce](https://github.com/x2od/prettier-config/commit/2dee9ce52e32722ca2ea73f7345c4440d1e4cec0))
* **prettier:** Update peerdependency prettier from 3.8.3 to 3.8.4 ([#45](https://github.com/x2od/prettier-config/issues/45)) ([72230f3](https://github.com/x2od/prettier-config/commit/72230f35b74a6585a25e4fd151ed802fe58af4eb))
* **prettier:** Update peerdependency prettier from 3.8.4 to 3.8.5 ([#49](https://github.com/x2od/prettier-config/issues/49)) ([857b4b0](https://github.com/x2od/prettier-config/commit/857b4b0480997c491573f2a498c9b93e406324d9))
* **prettier:** Update peerdependency prettier from 3.8.5 to 3.9.0 ([#50](https://github.com/x2od/prettier-config/issues/50)) ([d15182c](https://github.com/x2od/prettier-config/commit/d15182cd496db9b0656d2b0767ad12a66d567cd8))
* **prettier:** Update peerdependency prettier from 3.9.0 to 3.9.1 ([#51](https://github.com/x2od/prettier-config/issues/51)) ([0d5c5a7](https://github.com/x2od/prettier-config/commit/0d5c5a7613846890e49361c2219771ae86c7cee1))
* **prettier:** Update peerdependency prettier from 3.9.1 to 3.9.3 ([#52](https://github.com/x2od/prettier-config/issues/52)) ([6202051](https://github.com/x2od/prettier-config/commit/6202051d235af292af57193265ff421bdfc72d58))
* **prettier:** Update peerdependency prettier from 3.9.3 to 3.9.4 ([#53](https://github.com/x2od/prettier-config/issues/53)) ([f056650](https://github.com/x2od/prettier-config/commit/f056650a0deedda6f55bd4b6f87eb22efd160b2f))
* **prettier:** Update peerdependency prettier from 3.9.4 to 3.9.5 ([#54](https://github.com/x2od/prettier-config/issues/54)) ([4aab500](https://github.com/x2od/prettier-config/commit/4aab500f63b0ef2da20d4cc418548226d68b1502))

## [0.0.7](https://github.com/x2od/prettier-config/compare/v0.0.6...v0.0.7) (2026-05-21)


### Bug Fixes

* Use spaces by default in apex ([#36](https://github.com/x2od/prettier-config/issues/36)) ([5e4325e](https://github.com/x2od/prettier-config/commit/5e4325ef8028701f30bea1e5a4e4608267d5982f))


### Miscellaneous Chores

* **@prettier/plugin-xml:** Update dependency @prettier/plugin-xml from 3.4.1 to 3.4.2 ([#37](https://github.com/x2od/prettier-config/issues/37)) ([eadcc55](https://github.com/x2od/prettier-config/commit/eadcc553d6963dc23cef110df204696cbbb89db6))
* **prettier-plugin-apex:** Update dependency prettier-plugin-apex from 2.2.0 to 2.2.6 ([86136c3](https://github.com/x2od/prettier-config/commit/86136c38e3e167a88fc6c0a06fcf7181cf315d68))
* **prettier:** Update dependency prettier from 3.8.1 to 3.8.3 ([#39](https://github.com/x2od/prettier-config/issues/39)) ([4e72501](https://github.com/x2od/prettier-config/commit/4e725013165c618c78c469d7667694a09c985281))
* **release-please:** Add deps section ([55d52bd](https://github.com/x2od/prettier-config/commit/55d52bd95fb004aa385c57d2f2cb49a92911e399))
* **renovate:** Update range strategy ([55d52bd](https://github.com/x2od/prettier-config/commit/55d52bd95fb004aa385c57d2f2cb49a92911e399))


### Continuous Integration

* **googleapis/release-please-action:** Update googleapis/release-please-action action from v4 to v5.0.0 ([#34](https://github.com/x2od/prettier-config/issues/34)) ([a0cff40](https://github.com/x2od/prettier-config/commit/a0cff401c0463a92912a7cff576f49124f9ba7eb))


### Build System

* **@x2od/prettier-config:** Update dependency @x2od/prettier-config from 0.0.3 to 0.0.6 ([#30](https://github.com/x2od/prettier-config/issues/30)) ([2a38077](https://github.com/x2od/prettier-config/commit/2a38077a7526a0cbe9f3e45473c454e1d23d2736))
* **release-please:** Update cache for setup-node ([4763275](https://github.com/x2od/prettier-config/commit/4763275337fd4f37dc562320d5b5a3a07aaa5adf))
* Update some dependencies for renovate to find ([75a0b50](https://github.com/x2od/prettier-config/commit/75a0b50feaadaa19a5b220b860cfc8473d63b294))

## [0.0.6](https://github.com/x2od/prettier-config/compare/v0.0.5...v0.0.6) (2026-04-21)


### Bug Fixes

* **renovate:** Move renovate file to correct location ([#23](https://github.com/x2od/prettier-config/issues/23)) ([f9732f1](https://github.com/x2od/prettier-config/commit/f9732f146ee19366c73ce54692afc7da2d9058ad))


### Continuous Integration

* **actions/checkout:** Update actions/checkout action from v4 to v6 ([#28](https://github.com/x2od/prettier-config/issues/28)) ([91fefba](https://github.com/x2od/prettier-config/commit/91fefba9c88ecde35d1aa7323c43fc13b4d61988))
* **actions/setup-node:** Update actions/setup-node action from v4 to v6 ([#29](https://github.com/x2od/prettier-config/issues/29)) ([5c0baf1](https://github.com/x2od/prettier-config/commit/5c0baf1e4890cfa12f4d3c41ea66cc46ed293eba))


### Build System

* Pin dependencies to minor version ([f8ab5a5](https://github.com/x2od/prettier-config/commit/f8ab5a5fe40a069ed9622abcee35722bee2e48ae))
* **renovate:** Allow wide dependencies for Prettier plugins ([525a392](https://github.com/x2od/prettier-config/commit/525a392aa5ed4c9190a313908aab0d9d2b63162e))

## [0.0.5](https://github.com/x2od/prettier-config/compare/v0.0.4...v0.0.5) (2026-04-20)


### Features

* Attribute order changes for HTML ([e9a9169](https://github.com/x2od/prettier-config/commit/e9a9169b6528947ebd68c74f6047085cc04a4795))
* Configuration updates ([#20](https://github.com/x2od/prettier-config/issues/20)) ([e9a9169](https://github.com/x2od/prettier-config/commit/e9a9169b6528947ebd68c74f6047085cc04a4795))


### Miscellaneous Chores

* **prettier:** Update yaml quotes, require v3 ([7b2bcd1](https://github.com/x2od/prettier-config/commit/7b2bcd1348792ae41f659273c26e40b26ba4bbc5))
* **renovate:** Add renovate to auto-update dependencies ([782737b](https://github.com/x2od/prettier-config/commit/782737b13389ae8de04688a4afba277a289256ba))


### Documentation

* **README:** Update explanation of how to extend configuration ([e9a9169](https://github.com/x2od/prettier-config/commit/e9a9169b6528947ebd68c74f6047085cc04a4795))


### Continuous Integration

* **release-please:** Fix conditional to run steps ([e9a9169](https://github.com/x2od/prettier-config/commit/e9a9169b6528947ebd68c74f6047085cc04a4795))
* **release-please:** Use correct release-please action ([#22](https://github.com/x2od/prettier-config/issues/22)) ([2d7c5f9](https://github.com/x2od/prettier-config/commit/2d7c5f951f4a43d1414566aed9252409279bb81e))


### Build System

* Add prettier extender file for immediate testing ([e9a9169](https://github.com/x2od/prettier-config/commit/e9a9169b6528947ebd68c74f6047085cc04a4795))

## [0.0.4](https://github.com/x2od/prettier-config/compare/v0.0.3...v0.0.4) (2024-06-17)


### Features

* **html:** Put id first, then name, then default ([e317b43](https://github.com/x2od/prettier-config/commit/e317b43ca68be4b089a59471fd7e2c8ec3db2c29))


### Documentation

* **README:** Add disclaimer on extension quote ([e522243](https://github.com/x2od/prettier-config/commit/e522243d9064879a89c83c98efb0ab27a6c3051d))


### Build System

* Redo Prettier config files ([#9](https://github.com/x2od/prettier-config/issues/9)) ([bad7670](https://github.com/x2od/prettier-config/commit/bad76709831cc77df1b90fee50ab1b587f555677))

## [0.0.3](https://github.com/x2od/prettier-config/compare/v0.0.2...v0.0.3) (2024-06-16)


### Features

* Sort base config ([#7](https://github.com/x2od/prettier-config/issues/7)) ([48a9781](https://github.com/x2od/prettier-config/commit/48a97817b90fe2738c051ba8aa0a8c3d0f141ea1))
* Update dependencies and some config ([6f8a2a0](https://github.com/x2od/prettier-config/commit/6f8a2a039da8abf15dab7895d65346a9282e5351))


### Bug Fixes

* Apex-anonymous parser ([d5f21fa](https://github.com/x2od/prettier-config/commit/d5f21fa107242b3b64eedc8f7c811976f2d6c962))


### Build System

* **prettier:** Update yaml, visualforce ([#6](https://github.com/x2od/prettier-config/issues/6)) ([5c1ad19](https://github.com/x2od/prettier-config/commit/5c1ad190498429f674eebec6eadae7efd59022f4))

## [0.0.2](https://github.com/x2od/prettier-config/compare/v0.0.1...v0.0.2) (2024-03-29)


### Miscellaneous Chores

* Create LICENSE ([601d80f](https://github.com/x2od/prettier-config/commit/601d80f50270a5374855589ab183afeca041ce9e))


### Code Refactoring

* Include plugins in package ([#4](https://github.com/x2od/prettier-config/issues/4)) ([1654439](https://github.com/x2od/prettier-config/commit/1654439c841ea931b21364505612493fe3d666e4))


### Documentation

* Update README with examples ([1654439](https://github.com/x2od/prettier-config/commit/1654439c841ea931b21364505612493fe3d666e4))


### Continuous Integration

* Limit release-please plugin to pertinent file changes ([1654439](https://github.com/x2od/prettier-config/commit/1654439c841ea931b21364505612493fe3d666e4))
* Simplify release-please workflow ([88e8827](https://github.com/x2od/prettier-config/commit/88e8827d78771160147cb360d48e799a30fa650e))


### Build System

* Add organize-attributes plugin ([1654439](https://github.com/x2od/prettier-config/commit/1654439c841ea931b21364505612493fe3d666e4))

## [0.0.1](https://github.com/x2od/prettier-config/compare/v0.0.1...v0.0.1) (2024-03-28)


### Features

* Initial commit ([#1](https://github.com/x2od/prettier-config/issues/1)) ([19141ca](https://github.com/x2od/prettier-config/commit/19141ca68b7f87d7bd6248085a6c97decf7c652b))


### Miscellaneous Chores

* Release 0.0.1 ([1a47b2a](https://github.com/x2od/prettier-config/commit/1a47b2ad9596a467912f829cd5de0d9a7730424e))
