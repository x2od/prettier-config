#!/usr/bin/env node
/**
 * Test the resolved.mjs entry. Format one sample for each plugin and compare it with
 * expected/. The test runs from a temporary folder, where Prettier cannot find a plugin
 * by its name, so it passes only when resolved.mjs gives real plugin paths.
 */
import { existsSync, readFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import * as prettier from 'prettier';
import resolved from '../resolved.mjs';

const ROOT = path.join(import.meta.dirname, '..');
const CONFIG = path.join(ROOT, 'resolved.mjs');
const SAMPLES = {
	'prettier-plugin-apex': 'apex/sample.cls',
	'@prettier/plugin-xml': 'xml/package.xml',
	'prettier-plugin-ignored': 'values/sample.env',
	'prettier-plugin-organize-attributes': 'visualforce/sample.page',
	'prettier-plugin-pkg': 'json/package.json',
	'prettier-plugin-sh': 'sh/sample.sh'
};

const names = JSON.parse(readFileSync(path.join(ROOT, 'index.json'), 'utf8')).plugins;
const failures = [];

process.chdir(tmpdir());

for (const [index, name] of names.entries()) {
	const sample = SAMPLES[name];
	if (!sample) {
		failures.push(`${name}: add a sample for this plugin to SAMPLES`);
		continue;
	}
	try {
		if (!existsSync(fileURLToPath(resolved.plugins[index]))) throw new Error('the resolved path does not exist');
		const file = path.join(ROOT, 'templates', sample);
		const options = await prettier.resolveConfig(file, { config: CONFIG });
		const output = await prettier.format(readFileSync(file, 'utf8'), { ...options, filepath: file });
		if (output !== readFileSync(path.join(ROOT, 'expected', sample), 'utf8')) failures.push(`${name}: ${sample} does not match expected/`);
	} catch (error) {
		failures.push(`${name}: ${error.message.split('\n')[0]}`);
	}
}

if (failures.length) {
	console.error(`check-resolved: ${failures.length} of ${names.length} plugins failed`);
	for (const failure of failures) console.error(`  ✗ ${failure}`);
	process.exitCode = 1;
} else {
	console.log(`check-resolved: all ${names.length} plugins load through resolved.mjs`);
}
