param(
    [string]$InputDir = "output\clean",
    [string]$Output = "output\book.epub",
    [string]$Title = "Translated Book",
    [string]$Author = "Unknown Author",
    [string]$Lang = "es",
    [string]$Cover = "",
    [int]$TocDepth = 2,
    [int]$SplitLevel = 2
)

if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) {
    throw "Pandoc was not found in PATH. Install Pandoc first."
}

if (-not (Test-Path $InputDir)) {
    throw "Input directory does not exist: $InputDir"
}

$MarkdownFiles = Get-ChildItem -Path $InputDir -Filter "*.md" | Sort-Object Name | ForEach-Object { $_.FullName }

if ($MarkdownFiles.Count -eq 0) {
    throw "No Markdown files found in: $InputDir"
}

$OutputDir = Split-Path $Output -Parent
if ($OutputDir) {
    New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
}

$ArgsList = @()
$ArgsList += $MarkdownFiles
$ArgsList += "-o"
$ArgsList += $Output
$ArgsList += "--metadata"
$ArgsList += "title=$Title"
$ArgsList += "--metadata"
$ArgsList += "author=$Author"
$ArgsList += "--metadata"
$ArgsList += "lang=$Lang"
$ArgsList += "--toc"
$ArgsList += "--toc-depth=$TocDepth"
$ArgsList += "--split-level=$SplitLevel"

if ($Cover -ne "") {
    if (-not (Test-Path $Cover)) {
        throw "Cover image does not exist: $Cover"
    }
    $ArgsList += "--epub-cover-image=$Cover"
}

Write-Host "Building EPUB with files:"
$MarkdownFiles | ForEach-Object { Write-Host " - $_" }

& pandoc @ArgsList

Write-Host ""
Write-Host "EPUB generated:"
Write-Host $Output
