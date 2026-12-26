/**
 * The same config as index.json, with each plugin name resolved from this package.
 * Use it when Prettier cannot find the plugins, for example with pnpm:
 * set "prettier": "@x2od/prettier-config/resolved.mjs" in package.json.
 */
import { readFileSync } from 'node:fs';

const config = JSON.parse(readFileSync(new URL('./index.json', import.meta.url), 'utf8'));

export default {
	...config,
	plugins: config.plugins.map((name) => import.meta.resolve(name))
};
