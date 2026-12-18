<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-youtube-action-demand-gen.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-youtube-action-demand-gen'
)

$ErrorActionPreference = 'Stop'
$SkillId = '134'
$SkillSlug = 'ads-youtube-action-demand-gen'
$RepoUrl = 'https://github.com/vbc-official/ads-youtube-action-demand-gen.git'

$RequiredInputs = @(
    @{ Field = 'Mục tiêu & Trang đích'; Detail = 'Thu Lead, mua hàng Website hay kéo nhận diện có đo lường chuyển đổi; URL Landing Page tương ứng.' },
    @{ Field = 'Tài sản Video & Hình ảnh'; Detail = 'Video ngang 16:9 (cho In-Stream), video dọc 9:16 (cho YouTube Shorts), ảnh vuông/ngang (cho Discover/In-Feed).' },
    @{ Field = 'Dữ liệu tệp đối tượng (First-Party)'; Detail = 'Tệp khách đã mua, khách truy cập web, danh sách từ khóa Search thắng để tạo Custom Segment.' },
    @{ Field = 'Ngân sách & Kỳ vọng CPA/ROAS'; Detail = 'Ngân sách thử nghiệm tối thiểu và mức CPA mục tiêu cho kênh tạo nhu cầu (thường cao hơn Search Brand).' }
)
$Checklist = @(
    'Checklist đánh giá và chỉnh sửa kịch bản Video theo khung ABCD (nhấn mạnh 5 giây đầu).',
    'Cấu trúc chiến dịch Demand Gen kèm phân nhóm Audience Signals (Custom Search Intent + Lookalike).',
    'Danh sách loại trừ Placement (Kids channels, TV screens nếu chạy conversion web).',
    'Khung báo cáo hiệu quả đa chiều (View Rate, CTR, Click Conversion, Engaged-View, Brand Search Lift).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Triển khai YouTube Video Action và chiến dịch Demand Gen'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
