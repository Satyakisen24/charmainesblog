# PowerShell script to download all PDF books and readings with rate-limiting protection

$downloads = @(
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_f2b648435563411eae421996d6284d8d.pdf"
        Path = "pdfs/readings_david_robbie.pdf"
    },
    @{
        Url = "https://charmainesreading.com/images/newspaper_car.pdf"
        Path = "pdfs/newspaper_car.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_a575406bfe79481e9a3d604a06e37f05.pdf"
        Path = "pdfs/songs.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_b1a740a330114682ab4269aeb87eeee5.pdf"
        Path = "pdfs/clairvoyants_manual.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_7661fd8a811c414cb73ef74798340e90.pdf"
        Path = "pdfs/new_age_bible_story_full.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_fa54de8a4bf74fb3beba9d1628320454.pdf"
        Path = "pdfs/lottery_winnings_karmically.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_b9046d3072094790b2353ab40311cd1f.pdf"
        Path = "pdfs/spell_protection_guide.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_1eeaf930f725490098c7fe4bf56d1499.pdf"
        Path = "pdfs/new_age_bible_clairvoyant_manual_wolf.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_c2b4e73fb7dc485785778928818098cf.pdf"
        Path = "pdfs/readings_ricky_martin.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_c83ce4038cd144a69889b7dcee4ee343.pdf"
        Path = "pdfs/readings_donald_trump.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_144e768a4ac243d99c45492bed4b9c3d.pdf"
        Path = "pdfs/readings_candy_man.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_622c9912b5984fb39b1bbdd9d3200432.pdf"
        Path = "pdfs/readings_pauline_hanson.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_0bac377a04764935bb09c4bc021e8f7d.pdf"
        Path = "pdfs/new_age_bible_story_package.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_d38066798d7b4631a92034e6eab00c41.pdf"
        Path = "pdfs/new_age_bible_story_standalone.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_a0dcda50bc2641ebba58a506a4c4c1a8.pdf"
        Path = "pdfs/lottery_winnings_alt.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_5d9fa82b723244c598ddb6bc07c7a8e0.pdf"
        Path = "pdfs/spell_protection_alt.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_fd010d6797c448368e969a9e6d03edee.pdf"
        Path = "pdfs/new_age_bible_book1.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_089c191d92374563820eb3daa98f670b.pdf"
        Path = "pdfs/new_age_bible_book3.pdf"
    },
    @{
        Url = "https://www.charmainesblog.com/_files/ugd/eebdf3_27456332fd8e4801aeecb977c2cfd5ed.pdf"
        Path = "pdfs/new_age_bible_book4.pdf"
    }
)

foreach ($item in $downloads) {
    if (Test-Path $item.Path) {
        $size = (Get-Item $item.Path).Length
        if ($size -gt 0) {
            Write-Host "File $($item.Path) already exists and is non-empty. Skipping." -ForegroundColor Cyan
            continue
        }
    }

    $retries = 3
    $success = $false
    while ($retries -gt 0 -and -not $success) {
        Write-Host "Downloading $($item.Url) to $($item.Path)..."
        try {
            # Wix rate limiting can be sensitive. We use a standard browser UserAgent
            Invoke-WebRequest -Uri $item.Url -OutFile $item.Path -UserAgent "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36" -ErrorAction Stop
            Write-Host "Success!" -ForegroundColor Green
            $success = $true
            # Sleep 4 seconds between successful downloads to avoid 429
            Start-Sleep -Seconds 4
        } catch {
            $statusCode = $_.Exception.Response.StatusCode.value__
            if ($statusCode -eq 429) {
                Write-Warning "Rate limit hit (429). Sleeping for 15 seconds before retry..."
                Start-Sleep -Seconds 15
            } else {
                Write-Warning "Failed to download $($item.Url): $_"
                $retries = 0 # Don't retry for other errors (DNS, 404, etc.)
            }
            $retries--
        }
    }
}
