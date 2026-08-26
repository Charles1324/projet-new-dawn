Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$sampleRate = 44100

function Write-MonoWav {
	param(
		[string]$Path,
		[double[]]$Samples
	)

	$stream = [System.IO.File]::Open(
		$Path,
		[System.IO.FileMode]::Create,
		[System.IO.FileAccess]::Write
	)
	$writer = [System.IO.BinaryWriter]::new($stream)
	try {
		$dataSize = $Samples.Length * 2
		$writer.Write([System.Text.Encoding]::ASCII.GetBytes("RIFF"))
		$writer.Write(36 + $dataSize)
		$writer.Write([System.Text.Encoding]::ASCII.GetBytes("WAVE"))
		$writer.Write([System.Text.Encoding]::ASCII.GetBytes("fmt "))
		$writer.Write(16)
		$writer.Write([int16]1)
		$writer.Write([int16]1)
		$writer.Write($sampleRate)
		$writer.Write($sampleRate * 2)
		$writer.Write([int16]2)
		$writer.Write([int16]16)
		$writer.Write([System.Text.Encoding]::ASCII.GetBytes("data"))
		$writer.Write($dataSize)

		foreach ($sample in $Samples) {
			$clamped = [Math]::Max(-1.0, [Math]::Min(1.0, $sample))
			$writer.Write([int16]($clamped * 32767.0))
		}
	}
	finally {
		$writer.Dispose()
		$stream.Dispose()
	}
}

$random = [System.Random]::new(20260826)

$whooshDuration = 0.28
$whooshCount = [int]($sampleRate * $whooshDuration)
$whoosh = [double[]]::new($whooshCount)
$filteredNoise = 0.0
$phase = 0.0
for ($index = 0; $index -lt $whooshCount; $index++) {
	$time = $index / $sampleRate
	$progress = $time / $whooshDuration
	$envelope = [Math]::Sin([Math]::PI * $progress)
	$envelope = [Math]::Pow($envelope, 1.5)
	$frequency = 1200.0 - (900.0 * $progress)
	$phase += 2.0 * [Math]::PI * $frequency / $sampleRate
	$noise = ($random.NextDouble() * 2.0) - 1.0
	$filteredNoise = ($filteredNoise * 0.72) + ($noise * 0.28)
	$whoosh[$index] = $envelope * (
		([Math]::Sin($phase) * 0.32) + ($filteredNoise * 0.55)
	)
}

$hitDuration = 0.18
$hitCount = [int]($sampleRate * $hitDuration)
$hit = [double[]]::new($hitCount)
$phase = 0.0
for ($index = 0; $index -lt $hitCount; $index++) {
	$time = $index / $sampleRate
	$progress = $time / $hitDuration
	$envelope = [Math]::Exp(-18.0 * $progress)
	$bodyEnvelope = [Math]::Exp(-6.0 * $progress)
	$frequency = 150.0 - (80.0 * $progress)
	$phase += 2.0 * [Math]::PI * $frequency / $sampleRate
	$noise = ($random.NextDouble() * 2.0) - 1.0
	$hit[$index] = (
		($noise * 0.58 * $envelope) +
		([Math]::Sin($phase) * 0.62 * $bodyEnvelope)
	)
}

Write-MonoWav -Path (Join-Path $PSScriptRoot "prototype_sword_whoosh.wav") -Samples $whoosh
Write-MonoWav -Path (Join-Path $PSScriptRoot "prototype_sword_hit.wav") -Samples $hit
