<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-shift-handover-production-log.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-shift-handover-production-log'
)

$ErrorActionPreference = 'Stop'
$SkillId = '294'
$SkillSlug = 'mfg-shift-handover-production-log'
$RepoUrl = 'https://github.com/vbc-official/mfg-shift-handover-production-log.git'

$RequiredInputs = @(
    @{ Field = 'Cơ cấu ca làm việc và chức danh'; Detail = 'Số ca/ngày, giờ giao ca, các vị trí cần giao nhận (Tổ trưởng, Công nhân đứng máy, QC ca, Bảo trì ca).' },
    @{ Field = 'Thông tin cần theo dõi trên chuyền'; Detail = 'Mã lệnh sản xuất, sản lượng mục tiêu/đạt được, số lượng lỗi, vật tư còn lại, tình trạng máy móc.' },
    @{ Field = 'Thông số vận hành và mã lỗi dừng máy'; Detail = 'Danh mục thông số kỹ thuật trọng yếu cần ghi theo giờ (nhiệt độ, áp suất, tốc độ) và bộ mã lý do dừng máy.' },
    @{ Field = 'Quy định xử lý bất thường liên ca'; Detail = 'Đầu mối liên hệ Bảo trì trực ca, QC trực ca và quy tắc cô lập bán thành phẩm nghi ngờ lỗi.' }
)
$Checklist = @(
    'Biểu mẫu Nhật ký sản xuất theo giờ tại máy/chuyền (tích hợp sản lượng, lỗi, dừng máy, mã lô).',
    'Biểu mẫu Biên bản giao ca chuẩn 5M1E + An toàn/5S có chữ ký 2 bên giao - nhận.',
    'Quy định thời gian và quy trình bàn giao ca tại hiện trường (Shift Handover SOP).',
    'Checklist kiểm tra 5S cuối ca trước khi bàn giao.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Chuẩn hóa Nhật ký sản xuất và biên bản giao ca giữa các kíp vận hành'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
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
