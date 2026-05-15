# Markdown AI Translator to EPUB

Generic pipeline for translating a folder of **Markdown (`.md`) files** and generating an **EPUB**.

The project is intended for public, reusable translation workflows. It does not depend on a specific book or source text.

## What it does

- Reads all `.md` files from an input folder.
- Translates them with an OpenAI-compatible API.
- Preserves Markdown structure.
- Saves translated files.
- Optionally applies a glossary / replacement list.
- Detects possible untranslated Chinese characters.
- Builds an EPUB with Pandoc.

## Requirements

- Python 3.10+
- Pandoc installed and available in `PATH`
- An OpenAI-compatible API key

For DeepSeek, set:

```bash
set DEEPSEEK_API_KEY=your_api_key
```

On Linux/macOS:

```bash
export DEEPSEEK_API_KEY=your_api_key
```

Install Python dependencies:

```bash
pip install -r requirements.txt
```

## Folder structure

```text
.
├── input/              # Put your source .md files here
├── output/             # Generated translated files and EPUBs
├── assets/             # Optional cover image
├── config/
│   └── glossary.json   # Optional fixed replacements
└── scripts/
    ├── translate_md_folder.py
    ├── postprocess_md.py
    ├── normalize_md.py
    ├── build_epub.py
    └── build_epub.ps1
```

## Basic usage

Place your source Markdown files in `input/`.

Then run:

```bash
python scripts/translate_md_folder.py input --output-dir output/translated
```

Postprocess the translation:

```bash
python scripts/postprocess_md.py output/translated --output-dir output/clean --glossary config/glossary.json
```

Build the EPUB:

```bash
python scripts/build_epub.py output/clean --title "Translated Book" --author "Unknown Author" --output output/book.epub
```

With a cover image:

```bash
python scripts/build_epub.py output/clean --title "Translated Book" --author "Unknown Author" --cover assets/cover.jpg --output output/book.epub
```

## DeepSeek example

```bash
python scripts/translate_md_folder.py input ^
  --output-dir output/translated ^
  --api-key-env DEEPSEEK_API_KEY ^
  --base-url https://api.deepseek.com ^
  --model deepseek-chat ^
  --source-language Chinese ^
  --target-language Spanish
```

PowerShell line continuation uses the backtick character:

```powershell
python scripts/translate_md_folder.py input `
  --output-dir output/translated `
  --api-key-env DEEPSEEK_API_KEY `
  --base-url https://api.deepseek.com `
  --model deepseek-chat `
  --source-language Chinese `
  --target-language Spanish
```

## Glossary

You can define fixed replacements in `config/glossary.json`.

Example:

```json
{
  "terms": {
    "Original term": "Preferred translation",
    "Some Name": "Some Name"
  }
}
```

This is useful for names, places, technical terms, or recurring expressions.

## Notes

- This project does not include copyrighted source texts.
- Input files are ignored by Git by default.
- Output files are ignored by Git by default.
- Review translated output before publication.
- Make sure you have the right to translate and distribute any text processed with this tool.

## Author

José Pollola Barón

- GitHub: https://github.com/jpollolabaron
- LinkedIn: https://www.linkedin.com/in/jose-pollola-baron/
- Substack: https://josepollolabaron.substack.com/
