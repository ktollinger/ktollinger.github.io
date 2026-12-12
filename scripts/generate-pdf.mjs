import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { spawnSync } from 'node:child_process';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const webcvRoot = path.resolve(__dirname, '..');
const assetsPdfDir = path.resolve(webcvRoot, 'src/_assets/pdf');
const sitePdfDir = path.resolve(webcvRoot, '_site/pdf');

// Verify Typst CLI is installed
const versionCheck = spawnSync('typst', ['--version'], { encoding: 'utf8' });
if (versionCheck.error || versionCheck.status !== 0) {
  console.error('Error: Typst CLI not found in PATH. Install via `brew install typst`.');
  process.exit(1);
}
console.log(`Using ${versionCheck.stdout.trim()}`);

fs.mkdirSync(assetsPdfDir, { recursive: true });

const targets = [
  {
    name: 'Czech CV (Visual)',
    template: 'typst/visual.typ',
    lang: 'cs',
    pdfName: 'Kamil_Tollinger_CV_CS.pdf',
  },
  {
    name: 'English CV (Visual)',
    template: 'typst/visual.typ',
    lang: 'en',
    pdfName: 'Kamil_Tollinger_CV_EN.pdf',
  },
  {
    name: 'Czech CV (ATS)',
    template: 'typst/ats.typ',
    lang: 'cs',
    pdfName: 'Kamil_Tollinger_CV_CS_ATS.pdf',
  },
  {
    name: 'English CV (ATS)',
    template: 'typst/ats.typ',
    lang: 'en',
    pdfName: 'Kamil_Tollinger_CV_EN_ATS.pdf',
  },
];

for (const target of targets) {
  const outPath = path.join(assetsPdfDir, target.pdfName);
  console.log(`Compiling ${target.name} -> src/_assets/pdf/${target.pdfName}`);

  const result = spawnSync(
    'typst',
    [
      'compile',
      '--root',
      '.',
      '--font-path',
      'typst/fonts',
      target.template,
      outPath,
      '--input',
      `lang=${target.lang}`,
    ],
    { cwd: webcvRoot, stdio: 'inherit' },
  );

  if (result.status !== 0) {
    console.error(`Failed to compile ${target.pdfName}`);
    process.exit(result.status || 1);
  }

  if (fs.existsSync(path.resolve(webcvRoot, '_site'))) {
    fs.mkdirSync(sitePdfDir, { recursive: true });
    fs.copyFileSync(outPath, path.join(sitePdfDir, target.pdfName));
  }
}

console.log('PDF generation complete!');
