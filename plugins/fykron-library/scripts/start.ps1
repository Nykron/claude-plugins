# Starts the Fykron Library installed for this Windows account as an MCP server over stdio.
# The plugin holds no program of its own: the library is the installed one, under "current", which every update and rollback
# re-points. The child inherits this process's standard input and output, so the agent speaks to the library directly.
$ErrorActionPreference = 'Stop'
$programs = [Environment]::GetFolderPath([Environment+SpecialFolder]::LocalApplicationData)
$library = [IO.Path]::Combine($programs, 'Programs', 'Fykron Library', 'current', 'FykronLibrary.exe')
if (-not [IO.File]::Exists($library)) {
    [Console]::Error.WriteLine('fykron-library: Fykron Library is not installed for this Windows account. Install it, then start the agent again.')
    exit 2
}

$start = New-Object System.Diagnostics.ProcessStartInfo
$start.FileName = $library
$start.Arguments = 'mcp'
$start.UseShellExecute = $false
$process = [System.Diagnostics.Process]::Start($start)
$process.WaitForExit()
exit $process.ExitCode
