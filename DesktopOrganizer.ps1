﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿﻿$ErrorActionPreference = 'Continue'

$desktopPath = [System.Environment]::GetFolderPath('Desktop')
$publicDesktopPath = [System.Environment]::GetFolderPath('CommonDesktopDirectory')

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$script:categoryColors = @{}
$script:categoryRules = [ordered]@{}

$categoryRulesPath = Join-Path $PSScriptRoot "DesktopOrganizerCategoryRules.json"
$customCategoriesPath = Join-Path $PSScriptRoot "DesktopOrganizerCustomCategories.json"

function Convert-HexToColor {
    param ([string]$Hex)
    try {
        $Hex = $Hex.TrimStart('#')
        if ($Hex.Length -eq 6) {
            $r = [Convert]::ToInt32($Hex.Substring(0, 2), 16)
            $g = [Convert]::ToInt32($Hex.Substring(2, 2), 16)
            $b = [Convert]::ToInt32($Hex.Substring(4, 2), 16)
            return [System.Drawing.Color]::FromArgb($r, $g, $b)
        }
    } catch {}
    return [System.Drawing.Color]::FromArgb(150, 150, 150)
}

function Convert-ColorToHex {
    param ([System.Drawing.Color]$Color)
    return '#{0:X2}{1:X2}{2:X2}' -f $Color.R, $Color.G, $Color.B
}

function Initialize-DefaultCategoryRules {
    $script:categoryColors = @{
        '系统/安全' = [System.Drawing.Color]::FromArgb(60, 140, 220)
        '办公/文档' = [System.Drawing.Color]::FromArgb(40, 180, 120)
        '设计/图形' = [System.Drawing.Color]::FromArgb(230, 120, 40)
        '开发/编程' = [System.Drawing.Color]::FromArgb(140, 80, 200)
        '聊天/通讯' = [System.Drawing.Color]::FromArgb(80, 190, 80)
        '影音/娱乐' = [System.Drawing.Color]::FromArgb(200, 60, 100)
        '系统工具' = [System.Drawing.Color]::FromArgb(100, 120, 140)
        '浏览器' = [System.Drawing.Color]::FromArgb(40, 160, 240)
        '游戏' = [System.Drawing.Color]::FromArgb(220, 80, 40)
        '网盘/下载' = [System.Drawing.Color]::FromArgb(0, 160, 160)
        '金融/交易' = [System.Drawing.Color]::FromArgb(180, 140, 20)
        '其他' = [System.Drawing.Color]::FromArgb(150, 150, 150)
        '文件夹' = [System.Drawing.Color]::FromArgb(240, 180, 40)
    }

    $script:categoryRules = [ordered]@{
        '系统/安全' = @('此电脑', '回收站', '控制面板', '网络', '安全', '防护', '杀毒', '卫士', '火绒', '电脑管家', '防火墙', 'defender', 'kaspersky', 'norton', 'mcafee', 'avast', 'avg', '360安全', 'geforce', '驱动', 'logi options', 'viewpower', 'windows security', 'malwarebytes', 'spybot', 'adwcleaner', 'hitmanpro', 'emsisoft', 'comodo', 'bitdefender', 'eset', 'avira', 'sophos', 'trend micro', 'panda', 'zonealarm', 'glasswire', 'wireshark', 'fiddler', 'charles', 'proxifier', 'v2rayn', 'clash for windows', 'clashx', 'shadowsocks', 'ssr', 'trojan', 'wireguard', 'openvpn', 'nordvpn', 'expressvpn', 'surfshark', 'mullvad', 'protonvpn', 'task manager', '设备管理器', '磁盘管理', '服务', '注册表', '组策略', '任务计划', '事件查看器', '系统配置', '系统信息', '资源监视器', '性能监视器', 'powershell ise', 'windows terminal', 'terminal preview')
        '办公/文档' = @('.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.pdf', '.txt', '.wps', 'word', 'excel', 'powerpoint', 'notion', 'xmind', 'acrobat', 'cajviewer', 'calibre', 'edrawmax', '蓝光五金', 'typora', 'obsidian', 'logseq', 'roam research', 'joplin', 'standard notes', 'bear', 'ulysses', 'scrivener', 'zotero', 'mendeley', 'endnote', 'papers', 'readcube', 'marginnote', 'goodnotes', 'notability', 'onenote', 'evernote', '印象笔记', '为知笔记', '幕布', '语雀', '飞书文档', '腾讯文档', '金山文档', '石墨文档', 'boardmix', 'processon', 'draw.io', 'visio', 'project', 'omniplan', 'todoist', 'ticktick', '滴答清单', 'microsoft to do', 'things', 'omnifocus', 'calendar', '日历', 'outlook', 'foxmail', '邮件', 'mail', 'thunderbird', 'spark', 'airmail')
        '设计/图形' = @('.psd', '.ai', '.cdr', '.dwg', '.max', '.blend', 'photoshop', 'illustrator', 'autocad', 'rhino', 'sketchup', 'c4d', 'after effects', 'solidworks', 'archicad', 'blender', 'pureRef', 'pureref', 'billfish', 'mastergo', 'bigjpg', 'hellofont', 'd5渲染', 'd5 启动', '天正', 'cass', 'edrawings', 'meshlab', 'acute3d', 'unreal', 'pointofix', 'eagle', 'figma', 'canva', 'coreldraw', 'indesign', 'premiere', 'davinci', '3ds max', 'maya', 'zbrush', 'substance', 'keyshot', 'v-ray', 'lumion', 'enscape', 'twinmotion', 'revit', 'navisworks', 'civil 3d', 'inventor', 'fusion 360', 'solid edge', 'catia', 'creo', 'nx ', 'freecad', 'openscad', 'slic3r', 'cura', 'prusa', 'affinity', 'sketch', 'principle', 'protopie', 'framer', 'invision', 'zeplin', 'painter', 'clip studio', 'sai', 'krita', 'gimp', 'inkscape', 'photopea', 'medibang', 'firealpaca', 'cinema 4d', 'houdini', 'modo', 'procreate', 'sketchbook')
        '开发/编程' = @('.sln', '.py', '.js', '.html', '.css', '.java', '.cpp', '.c', '.go', '.rs', '.ts', '.tsx', '.jsx', '.vue', '.rb', '.php', '.swift', '.kt', '.dart', '.lua', '.r', '.m', '.sh', '.bat', '.ps1', '.json', '.yaml', '.yml', '.xml', '.sql', '.md', '.toml', '.ini', '.cfg', '.conf', '.env', '.dockerfile', '.cmake', '.makefile', 'vscode', 'visual studio', 'pycharm', 'idea', 'github', 'git', 'trae', 'arduino', 'snagit', 'cursor', 'windsurf', 'codeium', 'copilot', 'docker', 'postman', 'insomnia', 'terminal', 'powershell', 'cmd', 'wsl', 'node', 'python', 'anaconda', 'jupyter', 'matlab', 'rstudio', 'eclipse', 'netbeans', 'intellij', 'webstorm', 'clion', 'goland', 'rustrover', 'fleet', 'xcode', 'android studio', 'flutter', 'unity', 'godot', 'vim', 'neovim', 'emacs', 'sublime', 'atom', 'notepad++', 'gitkraken', 'sourcetree', 'tower', 'fork', 'smartgit', 'devtoys', 'hoppscotch', 'swagger', 'tableplus', 'dbeaver', 'navicat', 'datagrip', 'heidisql', 'mysql workbench', 'pgadmin', 'mongocompass', 'redisinsight', 'filezilla', 'winscp', 'cyberduck', 'putty', 'securecrt', 'iterm', 'alacritty', 'hyper', 'tabby', 'warp', 'miniconda', 'npm', 'yarn', 'pnpm', 'bun', 'deno', 'cargo', 'gradle', 'maven', 'cmake', 'bazel')
        '聊天/通讯' = @('wechat', 'qq', 'dingtalk', '微信', '钉钉', 'telegram', 'skype', 'slack', 'discord', 'tim', '企业微信', '腾讯会议', 'zoom', 'teams', '飞书', 'lark', '向日葵', 'teamviewer', 'anydesk', '贝锐', 'todesk', 'rustdesk', 'line', 'whatsapp', 'signal', 'messenger', 'viber', 'kakao', 'irc', 'element', 'matrix', 'rocketchat', 'mattermost', 'zulip', 'yammer', 'chime', 'webex', 'bluejeans', 'gotomeeting', 'whereby', 'gather', 'parsec', 'moonlight', 'sunshine', 'remmina', 'splashtop', 'connectwise', 'dameware', 'supremo', 'logmein', 'airdroid', 'vysor', 'scrcpy')
        '影音/娱乐' = @('.mp4', '.mp3', '.avi', '.mkv', '.flac', '.wav', '.aac', '.ogg', '.wma', '.mov', '.wmv', '.flv', '.webm', '.m4a', '.m4v', 'potplayer', '网易云音乐', 'qq音乐', 'spotify', 'vlc', 'bilibili', '优酷', '剪映', 'capcut', '抖音', '影音先锋', 'qq影音', 'obs', 'streamlabs', 'kodi', 'plex', 'emby', 'jellyfin', 'foobar', 'aimp', 'musicbee', 'audacity', 'premiere pro', 'media player', 'vlc media', 'mpv', 'mplayer', 'kmplayer', 'gom player', 'daum pot', '5kplayer', 'iina', 'quicktime', 'apple music', 'tidal', 'deezer', '酷狗', '酷我', 'winamp', 'youtube', 'netflix', 'disney+', 'hbo max', 'prime video', 'apple tv', 'crunchyroll', 'iqiyi', '芒果tv', '西瓜视频', '快手', '小红书', '微博', 'twitter', 'instagram', 'facebook', 'tiktok', 'snapchat', 'pinterest', 'reddit', '知乎', '豆瓣')
        '系统工具' = @('everything', 'snipaste', 'bandizip', 'winrar', '7-zip', '清理', '备份', '压缩', '卸载', 'idm', 'internet download', 'dropbox', '百度网盘', '夸克网盘', '小白云盘', 'clash', 'v2ray', 'tor browser', 'ode', 'workbuddy', '全能电子地图', 'ima', 'omap', 'powertoys', 'total commander', 'directory opus', 'clover', 'qttabbar', 'listary', 'wox', 'ueli', 'flux', 'redshift', 'f.lux', 'displayfusion', 'wallpaper engine', 'rainmeter', 'autohotkey', 'ditto', 'sharex', 'screenpresso', 'picpick', 'faststone', 'hypersnap', 'ashampoo', 'glary', 'ccleaner', 'revo uninstaller', 'geek uninstaller', 'diskgenius', 'partition', 'rufus', 'ventoy', 'etcher', 'pe', '微pe', 'fpe', 'poweriso', 'ultraiso', 'daemon tools', 'wise care', 'advanced systemcare', 'cleanmymac', 'karabiner', 'bettertouchtool', 'bartender', 'istat menus', 'keyboard maestro', 'alfred', 'raycast', 'nircmd', 'process explorer', 'process monitor', 'autoruns', 'tcpview', 'rammap')
        '浏览器' = @('chrome', 'edge', 'firefox', 'safari', 'opera', 'brave', '360安全浏览器', 'vivaldi', 'yandex', 'tor', 'arc', 'floorp', 'waterfox', 'librewolf', 'pale moon', 'maxthon', '遨游', '搜狗浏览器', 'qq浏览器', 'uc浏览器', '2345浏览器', '猎豹浏览器', '世界之窗', 'cent browser', 'slimjet', 'epic privacy', 'midori', 'falkon', 'qutebrowser', 'puffin', 'sleipnir', 'lunascape', 'avant', 'greenbrowser', 'iron')
        '游戏' = @('steam', 'epic', 'wegame', 'battlenet', 'lol', 'csgo', 'pubg', '原神', 'overcooked', '双人成行', '霍格沃茨', '守望先锋', 'splitfiction', 'antigravity', 'ubisoft', 'gog', 'origin', 'rockstar', 'ea app', 'xbox', 'playstation', 'nintendo', 'switch', 'steam deck', 'geforce now', 'moonlight', 'parsec', 'rainway', 'tiny house', 'riot client', 'valorant', 'league of legends', 'dota', 'cs2', 'apex legends', 'fortnite', 'overwatch', 'warzone', 'battlefield', 'call of duty', 'minecraft', 'terraria', 'stardew valley', 'cyberpunk', 'gta', 'red dead', 'assassin', 'far cry', 'rainbow six', 'rocket league', 'fall guys', 'among us', 'hades', 'hollow knight', 'celeste', 'dead cells', 'ori', 'cuphead', 'it takes two', '鬼谷八荒', '永劫无间', '崩坏', '明日方舟', 'fgo', '阴阳师', '梦幻西游', '剑网3', '逆水寒', '天涯明月刀', '魔兽', '炉石', '星际', '暗黑', '赛博朋克', '只狼', '艾尔登法环', '黑魂', '怪物猎人', '生化危机', '最终幻想', '塞尔达', '马里奥', '宝可梦', '动物森友会', '大乱斗', '喷射战士', '星露谷', '饥荒', '缺氧', '环世界', '异星工厂', '戴森球', '群星', '文明', '全面战争', '骑马与砍杀', '城市天际线', '模拟城市', '足球经理', 'fifa', '实况', '2k', '极品飞车', '地平线', '极限竞速')
        '网盘/下载' = @('网盘', '云盘', '下载', 'download', 'thunder', '迅雷', '比特', 'bitcomet', 'qbittorrent', 'transmission', 'utorrent', 'fdm', 'free download', 'motrix', 'aria2', 'ndm', 'jdownloader', 'idm', 'internet download manager', 'dropbox', 'onedrive', 'google drive', 'mega', 'pcloud', 'box', 'sync', '坚果云', '蓝奏云', '天翼云盘', '阿里云盘', '115网盘', 'pikpak', '123pan', '123网盘', '移动云盘', '电信云盘', 'wps云盘', '腾讯微云', '和彩云', 'terabox', 'mediafire', 'mega.nz', 'downie', 'folx', 'emule', 'amule', 'soulseek', 'filezilla', 'winscp', 'cyberduck')
        '金融/交易' = @('aicoin', '国信金太阳', '委托交易', '同花顺', '东方财富', '通达信', '大智慧', '雪球', '富途', '老虎', '币安', 'okx', 'binance', 'coinbase', 'metamask', 'tradingview', '华泰', '招商证券', '中信证券', '海通证券', '广发证券', '国泰君安', '银河证券', '申万宏源', '中金', '平安证券', '盈透', 'ibkr', 'interactive brokers', 'tiger brokers', 'moomoo', '长桥', '老虎证券', '富途牛牛')
    }
}

function Save-CategoryRulesToFile {
    $categoriesObj = [ordered]@{}
    foreach ($catName in $script:categoryRules.Keys) {
        $colorHex = '#808080'
        if ($script:categoryColors.ContainsKey($catName)) {
            $colorHex = Convert-ColorToHex $script:categoryColors[$catName]
        }
        $categoriesObj[$catName] = [ordered]@{
            color = $colorHex
            rules = @($script:categoryRules[$catName])
        }
    }
    $configObj = [ordered]@{
        version = '1.0'
        categories = $categoriesObj
    }
    $configObj | ConvertTo-Json -Depth 5 | Set-Content $categoryRulesPath -Encoding UTF8
}

if (Test-Path $categoryRulesPath) {
    try {
        $rulesConfig = Get-Content $categoryRulesPath -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($catName in $rulesConfig.categories.psobject.properties.Name) {
            $catData = $rulesConfig.categories.$catName
            $script:categoryRules[$catName] = @($catData.rules)
            if ($catData.color) {
                $script:categoryColors[$catName] = Convert-HexToColor $catData.color
            } else {
                $script:categoryColors[$catName] = [System.Drawing.Color]::FromArgb(150, 150, 150)
            }
        }
    } catch {
        Write-Warning "分类规则配置文件格式错误，使用默认规则"
        Initialize-DefaultCategoryRules
    }
} else {
    Initialize-DefaultCategoryRules
    Save-CategoryRulesToFile
}

$script:customCategories = @{}
if (Test-Path $customCategoriesPath) {
    try {
        $customRaw = Get-Content $customCategoriesPath -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($prop in $customRaw.psobject.properties) {
            $script:customCategories[$prop.Name] = $prop.Value
        }
    } catch { $script:customCategories = @{} }
}

function Get-FileCategory {
    param ($Name, $Extension, $TargetPath = '')
    if ($Extension -eq '' -and (Test-Path -Path $Name -PathType Container -ErrorAction SilentlyContinue)) {
        return '文件夹'
    }
    $lowerName = $Name.ToLower()
    $lowerExt = $Extension.ToLower()
    $lowerTarget = if ($TargetPath) { $TargetPath.ToLower() } else { '' }

    $bestCat = $null
    $bestScore = 0
    foreach ($cat in $script:categoryRules.Keys) {
        foreach ($rule in $script:categoryRules[$cat]) {
            $score = 0
            if ($lowerExt -eq $rule) {
                $score = 100
            } elseif ($lowerName -eq $rule) {
                $score = 95
            } elseif ($lowerName -like "$rule") {
                $score = 90
            } elseif ($lowerName -like "*$rule*") {
                $score = 50 + [Math]::Min(30, $rule.Length * 2)
            }
            if ($lowerTarget -and $score -lt 50) {
                if ($lowerTarget -like "*$rule*") {
                    $score = 40 + [Math]::Min(20, $rule.Length)
                }
            }
            if ($score -gt $bestScore) {
                $bestScore = $score
                $bestCat = $cat
            }
        }
    }
    if ($bestScore -ge 40) {
        return $bestCat
    }
    if ($Extension -eq '' -or $Extension -eq '.lnk') {
        return '其他'
    }
    return '其他'
}

$code = @'
using System;
using System.Runtime.InteropServices;
using System.Text;

public class DesktopIconHelperV3
{
    [DllImport("user32.dll", SetLastError = true)]
    public static extern IntPtr FindWindow(string lpClassName, string lpWindowName);

    [DllImport("user32.dll", SetLastError = true)]
    public static extern IntPtr FindWindowEx(IntPtr hwndParent, IntPtr hwndChildAfter, string lpszClass, string lpszWindow);

    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern IntPtr SendMessage(IntPtr hWnd, uint Msg, IntPtr wParam, IntPtr lParam);

    [DllImport("user32.dll")]
    public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint lpdwProcessId);

    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern IntPtr OpenProcess(uint dwDesiredAccess, bool bInheritHandle, uint dwProcessId);

    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern IntPtr VirtualAllocEx(IntPtr hProcess, IntPtr lpAddress, uint dwSize, uint flAllocationType, uint flProtect);

    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern bool VirtualFreeEx(IntPtr hProcess, IntPtr lpAddress, uint dwSize, uint dwFreeType);

    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern bool ReadProcessMemory(IntPtr hProcess, IntPtr lpBaseAddress, IntPtr lpBuffer, uint nSize, out uint lpNumberOfBytesRead);

    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern bool WriteProcessMemory(IntPtr hProcess, IntPtr lpBaseAddress, IntPtr lpBuffer, uint nSize, out uint lpNumberOfBytesWritten);

    [DllImport("user32.dll")]
    public static extern bool SetProcessDPIAware();

    const uint LVM_FIRST = 0x1000;
    const uint LVM_GETITEMCOUNT = LVM_FIRST + 4;
    const uint LVM_GETITEMPOSITION = LVM_FIRST + 16;
    const uint LVM_SETITEMPOSITION = LVM_FIRST + 15;
    const uint LVM_GETITEMW = LVM_FIRST + 75;
    const uint LVIF_TEXT = 0x0001;

    public static IntPtr GetDesktopListViewHandle()
    {
        IntPtr hwndProgman = FindWindow("Progman", "Program Manager");
        IntPtr hwndShelldll = FindWindowEx(hwndProgman, IntPtr.Zero, "SHELLDLL_DefView", null);
        IntPtr hwndListView = FindWindowEx(hwndShelldll, IntPtr.Zero, "SysListView32", "FolderView");

        if (hwndListView == IntPtr.Zero)
        {
            IntPtr hwndWorkerW = IntPtr.Zero;
            do
            {
                hwndWorkerW = FindWindowEx(IntPtr.Zero, hwndWorkerW, "WorkerW", null);
                hwndShelldll = FindWindowEx(hwndWorkerW, IntPtr.Zero, "SHELLDLL_DefView", null);
                if (hwndShelldll != IntPtr.Zero)
                {
                    hwndListView = FindWindowEx(hwndShelldll, IntPtr.Zero, "SysListView32", "FolderView");
                    break;
                }
            } while (hwndWorkerW != IntPtr.Zero);
        }
        return hwndListView;
    }

    public static int GetIconCount(IntPtr hwndListView)
    {
        return (int)SendMessage(hwndListView, LVM_GETITEMCOUNT, IntPtr.Zero, IntPtr.Zero);
    }

    public static bool SetIconPosition(IntPtr hwndListView, int index, int x, int y)
    {
        int lParam = (x & 0xFFFF) | ((y & 0xFFFF) << 16);
        return (int)SendMessage(hwndListView, LVM_SETITEMPOSITION, (IntPtr)index, (IntPtr)lParam) != 0;
    }

    public static int[] GetIconPosition(IntPtr hwndListView, int index)
    {
        uint processId;
        GetWindowThreadProcessId(hwndListView, out processId);
        IntPtr hProcess = OpenProcess(0x0010 | 0x0020 | 0x0008, false, processId);
        if (hProcess == IntPtr.Zero) return null;

        IntPtr pPoint = VirtualAllocEx(hProcess, IntPtr.Zero, 8, 0x1000 | 0x2000, 0x04);
        if (pPoint == IntPtr.Zero)
        {
            CloseHandle(hProcess);
            return null;
        }

        try
        {
            SendMessage(hwndListView, LVM_GETITEMPOSITION, (IntPtr)index, pPoint);

            byte[] buffer = new byte[8];
            uint bytesRead;
            IntPtr pLocal = Marshal.AllocHGlobal(8);
            ReadProcessMemory(hProcess, pPoint, pLocal, 8, out bytesRead);
            Marshal.Copy(pLocal, buffer, 0, 8);
            Marshal.FreeHGlobal(pLocal);

            int x = BitConverter.ToInt32(buffer, 0);
            int y = BitConverter.ToInt32(buffer, 4);
            return new int[] { x, y };
        }
        finally
        {
            VirtualFreeEx(hProcess, pPoint, 0, 0x8000);
            CloseHandle(hProcess);
        }
    }

    public static string GetIconText(IntPtr hwndListView, int index)
    {
        uint processId;
        GetWindowThreadProcessId(hwndListView, out processId);
        IntPtr hProcess = OpenProcess(0x0010 | 0x0020 | 0x0008, false, processId);
        if (hProcess == IntPtr.Zero) return "";

        IntPtr pSharedMem = VirtualAllocEx(hProcess, IntPtr.Zero, 4096, 0x1000 | 0x2000, 0x04);
        if (pSharedMem == IntPtr.Zero)
        {
            CloseHandle(hProcess);
            return "";
        }

        string result = "";
        try
        {
            bool is64Bit = IntPtr.Size == 8;
            int itemSize = is64Bit ? 88 : 60;
            IntPtr pTextBuffer = new IntPtr(pSharedMem.ToInt64() + itemSize);

            byte[] localItem = new byte[itemSize];
            if (is64Bit)
            {
                BitConverter.GetBytes((uint)LVIF_TEXT).CopyTo(localItem, 0);
                BitConverter.GetBytes((int)index).CopyTo(localItem, 4);
                BitConverter.GetBytes((int)0).CopyTo(localItem, 8);
                BitConverter.GetBytes(pTextBuffer.ToInt64()).CopyTo(localItem, 24);
                BitConverter.GetBytes(1024).CopyTo(localItem, 32);
            }
            else
            {
                BitConverter.GetBytes((uint)LVIF_TEXT).CopyTo(localItem, 0);
                BitConverter.GetBytes((int)index).CopyTo(localItem, 4);
                BitConverter.GetBytes((int)0).CopyTo(localItem, 8);
                BitConverter.GetBytes(pTextBuffer.ToInt32()).CopyTo(localItem, 20);
                BitConverter.GetBytes(1024).CopyTo(localItem, 24);
            }

            uint bytesWritten;
            IntPtr pLocalItem = Marshal.AllocHGlobal(itemSize);
            Marshal.Copy(localItem, 0, pLocalItem, itemSize);
            WriteProcessMemory(hProcess, pSharedMem, pLocalItem, (uint)itemSize, out bytesWritten);
            Marshal.FreeHGlobal(pLocalItem);

            SendMessage(hwndListView, LVM_GETITEMW, (IntPtr)index, pSharedMem);

            byte[] textBuffer = new byte[2048];
            uint bytesRead;
            IntPtr pLocalText = Marshal.AllocHGlobal(2048);
            ReadProcessMemory(hProcess, pTextBuffer, pLocalText, 2048, out bytesRead);
            Marshal.Copy(pLocalText, textBuffer, 0, 2048);
            Marshal.FreeHGlobal(pLocalText);

            result = Encoding.Unicode.GetString(textBuffer);
            int nullIdx = result.IndexOf('\0');
            if (nullIdx >= 0) result = result.Substring(0, nullIdx);
        }
        finally
        {
            VirtualFreeEx(hProcess, pSharedMem, 0, 0x8000);
            CloseHandle(hProcess);
        }
        return result;
    }

    [DllImport("kernel32.dll")]
    public static extern bool CloseHandle(IntPtr hObject);
}
'@
try {
    Add-Type -TypeDefinition $code
    [DesktopIconHelperV3]::SetProcessDPIAware() | Out-Null
} catch {}

function Collect-DesktopIcons {
    $script:allItems = [System.Collections.ArrayList]::new()
    $hwndListView = [DesktopIconHelperV3]::GetDesktopListViewHandle()
    $iconCount = 0
    $iconNamesList = @()
    if ($hwndListView -ne [IntPtr]::Zero) {
        $iconCount = [DesktopIconHelperV3]::GetIconCount($hwndListView)
        for ($i = 0; $i -lt $iconCount; $i++) {
            $iconNamesList += [DesktopIconHelperV3]::GetIconText($hwndListView, $i)
        }
    }

    $fileMap = @{}
    $allFiles = @()
    $userItems = Get-ChildItem $desktopPath -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'LINSHI' -and -not $_.PSIsContainer }
    if ($userItems) { $allFiles += @($userItems) }
    if (Test-Path $publicDesktopPath) {
        $publicItems = Get-ChildItem $publicDesktopPath -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'LINSHI' -and -not $_.PSIsContainer }
        if ($publicItems) { $allFiles += @($publicItems) }
    }
    foreach ($item in $allFiles) {
        $baseName = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
        $fileMap[$baseName.ToLower()] = $item
        $fileMap[$item.Name.ToLower()] = $item
    }

    foreach ($iconName in $iconNamesList) {
        if (-not $iconName) { continue }
        $lowerName = $iconName.ToLower()
        $category = '其他'
        $extension = ''
        $fullName = $iconName
        $targetPath = ''

        if ($fileMap.ContainsKey($lowerName)) {
            $file = $fileMap[$lowerName]
            $extension = $file.Extension
            $fullName = $file.Name
            if ($extension -eq '.lnk') {
                try {
                    $shell = New-Object -ComObject WScript.Shell
                    $lnkPath = if (Test-Path $file.FullName) { $file.FullName } else { Join-Path $desktopPath $file.Name }
                    if (-not (Test-Path $lnkPath)) { $lnkPath = Join-Path $publicDesktopPath $file.Name }
                    $shortcut = $shell.CreateShortcut($lnkPath)
                    $targetPath = $shortcut.TargetPath
                } catch { $targetPath = '' }
            }
            $category = Get-FileCategory -Name $file.Name -Extension $extension -TargetPath $targetPath
        } else {
            $category = Get-FileCategory -Name $iconName -Extension ''
        }

        $autoCat = $category
        if ($script:customCategories.ContainsKey($iconName)) {
            $category = $script:customCategories[$iconName]
        }

        $script:allItems.Add([PSCustomObject]@{
            Name           = $fullName
            DisplayName    = $iconName
            Extension      = $extension
            Category       = $category
            AutoCategory   = $autoCat
        }) | Out-Null
    }

    if ($script:allItems.Count -eq 0 -and $allFiles.Count -gt 0) {
        foreach ($item in $allFiles) {
            $targetPath = ''
            if ($item.Extension -eq '.lnk') {
                try {
                    $shell = New-Object -ComObject WScript.Shell
                    $shortcut = $shell.CreateShortcut($item.FullName)
                    $targetPath = $shortcut.TargetPath
                } catch { $targetPath = '' }
            }
            $category = Get-FileCategory -Name $item.Name -Extension $item.Extension -TargetPath $targetPath
            $autoCat = $category
            if ($script:customCategories.ContainsKey([System.IO.Path]::GetFileNameWithoutExtension($item.Name))) {
                $category = $script:customCategories[[System.IO.Path]::GetFileNameWithoutExtension($item.Name)]
            }
            $script:allItems.Add([PSCustomObject]@{
                Name           = $item.Name
                DisplayName    = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
                Extension      = $item.Extension
                Category       = $category
                AutoCategory   = $autoCat
            }) | Out-Null
        }
    }
    return $iconCount
}

$configPath = Join-Path $PSScriptRoot "DesktopOrganizerConfig.json"
$lastPositionsPath = Join-Path $PSScriptRoot "DesktopOrganizerLastPositions.json"
$config = @{
    LayoutIndex = 0
    SpacingIndex = 1
    MarginIndex = 1
    CatGapIndex = 2
    SortIndex = 0
    CategoryOffsets = @{}
    UncheckedCats = @()
}
if (Test-Path $configPath) {
    try {
        $loaded = Get-Content $configPath -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($loaded.LayoutIndex -ne $null) { $config.LayoutIndex = $loaded.LayoutIndex }
        if ($loaded.SpacingIndex -ne $null) { $config.SpacingIndex = $loaded.SpacingIndex }
        if ($loaded.MarginIndex -ne $null) { $config.MarginIndex = $loaded.MarginIndex }
        if ($loaded.CatGapIndex -ne $null) { $config.CatGapIndex = $loaded.CatGapIndex }
        if ($loaded.SortIndex -ne $null) { $config.SortIndex = $loaded.SortIndex }
        if ($loaded.CategoryOffsets -ne $null) {
            foreach ($prop in $loaded.CategoryOffsets.psobject.properties) {
                $config.CategoryOffsets[$prop.Name] = @{ X = [int]$prop.Value.X; Y = [int]$prop.Value.Y }
            }
        }
        if ($loaded.UncheckedCats -ne $null) { $config.UncheckedCats = $loaded.UncheckedCats }
    } catch {}
}

$script:categoryOffsets = $config.CategoryOffsets
$script:isDragging = $false
$script:dragCategory = $null
$script:dragStartX = 0
$script:dragStartY = 0
$script:dragStartOffsetX = 0
$script:dragStartOffsetY = 0
$script:categoryBounds = @{}
$script:lastPositions = $null
$script:allItems = [System.Collections.ArrayList]::new()
$catCheckboxes = @{}

if (Test-Path $lastPositionsPath) {
    try {
        $lpRaw = Get-Content $lastPositionsPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $script:lastPositions = @{}
        foreach ($prop in $lpRaw.psobject.properties) {
            $script:lastPositions[$prop.Name] = @{ X = [int]$prop.Value.X; Y = [int]$prop.Value.Y }
        }
    } catch { $script:lastPositions = $null }
}

function Add-ButtonHover {
    param ($Button, [int]$Darken = 25)
    $originalColor = $Button.BackColor
    $Button.Tag = $originalColor
    $Button.Add_MouseEnter({
        $c = $this.Tag
        $this.BackColor = [System.Drawing.Color]::FromArgb(
            [Math]::Max(0, $c.R - $Darken),
            [Math]::Max(0, $c.G - $Darken),
            [Math]::Max(0, $c.B - $Darken)
        )
    })
    $Button.Add_MouseLeave({
        $this.BackColor = $this.Tag
    })
}

function Update-StatusBar {
    if ($script:allItems.Count -eq 0) {
        $statusLabel.Text = "  桌面图标: 0"
        return
    }
    $totalIcons = $script:allItems.Count
    $selectedCats = @()
    foreach ($catName in $catCheckboxes.Keys) {
        if ($catCheckboxes[$catName].Checked) { $selectedCats += $catName }
    }
    $arrangeCount = ($script:allItems | Where-Object { $selectedCats -contains $_.Category }).Count
    $totalCats = $catCheckboxes.Count
    $selectedCatCount = $selectedCats.Count
    $undoStatus = if ($script:lastPositions) { " | 可撤销" } else { "" }
    $statusLabel.Text = "  桌面图标: $totalIcons | 待排列: $arrangeCount | 分类: $selectedCatCount/$totalCats$undoStatus"
}

Collect-DesktopIcons | Out-Null

$form = New-Object System.Windows.Forms.Form
$form.Text = '桌面图标整理工具'
$form.Size = New-Object System.Drawing.Size(1100, 750)
$form.StartPosition = 'CenterScreen'
$form.MinimumSize = New-Object System.Drawing.Size(900, 600)
$form.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$form.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$form.ShowIcon = $false

$topPanel = New-Object System.Windows.Forms.Panel
$topPanel.Dock = 'Top'
$topPanel.Height = 56
$topPanel.BackColor = [System.Drawing.Color]::White
$topPanel.Padding = New-Object System.Windows.Forms.Padding(20, 0, 20, 0)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = '桌面图标整理工具'
$titleLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::FromArgb(40, 40, 40)
$titleLabel.AutoSize = $true
$titleLabel.Location = New-Object System.Drawing.Point(20, 14)
$topPanel.Controls.Add($titleLabel)

$versionLabel = New-Object System.Windows.Forms.Label
$versionLabel.Text = 'v6.0'
$versionLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$versionLabel.ForeColor = [System.Drawing.Color]::FromArgb(160, 160, 160)
$versionLabel.AutoSize = $true
$versionLabel.Location = New-Object System.Drawing.Point(195, 22)
$topPanel.Controls.Add($versionLabel)

$topSep = New-Object System.Windows.Forms.Panel
$topSep.Dock = 'Bottom'
$topSep.Height = 1
$topSep.BackColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
$topPanel.Controls.Add($topSep)

$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Dock = 'Fill'
$tabControl.Padding = New-Object System.Drawing.Point(14, 8)
$tabControl.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10)
$form.Controls.Add($tabControl)
$form.Controls.Add($topPanel)

$statusStrip = New-Object System.Windows.Forms.StatusStrip
$statusStrip.BackColor = [System.Drawing.Color]::White
$statusStrip.SizingGrip = $false
$statusLabel = New-Object System.Windows.Forms.ToolStripStatusLabel
$statusLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$statusLabel.ForeColor = [System.Drawing.Color]::FromArgb(100, 100, 100)
$statusLabel.Spring = $true
$statusLabel.TextAlign = 'MiddleLeft'
$statusStrip.Items.Add($statusLabel) | Out-Null
$form.Controls.Add($statusStrip)

$tabArrange = New-Object System.Windows.Forms.TabPage
$tabArrange.Text = '区域排列'
$tabArrange.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$tabArrange.Padding = New-Object System.Windows.Forms.Padding(0)
$tabControl.TabPages.Add($tabArrange)

$arrangeLeftPanel = New-Object System.Windows.Forms.Panel
$arrangeLeftPanel.Dock = 'Left'
$arrangeLeftPanel.Width = 330
$arrangeLeftPanel.BackColor = [System.Drawing.Color]::White

$leftSep = New-Object System.Windows.Forms.Panel
$leftSep.Dock = 'Right'
$leftSep.Width = 1
$leftSep.BackColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
$arrangeLeftPanel.Controls.Add($leftSep)

$btnPanel = New-Object System.Windows.Forms.Panel
$btnPanel.Dock = 'Bottom'
$btnPanel.Height = 145
$btnPanel.BackColor = [System.Drawing.Color]::White
$btnPanel.Padding = New-Object System.Windows.Forms.Padding(15, 10, 15, 10)

$arrangeBtn = New-Object System.Windows.Forms.Button
$arrangeBtn.Text = '执行桌面排列'
$arrangeBtn.Size = New-Object System.Drawing.Size(298, 42)
$arrangeBtn.Location = New-Object System.Drawing.Point(15, 8)
$arrangeBtn.FlatStyle = 'Flat'
$arrangeBtn.FlatAppearance.BorderSize = 0
$arrangeBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 212)
$arrangeBtn.ForeColor = [System.Drawing.Color]::White
$arrangeBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 11, [System.Drawing.FontStyle]::Bold)
$arrangeBtn.Cursor = 'Hand'
Add-ButtonHover -Button $arrangeBtn -Darken 30
$btnPanel.Controls.Add($arrangeBtn)

$undoBtn = New-Object System.Windows.Forms.Button
$undoBtn.Text = '撤销上次排列'
$undoBtn.Size = New-Object System.Drawing.Size(298, 36)
$undoBtn.Location = New-Object System.Drawing.Point(15, 55)
$undoBtn.FlatStyle = 'Flat'
$undoBtn.FlatAppearance.BorderSize = 0
$undoBtn.BackColor = [System.Drawing.Color]::FromArgb(202, 80, 16)
$undoBtn.ForeColor = [System.Drawing.Color]::White
$undoBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$undoBtn.Cursor = 'Hand'
$undoBtn.Enabled = ($script:lastPositions -ne $null)
Add-ButtonHover -Button $undoBtn -Darken 30
$btnPanel.Controls.Add($undoBtn)

$resetBtn = New-Object System.Windows.Forms.Button
$resetBtn.Text = '重置拖拽'
$resetBtn.Size = New-Object System.Drawing.Size(144, 34)
$resetBtn.Location = New-Object System.Drawing.Point(15, 98)
$resetBtn.FlatStyle = 'Flat'
$resetBtn.FlatAppearance.BorderSize = 0
$resetBtn.BackColor = [System.Drawing.Color]::FromArgb(224, 224, 224)
$resetBtn.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$resetBtn.Cursor = 'Hand'
Add-ButtonHover -Button $resetBtn -Darken 15
$btnPanel.Controls.Add($resetBtn)

$refreshBtn = New-Object System.Windows.Forms.Button
$refreshBtn.Text = '刷新数据'
$refreshBtn.Size = New-Object System.Drawing.Size(144, 34)
$refreshBtn.Location = New-Object System.Drawing.Point(169, 98)
$refreshBtn.FlatStyle = 'Flat'
$refreshBtn.FlatAppearance.BorderSize = 0
$refreshBtn.BackColor = [System.Drawing.Color]::FromArgb(224, 224, 224)
$refreshBtn.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$refreshBtn.Cursor = 'Hand'
Add-ButtonHover -Button $refreshBtn -Darken 15
$btnPanel.Controls.Add($refreshBtn)

$arrangeLeftPanel.Controls.Add($btnPanel)

$contentPanel = New-Object System.Windows.Forms.Panel
$contentPanel.Dock = 'Fill'
$contentPanel.BackColor = [System.Drawing.Color]::White
$contentPanel.AutoScroll = $true
$contentPanel.Padding = New-Object System.Windows.Forms.Padding(15, 10, 15, 5)

$yPos = 10

$layoutLabel = New-Object System.Windows.Forms.Label
$layoutLabel.Text = '排列布局'
$layoutLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$layoutLabel.Location = New-Object System.Drawing.Point(15, $yPos)
$layoutLabel.AutoSize = $true
$contentPanel.Controls.Add($layoutLabel)

$yPos += 28
$layoutCombo = New-Object System.Windows.Forms.ComboBox
$layoutCombo.Location = New-Object System.Drawing.Point(15, $yPos)
$layoutCombo.Size = New-Object System.Drawing.Size(288, 28)
$layoutCombo.DropDownStyle = 'DropDownList'
$layoutCombo.FlatStyle = 'Flat'
$layoutCombo.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$layoutCombo.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$layoutCombo.Items.Add('从左到右按列排列') | Out-Null
$layoutCombo.Items.Add('从上到下按行排列') | Out-Null
$layoutCombo.Items.Add('区域划分 - 网格布局') | Out-Null
$layoutCombo.Items.Add('区域划分 - 自由布局') | Out-Null
$layoutCombo.SelectedIndex = $config.LayoutIndex
$contentPanel.Controls.Add($layoutCombo)

$yPos += 40
$spacingLabel = New-Object System.Windows.Forms.Label
$spacingLabel.Text = '图标间距'
$spacingLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$spacingLabel.Location = New-Object System.Drawing.Point(15, $yPos)
$spacingLabel.AutoSize = $true
$contentPanel.Controls.Add($spacingLabel)

$yPos += 28
$spacingCombo = New-Object System.Windows.Forms.ComboBox
$spacingCombo.Location = New-Object System.Drawing.Point(15, $yPos)
$spacingCombo.Size = New-Object System.Drawing.Size(288, 28)
$spacingCombo.DropDownStyle = 'DropDownList'
$spacingCombo.FlatStyle = 'Flat'
$spacingCombo.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$spacingCombo.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$spacingCombo.Items.Add('紧凑 (75)') | Out-Null
$spacingCombo.Items.Add('标准 (90)') | Out-Null
$spacingCombo.Items.Add('宽松 (110)') | Out-Null
$spacingCombo.Items.Add('特宽 (130)') | Out-Null
$spacingCombo.Items.Add('超宽 (150)') | Out-Null
$spacingCombo.SelectedIndex = $config.SpacingIndex
$contentPanel.Controls.Add($spacingCombo)

$yPos += 40
$marginLabel = New-Object System.Windows.Forms.Label
$marginLabel.Text = '屏幕边距'
$marginLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$marginLabel.Location = New-Object System.Drawing.Point(15, $yPos)
$marginLabel.AutoSize = $true
$contentPanel.Controls.Add($marginLabel)

$yPos += 28
$marginCombo = New-Object System.Windows.Forms.ComboBox
$marginCombo.Location = New-Object System.Drawing.Point(15, $yPos)
$marginCombo.Size = New-Object System.Drawing.Size(288, 28)
$marginCombo.DropDownStyle = 'DropDownList'
$marginCombo.FlatStyle = 'Flat'
$marginCombo.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$marginCombo.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$marginCombo.Items.Add('极小 (20)') | Out-Null
$marginCombo.Items.Add('小 (40)') | Out-Null
$marginCombo.Items.Add('中 (60)') | Out-Null
$marginCombo.Items.Add('大 (80)') | Out-Null
$marginCombo.Items.Add('超大 (120)') | Out-Null
$marginCombo.SelectedIndex = $config.MarginIndex
$contentPanel.Controls.Add($marginCombo)

$yPos += 40
$catGapLabel = New-Object System.Windows.Forms.Label
$catGapLabel.Text = '分类间距'
$catGapLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$catGapLabel.Location = New-Object System.Drawing.Point(15, $yPos)
$catGapLabel.AutoSize = $true
$contentPanel.Controls.Add($catGapLabel)

$yPos += 28
$catGapCombo = New-Object System.Windows.Forms.ComboBox
$catGapCombo.Location = New-Object System.Drawing.Point(15, $yPos)
$catGapCombo.Size = New-Object System.Drawing.Size(288, 28)
$catGapCombo.DropDownStyle = 'DropDownList'
$catGapCombo.FlatStyle = 'Flat'
$catGapCombo.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$catGapCombo.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$catGapCombo.Items.Add('无间距 (0)') | Out-Null
$catGapCombo.Items.Add('小间距 (30)') | Out-Null
$catGapCombo.Items.Add('中间距 (60)') | Out-Null
$catGapCombo.Items.Add('大间距 (100)') | Out-Null
$catGapCombo.Items.Add('超大间距 (150)') | Out-Null
$catGapCombo.SelectedIndex = $config.CatGapIndex
$contentPanel.Controls.Add($catGapCombo)

$yPos += 40
$sortLabel = New-Object System.Windows.Forms.Label
$sortLabel.Text = '分类内排序'
$sortLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$sortLabel.Location = New-Object System.Drawing.Point(15, $yPos)
$sortLabel.AutoSize = $true
$contentPanel.Controls.Add($sortLabel)

$yPos += 28
$sortCombo = New-Object System.Windows.Forms.ComboBox
$sortCombo.Location = New-Object System.Drawing.Point(15, $yPos)
$sortCombo.Size = New-Object System.Drawing.Size(288, 28)
$sortCombo.DropDownStyle = 'DropDownList'
$sortCombo.FlatStyle = 'Flat'
$sortCombo.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$sortCombo.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$sortCombo.Items.Add('默认顺序') | Out-Null
$sortCombo.Items.Add('按名称升序 (A-Z)') | Out-Null
$sortCombo.Items.Add('按名称降序 (Z-A)') | Out-Null
$sortCombo.SelectedIndex = $config.SortIndex
$contentPanel.Controls.Add($sortCombo)

$yPos += 42
$catHeaderPanel = New-Object System.Windows.Forms.Panel
$catHeaderPanel.Location = New-Object System.Drawing.Point(15, $yPos)
$catHeaderPanel.Size = New-Object System.Drawing.Size(288, 28)
$catHeaderPanel.BackColor = [System.Drawing.Color]::White

$catLabel = New-Object System.Windows.Forms.Label
$catLabel.Text = '参与排列的分类'
$catLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$catLabel.Location = New-Object System.Drawing.Point(0, 4)
$catLabel.AutoSize = $true
$catHeaderPanel.Controls.Add($catLabel)

$selectAllBtn = New-Object System.Windows.Forms.Button
$selectAllBtn.Text = '全选'
$selectAllBtn.Size = New-Object System.Drawing.Size(48, 24)
$selectAllBtn.Location = New-Object System.Drawing.Point(192, 2)
$selectAllBtn.FlatStyle = 'Flat'
$selectAllBtn.FlatAppearance.BorderSize = 0
$selectAllBtn.BackColor = [System.Drawing.Color]::FromArgb(240, 240, 240)
$selectAllBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 8)
$selectAllBtn.Cursor = 'Hand'
Add-ButtonHover -Button $selectAllBtn -Darken 15
$catHeaderPanel.Controls.Add($selectAllBtn)

$deselectAllBtn = New-Object System.Windows.Forms.Button
$deselectAllBtn.Text = '清空'
$deselectAllBtn.Size = New-Object System.Drawing.Size(48, 24)
$deselectAllBtn.Location = New-Object System.Drawing.Point(242, 2)
$deselectAllBtn.FlatStyle = 'Flat'
$deselectAllBtn.FlatAppearance.BorderSize = 0
$deselectAllBtn.BackColor = [System.Drawing.Color]::FromArgb(240, 240, 240)
$deselectAllBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 8)
$deselectAllBtn.Cursor = 'Hand'
Add-ButtonHover -Button $deselectAllBtn -Darken 15
$catHeaderPanel.Controls.Add($deselectAllBtn)

$contentPanel.Controls.Add($catHeaderPanel)

$yPos += 32
$catCheckPanel = New-Object System.Windows.Forms.FlowLayoutPanel
$catCheckPanel.Location = New-Object System.Drawing.Point(15, $yPos)
$catCheckPanel.Size = New-Object System.Drawing.Size(288, 300)
$catCheckPanel.FlowDirection = 'TopDown'
$catCheckPanel.AutoScroll = $true
$catCheckPanel.WrapContents = $false
$catCheckPanel.BackColor = [System.Drawing.Color]::White
$contentPanel.Controls.Add($catCheckPanel)

$arrangeLeftPanel.Controls.Add($contentPanel)

$arrangeRightPanel = New-Object System.Windows.Forms.Panel
$arrangeRightPanel.Dock = 'Fill'
$arrangeRightPanel.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 245)
$arrangeRightPanel.Padding = New-Object System.Windows.Forms.Padding(15)

$previewInfoLabel = New-Object System.Windows.Forms.Label
$previewInfoLabel.Dock = 'Bottom'
$previewInfoLabel.Height = 24
$previewInfoLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$previewInfoLabel.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 120)
$previewInfoLabel.TextAlign = 'MiddleLeft'
$previewInfoLabel.Padding = New-Object System.Windows.Forms.Padding(5, 0, 0, 0)
$previewInfoLabel.Text = ''
$arrangeRightPanel.Controls.Add($previewInfoLabel)

$previewPanel = New-Object System.Windows.Forms.Panel
$previewPanel.Dock = 'Fill'
$previewPanel.BackColor = [System.Drawing.Color]::White
$arrangeRightPanel.Controls.Add($previewPanel)

$previewCanvas = New-Object System.Windows.Forms.PictureBox
$previewCanvas.Dock = 'Fill'
$previewCanvas.BackColor = [System.Drawing.Color]::White
$previewCanvas.Cursor = 'Default'
$previewPanel.Controls.Add($previewCanvas)

$tabArrange.Controls.Add($arrangeRightPanel)
$tabArrange.Controls.Add($arrangeLeftPanel)

$tabRestore = New-Object System.Windows.Forms.TabPage
$tabRestore.Text = '恢复工具'
$tabRestore.BackColor = [System.Drawing.Color]::White
$tabRestore.Padding = New-Object System.Windows.Forms.Padding(20)
$tabControl.TabPages.Add($tabRestore)

$restoreDescLabel = New-Object System.Windows.Forms.Label
$restoreDescLabel.Text = '从桌面分类文件夹中恢复图标到桌面根目录 (用于撤销物理移动)'
$restoreDescLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$restoreDescLabel.ForeColor = [System.Drawing.Color]::FromArgb(80, 80, 80)
$restoreDescLabel.AutoSize = $true
$restoreDescLabel.Location = New-Object System.Drawing.Point(20, 20)
$tabRestore.Controls.Add($restoreDescLabel)

$restoreCheckList = New-Object System.Windows.Forms.CheckedListBox
$restoreCheckList.Location = New-Object System.Drawing.Point(20, 55)
$restoreCheckList.Size = New-Object System.Drawing.Size(800, 380)
$restoreCheckList.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10)
$restoreCheckList.CheckOnClick = $true
$restoreCheckList.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$restoreCheckList.BackColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$tabRestore.Controls.Add($restoreCheckList)

$restoreBtnPanel = New-Object System.Windows.Forms.Panel
$restoreBtnPanel.Location = New-Object System.Drawing.Point(20, 450)
$restoreBtnPanel.Size = New-Object System.Drawing.Size(800, 50)
$restoreBtnPanel.BackColor = [System.Drawing.Color]::White

$restoreSelectAllBtn = New-Object System.Windows.Forms.Button
$restoreSelectAllBtn.Text = '全选'
$restoreSelectAllBtn.Size = New-Object System.Drawing.Size(100, 40)
$restoreSelectAllBtn.Location = New-Object System.Drawing.Point(0, 5)
$restoreSelectAllBtn.FlatStyle = 'Flat'
$restoreSelectAllBtn.FlatAppearance.BorderSize = 0
$restoreSelectAllBtn.BackColor = [System.Drawing.Color]::FromArgb(224, 224, 224)
$restoreSelectAllBtn.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$restoreSelectAllBtn.Cursor = 'Hand'
Add-ButtonHover -Button $restoreSelectAllBtn -Darken 15
$restoreBtnPanel.Controls.Add($restoreSelectAllBtn)

$restoreDeselectBtn = New-Object System.Windows.Forms.Button
$restoreDeselectBtn.Text = '取消全选'
$restoreDeselectBtn.Size = New-Object System.Drawing.Size(100, 40)
$restoreDeselectBtn.Location = New-Object System.Drawing.Point(110, 5)
$restoreDeselectBtn.FlatStyle = 'Flat'
$restoreDeselectBtn.FlatAppearance.BorderSize = 0
$restoreDeselectBtn.BackColor = [System.Drawing.Color]::FromArgb(224, 224, 224)
$restoreDeselectBtn.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$restoreDeselectBtn.Cursor = 'Hand'
Add-ButtonHover -Button $restoreDeselectBtn -Darken 15
$restoreBtnPanel.Controls.Add($restoreDeselectBtn)

$restoreBtn = New-Object System.Windows.Forms.Button
$restoreBtn.Text = '执行恢复'
$restoreBtn.Size = New-Object System.Drawing.Size(180, 40)
$restoreBtn.Location = New-Object System.Drawing.Point(230, 5)
$restoreBtn.FlatStyle = 'Flat'
$restoreBtn.FlatAppearance.BorderSize = 0
$restoreBtn.BackColor = [System.Drawing.Color]::FromArgb(16, 124, 65)
$restoreBtn.ForeColor = [System.Drawing.Color]::White
$restoreBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$restoreBtn.Cursor = 'Hand'
Add-ButtonHover -Button $restoreBtn -Darken 30
$restoreBtnPanel.Controls.Add($restoreBtn)

$tabRestore.Controls.Add($restoreBtnPanel)

$tabCustomCat = New-Object System.Windows.Forms.TabPage
$tabCustomCat.Text = '分类调整'
$tabCustomCat.BackColor = [System.Drawing.Color]::White
$tabCustomCat.Padding = New-Object System.Windows.Forms.Padding(20)
$tabControl.TabPages.Add($tabCustomCat)

$customCatDescLabel = New-Object System.Windows.Forms.Label
$customCatDescLabel.Text = '检查并修改图标的自动分类结果，自定义分类将被持久保存'
$customCatDescLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$customCatDescLabel.ForeColor = [System.Drawing.Color]::FromArgb(80, 80, 80)
$customCatDescLabel.AutoSize = $true
$customCatDescLabel.Location = New-Object System.Drawing.Point(20, 20)
$tabCustomCat.Controls.Add($customCatDescLabel)

$customCatGrid = New-Object System.Windows.Forms.DataGridView
$customCatGrid.Location = New-Object System.Drawing.Point(20, 55)
$customCatGrid.Size = New-Object System.Drawing.Size(800, 380)
$customCatGrid.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$customCatGrid.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
$customCatGrid.BackgroundColor = [System.Drawing.Color]::FromArgb(250, 250, 250)
$customCatGrid.AllowUserToAddRows = $false
$customCatGrid.AllowUserToDeleteRows = $false
$customCatGrid.AllowUserToResizeRows = $false
$customCatGrid.MultiSelect = $false
$customCatGrid.SelectionMode = 'FullRowSelect'
$customCatGrid.RowHeadersVisible = $false
$customCatGrid.AutoSizeColumnsMode = 'Fill'
$customCatGrid.ColumnHeadersHeightSizeMode = 'DisableResizing'
$customCatGrid.ColumnHeadersHeight = 30
$customCatGrid.RowTemplate.Height = 28
$customCatGrid.CellBorderStyle = 'SingleVertical'
$customCatGrid.GridColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
$tabCustomCat.Controls.Add($customCatGrid)

$customCatBtnPanel = New-Object System.Windows.Forms.Panel
$customCatBtnPanel.Location = New-Object System.Drawing.Point(20, 450)
$customCatBtnPanel.Size = New-Object System.Drawing.Size(800, 50)
$customCatBtnPanel.BackColor = [System.Drawing.Color]::White

$customCatSaveBtn = New-Object System.Windows.Forms.Button
$customCatSaveBtn.Text = '保存自定义分类'
$customCatSaveBtn.Size = New-Object System.Drawing.Size(160, 40)
$customCatSaveBtn.Location = New-Object System.Drawing.Point(0, 5)
$customCatSaveBtn.FlatStyle = 'Flat'
$customCatSaveBtn.FlatAppearance.BorderSize = 0
$customCatSaveBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 212)
$customCatSaveBtn.ForeColor = [System.Drawing.Color]::White
$customCatSaveBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10, [System.Drawing.FontStyle]::Bold)
$customCatSaveBtn.Cursor = 'Hand'
Add-ButtonHover -Button $customCatSaveBtn -Darken 30
$customCatBtnPanel.Controls.Add($customCatSaveBtn)

$customCatResetBtn = New-Object System.Windows.Forms.Button
$customCatResetBtn.Text = '重置为自动分类'
$customCatResetBtn.Size = New-Object System.Drawing.Size(160, 40)
$customCatResetBtn.Location = New-Object System.Drawing.Point(170, 5)
$customCatResetBtn.FlatStyle = 'Flat'
$customCatResetBtn.FlatAppearance.BorderSize = 0
$customCatResetBtn.BackColor = [System.Drawing.Color]::FromArgb(224, 224, 224)
$customCatResetBtn.ForeColor = [System.Drawing.Color]::FromArgb(60, 60, 60)
$customCatResetBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10)
$customCatResetBtn.Cursor = 'Hand'
Add-ButtonHover -Button $customCatResetBtn -Darken 15
$customCatBtnPanel.Controls.Add($customCatResetBtn)

$customCatClearBtn = New-Object System.Windows.Forms.Button
$customCatClearBtn.Text = '清除所有自定义'
$customCatClearBtn.Size = New-Object System.Drawing.Size(160, 40)
$customCatClearBtn.Location = New-Object System.Drawing.Point(340, 5)
$customCatClearBtn.FlatStyle = 'Flat'
$customCatClearBtn.FlatAppearance.BorderSize = 0
$customCatClearBtn.BackColor = [System.Drawing.Color]::FromArgb(202, 80, 16)
$customCatClearBtn.ForeColor = [System.Drawing.Color]::White
$customCatClearBtn.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 10)
$customCatClearBtn.Cursor = 'Hand'
Add-ButtonHover -Button $customCatClearBtn -Darken 30
$customCatBtnPanel.Controls.Add($customCatClearBtn)

$customCatInfoLabel = New-Object System.Windows.Forms.Label
$customCatInfoLabel.Text = ''
$customCatInfoLabel.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9)
$customCatInfoLabel.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 120)
$customCatInfoLabel.AutoSize = $true
$customCatInfoLabel.Location = New-Object System.Drawing.Point(520, 15)
$customCatBtnPanel.Controls.Add($customCatInfoLabel)

$tabCustomCat.Controls.Add($customCatBtnPanel)

function Update-CategoryCheckboxes {
    $catCheckPanel.Controls.Clear()
    $catCheckboxes.Clear()
    $categories = $script:allItems | Group-Object -Property Category | Sort-Object Count -Descending
    foreach ($cat in $categories) {
        $cb = New-Object System.Windows.Forms.CheckBox
        $cb.Text = "$($cat.Name) ($($cat.Count))"
        $cb.Checked = ($config.UncheckedCats -notcontains $cat.Name)
        $cb.AutoSize = $true
        $cb.FlatStyle = 'Flat'
        if ($script:categoryColors.ContainsKey($cat.Name)) {
            $cb.ForeColor = $script:categoryColors[$cat.Name]
            $cb.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Bold)
        }
        $cb.Margin = New-Object System.Windows.Forms.Padding(0, 4, 0, 4)
        $cb.Add_CheckedChanged({ Draw-Preview; Update-StatusBar })
        $catCheckPanel.Controls.Add($cb)
        $catCheckboxes[$cat.Name] = $cb
    }
}

Update-CategoryCheckboxes

function Load-CustomCategoryGrid {
    $customCatGrid.Rows.Clear()
    $customCatGrid.Columns.Clear()

    $colName = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colName.HeaderText = '图标名称'
    $colName.Name = 'DisplayName'
    $colName.ReadOnly = $true
    $colName.FillWeight = 35
    $customCatGrid.Columns.Add($colName) | Out-Null

    $colAuto = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colAuto.HeaderText = '自动分类'
    $colAuto.Name = 'AutoCategory'
    $colAuto.ReadOnly = $true
    $colAuto.FillWeight = 20
    $customCatGrid.Columns.Add($colAuto) | Out-Null

    $colCustom = New-Object System.Windows.Forms.DataGridViewComboBoxColumn
    $colCustom.HeaderText = '当前分类'
    $colCustom.Name = 'Category'
    $colCustom.FillWeight = 25
    $colCustom.DisplayStyle = 'ComboBox'
    $colCustom.FlatStyle = 'Flat'
    $allCatNames = @($script:categoryRules.Keys) + @('其他', '文件夹') | Select-Object -Unique
    foreach ($catName in $allCatNames) {
        $colCustom.Items.Add($catName) | Out-Null
    }
    $customCatGrid.Columns.Add($colCustom) | Out-Null

    $colStatus = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colStatus.HeaderText = '状态'
    $colStatus.Name = 'Status'
    $colStatus.ReadOnly = $true
    $colStatus.FillWeight = 20
    $customCatGrid.Columns.Add($colStatus) | Out-Null

    $sortedItems = @($script:allItems | Sort-Object DisplayName)
    foreach ($item in $sortedItems) {
        $isCustom = $script:customCategories.ContainsKey($item.DisplayName)
        $statusText = if ($isCustom) { '已自定义' } else { '自动' }
        $rowIdx = $customCatGrid.Rows.Add()
        $row = $customCatGrid.Rows[$rowIdx]
        $row.Cells['DisplayName'].Value = $item.DisplayName
        $row.Cells['AutoCategory'].Value = $item.AutoCategory
        $row.Cells['Category'].Value = $item.Category
        $row.Cells['Status'].Value = $statusText

        if ($script:categoryColors.ContainsKey($item.AutoCategory)) {
            $row.Cells['AutoCategory'].Style.ForeColor = $script:categoryColors[$item.AutoCategory]
            $row.Cells['AutoCategory'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Bold)
        }
        if ($script:categoryColors.ContainsKey($item.Category)) {
            $row.Cells['Category'].Style.ForeColor = $script:categoryColors[$item.Category]
            $row.Cells['Category'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Bold)
        }
        if ($isCustom) {
            $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(0, 120, 212)
            $row.Cells['Status'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Bold)
        } else {
            $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(150, 150, 150)
        }
    }

    $customCount = $script:customCategories.Count
    $customCatInfoLabel.Text = "共 $($script:allItems.Count) 个图标 | 已自定义: $customCount 个"
}

$customCatGrid.Add_CellValueChanged({
    if ($_.ColumnIndex -ge 0 -and $_.RowIndex -ge 0) {
        $col = $customCatGrid.Columns[$_.ColumnIndex]
        if ($col.Name -eq 'Category') {
            $displayName = $customCatGrid.Rows[$_.RowIndex].Cells['DisplayName'].Value
            $newCat = $customCatGrid.Rows[$_.RowIndex].Cells['Category'].Value
            $autoCat = $customCatGrid.Rows[$_.RowIndex].Cells['AutoCategory'].Value
            if ($newCat -and $displayName) {
                if ($newCat -ne $autoCat) {
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Value = '已自定义'
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(0, 120, 212)
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Bold)
                } else {
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Value = '自动'
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(150, 150, 150)
                    $customCatGrid.Rows[$_.RowIndex].Cells['Status'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Regular)
                }
                if ($script:categoryColors.ContainsKey($newCat)) {
                    $customCatGrid.Rows[$_.RowIndex].Cells['Category'].Style.ForeColor = $script:categoryColors[$newCat]
                }
            }
        }
    }
})

$customCatGrid.Add_CurrentCellDirtyStateChanged({
    if ($customCatGrid.IsCurrentCellDirty -and $customCatGrid.CurrentCell.OwningColumn.Name -eq 'Category') {
        $customCatGrid.CommitEdit('CurrentCellChange') | Out-Null
    }
})

$customCatSaveBtn.Add_Click({
    $script:customCategories.Clear()
    for ($i = 0; $i -lt $customCatGrid.Rows.Count; $i++) {
        $displayName = $customCatGrid.Rows[$i].Cells['DisplayName'].Value
        $currentCat = $customCatGrid.Rows[$i].Cells['Category'].Value
        $autoCat = $customCatGrid.Rows[$i].Cells['AutoCategory'].Value
        if ($displayName -and $currentCat -and $currentCat -ne $autoCat) {
            $script:customCategories[$displayName] = $currentCat
        }
    }

    foreach ($item in $script:allItems) {
        if ($script:customCategories.ContainsKey($item.DisplayName)) {
            $item.Category = $script:customCategories[$item.DisplayName]
        } else {
            $item.Category = $item.AutoCategory
        }
    }

    $customOut = @{}
    foreach ($key in $script:customCategories.Keys) {
        $customOut[$key] = $script:customCategories[$key]
    }
    $customOut | ConvertTo-Json -Depth 3 | Set-Content $customCategoriesPath -Encoding UTF8

    Update-CategoryCheckboxes
    Draw-Preview
    Update-StatusBar

    $customCount = $script:customCategories.Count
    $customCatInfoLabel.Text = "共 $($script:allItems.Count) 个图标 | 已自定义: $customCount 个"
    [System.Windows.Forms.MessageBox]::Show("已保存 $customCount 个自定义分类`n分类调整已应用到排列预览", '保存成功', 'OK', 'Information')
})

$customCatResetBtn.Add_Click({
    for ($i = 0; $i -lt $customCatGrid.Rows.Count; $i++) {
        $autoCat = $customCatGrid.Rows[$i].Cells['AutoCategory'].Value
        $customCatGrid.Rows[$i].Cells['Category'].Value = $autoCat
        $customCatGrid.Rows[$i].Cells['Status'].Value = '自动'
        $customCatGrid.Rows[$i].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(150, 150, 150)
        $customCatGrid.Rows[$i].Cells['Status'].Style.Font = New-Object System.Drawing.Font('Microsoft YaHei UI', 9, [System.Drawing.FontStyle]::Regular)
        if ($script:categoryColors.ContainsKey($autoCat)) {
            $customCatGrid.Rows[$i].Cells['Category'].Style.ForeColor = $script:categoryColors[$autoCat]
        }
    }
})

$customCatClearBtn.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show(
        '将清除所有自定义分类设置，恢复为自动分类。`n`n继续吗？',
        '确认清除',
        'YesNo',
        'Question'
    )
    if ($result -ne 'Yes') { return }

    $script:customCategories.Clear()
    if (Test-Path $customCategoriesPath) { Remove-Item $customCategoriesPath -Force }

    foreach ($item in $script:allItems) {
        $item.Category = $item.AutoCategory
    }

    Load-CustomCategoryGrid
    Update-CategoryCheckboxes
    Draw-Preview
    Update-StatusBar
})

function Get-ArrangementPlan {
    $plan = [System.Collections.ArrayList]::new()
    $spacingMap = @{ 0 = 75; 1 = 90; 2 = 110; 3 = 130; 4 = 150 }
    $marginMap = @{ 0 = 20; 1 = 40; 2 = 60; 3 = 80; 4 = 120 }
    $catGapMap = @{ 0 = 0; 1 = 30; 2 = 60; 3 = 100; 4 = 150 }

    $spacing = $spacingMap[$spacingCombo.SelectedIndex]
    $margin = $marginMap[$marginCombo.SelectedIndex]
    $catGap = $catGapMap[$catGapCombo.SelectedIndex]

    $screenW = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Width
    $screenH = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Height

    $layoutMode = $layoutCombo.SelectedIndex

    $selectedCats = @()
    foreach ($catName in $catCheckboxes.Keys) {
        if ($catCheckboxes[$catName].Checked) {
            $selectedCats += $catName
        }
    }

    $spacingX = $spacing
    $spacingY = [int]($spacingX * 1.35)

    $sortMode = $sortCombo.SelectedIndex

    function Sort-CatItems {
        param ($Items)
        if ($sortMode -eq 1) {
            return @($Items | Sort-Object { $_.DisplayName })
        } elseif ($sortMode -eq 2) {
            return @($Items | Sort-Object { $_.DisplayName } -Descending)
        }
        return $Items
    }

    if ($layoutMode -eq 2) {
        $availableW = $screenW - 2 * $margin
        $availableH = $screenH - 2 * $margin
        $catCount = $selectedCats.Count
        if ($catCount -eq 0) { return $plan }

        $catInfos = @()
        foreach ($catName in $selectedCats) {
            $catItems = @($script:allItems | Where-Object { $_.Category -eq $catName })
            if ($catItems.Count -eq 0) { continue }
            $catItems = Sort-CatItems $catItems
            $catInfos += [PSCustomObject]@{
                Name  = $catName
                Items = $catItems
                Count = $catItems.Count
            }
        }

        $catCount = $catInfos.Count
        if ($catCount -eq 0) { return $plan }

        $cols = [Math]::Max(1, [Math]::Ceiling([Math]::Sqrt($catCount * $availableW / $availableH)))
        $rows = [Math]::Max(1, [Math]::Ceiling($catCount / $cols))

        $bestRows = $rows
        $bestCols = $cols
        $bestOverflow = [int]::MaxValue

        for ($tryRows = $rows; $tryRows -le [Math]::Min($catCount, 6); $tryRows++) {
            $tryCols = [Math]::Max(1, [Math]::Ceiling($catCount / $tryRows))
            $tryCellH = [int](($availableH - ($tryRows - 1) * $catGap) / $tryRows)
            $tryItemsPerCol = [Math]::Max(1, [int]($tryCellH / $spacingY))

            $tryColMinWidths = @()
            for ($c = 0; $c -lt $tryCols; $c++) {
                $maxNeededW = $spacingX
                for ($r = 0; $r -lt $tryRows; $r++) {
                    $idx = $r * $tryCols + $c
                    if ($idx -lt $catCount) {
                        $neededCols = [Math]::Ceiling($catInfos[$idx].Count / $tryItemsPerCol)
                        $neededW = $neededCols * $spacingX
                        $maxNeededW = [Math]::Max($maxNeededW, $neededW)
                    }
                }
                $tryColMinWidths += $maxNeededW
            }

            $tryTotalMinW = ($tryColMinWidths | Measure-Object -Sum).Sum + ($tryCols - 1) * $catGap

            if ($tryTotalMinW -le $availableW) {
                $tryColWidths = @($tryColMinWidths)
            } else {
                $tryColWidths = @()
                $totalMin = ($tryColMinWidths | Measure-Object -Sum).Sum
                for ($c = 0; $c -lt $tryCols; $c++) {
                    $ratio = if ($totalMin -gt 0) { $tryColMinWidths[$c] / $totalMin } else { 1.0 / $tryCols }
                    $tryColWidths += [Math]::Max($spacingX, [int](($availableW - ($tryCols - 1) * $catGap) * $ratio))
                }
            }

            $tryOverflow = 0
            for ($catIdx2 = 0; $catIdx2 -lt $catCount; $catIdx2++) {
                $c2 = $catIdx2 % $tryCols
                $r2 = [Math]::Floor($catIdx2 / $tryCols)
                $cW = $tryColWidths[$c2]
                $cH = $tryCellH
                $cap = [Math]::Max(1, [int]($cH / $spacingY)) * [Math]::Max(1, [int]($cW / $spacingX))
                if ($catInfos[$catIdx2].Count -gt $cap) { $tryOverflow++ }
            }

            if ($tryOverflow -lt $bestOverflow -or ($tryOverflow -eq $bestOverflow -and $tryTotalMinW -le $availableW)) {
                $bestOverflow = $tryOverflow
                $bestRows = $tryRows
                $bestCols = $tryCols
                if ($tryOverflow -eq 0 -and $tryTotalMinW -le $availableW) { break }
            }
        }

        $rows = $bestRows
        $cols = $bestCols

        $cellH = [int](($availableH - ($rows - 1) * $catGap) / $rows)
        $itemsPerCol = [Math]::Max(1, [int]($cellH / $spacingY))

        $colMinWidths = @()
        for ($c = 0; $c -lt $cols; $c++) {
            $maxNeededW = $spacingX
            for ($r = 0; $r -lt $rows; $r++) {
                $idx = $r * $cols + $c
                if ($idx -lt $catCount) {
                    $neededCols = [Math]::Ceiling($catInfos[$idx].Count / $itemsPerCol)
                    $neededW = $neededCols * $spacingX
                    $maxNeededW = [Math]::Max($maxNeededW, $neededW)
                }
            }
            $colMinWidths += $maxNeededW
        }

        $totalMinW = ($colMinWidths | Measure-Object -Sum).Sum + ($cols - 1) * $catGap

        if ($totalMinW -le $availableW) {
            $colWidths = @($colMinWidths)
        } else {
            $colWidths = @()
            $totalMin = ($colMinWidths | Measure-Object -Sum).Sum
            for ($c = 0; $c -lt $cols; $c++) {
                $ratio = if ($totalMin -gt 0) { $colMinWidths[$c] / $totalMin } else { 1.0 / $cols }
                $colWidths += [Math]::Max($spacingX, [int](($availableW - ($cols - 1) * $catGap) * $ratio))
            }
        }

        $rowHeights = @()
        for ($r = 0; $r -lt $rows; $r++) {
            $rowHeights += $cellH
        }

        $colXPositions = @()
        $x = $margin
        for ($c = 0; $c -lt $cols; $c++) {
            $colXPositions += $x
            $x += $colWidths[$c] + $catGap
        }

        $rowYPositions = @()
        $y = $margin
        for ($r = 0; $r -lt $rows; $r++) {
            $rowYPositions += $y
            $y += $rowHeights[$r] + $catGap
        }

        for ($catIdx = 0; $catIdx -lt $catCount; $catIdx++) {
            $catInfo = $catInfos[$catIdx]
            $col = $catIdx % $cols
            $row = [Math]::Floor($catIdx / $cols)

            $cellStartX = $colXPositions[$col]
            $cellStartY = $rowYPositions[$row]
            $curCellW = $colWidths[$col]
            $curCellH = $rowHeights[$row]

            $catOffsetX = 0
            $catOffsetY = 0
            if ($script:categoryOffsets.ContainsKey($catInfo.Name)) {
                $catOffsetX = $script:categoryOffsets[$catInfo.Name].X
                $catOffsetY = $script:categoryOffsets[$catInfo.Name].Y
            }

            $curX = $cellStartX
            $curY = $cellStartY
            foreach ($item in $catInfo.Items) {
                if ($curY + $spacingY -gt $cellStartY + $curCellH) {
                    $curY = $cellStartY
                    $curX += $spacingX
                }
                if ($curX + $spacingX -gt $cellStartX + $curCellW) {
                    $curX = $cellStartX
                    $curY += $spacingY
                }
                $plan.Add([PSCustomObject]@{
                    Name        = $item.Name
                    DisplayName = $item.DisplayName
                    Category    = $catInfo.Name
                    X           = $curX + $catOffsetX
                    Y           = $curY + $catOffsetY
                    CellX       = $cellStartX
                    CellY       = $cellStartY
                    CellW       = $curCellW
                    CellH       = $curCellH
                }) | Out-Null
                $curY += $spacingY
            }
        }
        return $plan
    }

    if ($layoutMode -eq 3) {
        $catInfos = @()
        foreach ($catName in $selectedCats) {
            $catItems = @($script:allItems | Where-Object { $_.Category -eq $catName })
            if ($catItems.Count -eq 0) { continue }
            $catItems = Sort-CatItems $catItems
            $itemsPerRow = [Math]::Max(1, [int](($screenW - 2 * $margin) / $spacingX))
            $itemRows = [Math]::Ceiling($catItems.Count / $itemsPerRow)
            $catW = [Math]::Min($catItems.Count, $itemsPerRow) * $spacingX
            $catH = $itemRows * $spacingY
            $catInfos += [PSCustomObject]@{
                Name      = $catName
                Items     = $catItems
                Width     = $catW
                Height    = $catH
                ItemRows  = $itemRows
                ItemsPerRow = $itemsPerRow
            }
        }

        $curX = $margin
        $curY = $margin
        $rowMaxH = 0
        foreach ($catInfo in $catInfos) {
            if ($curX + $catInfo.Width -gt $screenW - $margin) {
                $curX = $margin
                $curY += $rowMaxH + $catGap
                $rowMaxH = 0
            }

            $catOffsetX = 0
            $catOffsetY = 0
            if ($script:categoryOffsets.ContainsKey($catInfo.Name)) {
                $catOffsetX = $script:categoryOffsets[$catInfo.Name].X
                $catOffsetY = $script:categoryOffsets[$catInfo.Name].Y
            }

            $itemX = $curX
            $itemY = $curY
            foreach ($item in $catInfo.Items) {
                if ($itemX + $spacingX -gt $curX + $catInfo.Width) {
                    $itemX = $curX
                    $itemY += $spacingY
                }
                $plan.Add([PSCustomObject]@{
                    Name        = $item.Name
                    DisplayName = $item.DisplayName
                    Category    = $catInfo.Name
                    X           = $itemX + $catOffsetX
                    Y           = $itemY + $catOffsetY
                    CellX       = $curX
                    CellY       = $curY
                    CellW       = $catInfo.Width
                    CellH       = $catInfo.Height
                }) | Out-Null
                $itemX += $spacingX
            }

            $rowMaxH = [Math]::Max($rowMaxH, $catInfo.Height)
            $curX += $catInfo.Width + $catGap
        }
        return $plan
    }

    $isByColumn = $layoutMode -eq 0

    $colX = $margin
    $rowY = $margin

    foreach ($catName in $selectedCats) {
        $catItems = @($script:allItems | Where-Object { $_.Category -eq $catName })
        if ($catItems.Count -eq 0) { continue }
        $catItems = Sort-CatItems $catItems

        $catOffsetX = 0
        $catOffsetY = 0
        if ($script:categoryOffsets.ContainsKey($catName)) {
            $catOffsetX = $script:categoryOffsets[$catName].X
            $catOffsetY = $script:categoryOffsets[$catName].Y
        }

        if ($isByColumn) {
            $curX = $colX
            $curY = $rowY
            foreach ($item in $catItems) {
                if ($curY + $spacingY -gt $screenH - $margin) {
                    $curY = $margin
                    $curX += $spacingX
                }
                $plan.Add([PSCustomObject]@{
                    Name        = $item.Name
                    DisplayName = $item.DisplayName
                    Category    = $catName
                    X           = $curX + $catOffsetX
                    Y           = $curY + $catOffsetY
                }) | Out-Null
                $curY += $spacingY
            }
            $colX = $curX + $spacingX
            $rowY = $margin
            if ($catItems.Count -gt 0) {
                $colX += $catGap
            }
        } else {
            $curX = $colX
            $curY = $rowY
            foreach ($item in $catItems) {
                if ($curX + $spacingX -gt $screenW - $margin) {
                    $curX = $margin
                    $curY += $spacingY
                }
                $plan.Add([PSCustomObject]@{
                    Name        = $item.Name
                    DisplayName = $item.DisplayName
                    Category    = $catName
                    X           = $curX + $catOffsetX
                    Y           = $curY + $catOffsetY
                }) | Out-Null
                $curX += $spacingX
            }
            $rowY = $curY + $spacingY
            $colX = $margin
            if ($catItems.Count -gt 0) {
                $rowY += $catGap
            }
        }
    }
    return $plan
}

function Draw-Preview {
    $plan = Get-ArrangementPlan
    if ($plan.Count -eq 0) {
        $previewCanvas.Image = $null
        $previewInfoLabel.Text = '  无图标可预览'
        return
    }

    $w = $previewCanvas.Width
    $h = $previewCanvas.Height
    if ($w -lt 10 -or $h -lt 10) { return }

    $oldImage = $previewCanvas.Image
    $bmp = New-Object System.Drawing.Bitmap($w, $h)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $g.TextRenderingHint = 'AntiAlias'
    $g.Clear([System.Drawing.Color]::White)

    $screenW = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Width
    $screenH = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Height

    $scaleX = [double]$previewCanvas.Width / [double]$screenW
    $scaleY = [double]$previewCanvas.Height / [double]$screenH
    $scale = [Math]::Min($scaleX, $scaleY) * 0.95
    $offsetX = ($previewCanvas.Width - $screenW * $scale) / 2
    $offsetY = ($previewCanvas.Height - $screenH * $scale) / 2

    $screenPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(200, 200, 220), 1)
    $g.DrawRectangle($screenPen, [float]($offsetX), [float]($offsetY), [float]($screenW * $scale), [float]($screenH * $scale))
    $screenPen.Dispose()

    $script:categoryBounds.Clear()
    $grouped = $plan | Group-Object -Property Category
    $layoutMode = $layoutCombo.SelectedIndex
    $isZoneLayout = ($layoutMode -eq 2 -or $layoutMode -eq 3)

    $catFont = New-Object System.Drawing.Font('Microsoft YaHei UI', 8, [System.Drawing.FontStyle]::Bold)

    foreach ($grp in $grouped) {
        $color = [System.Drawing.Color]::FromArgb(200, 200, 200)
        if ($script:categoryColors.ContainsKey($grp.Name)) {
            $color = $script:categoryColors[$grp.Name]
        }

        if ($isZoneLayout -and $grp.Group[0].PSObject.Properties['CellX']) {
            $cellX = ($grp.Group | Measure-Object -Property CellX -Minimum).Minimum
            $cellY = ($grp.Group | Measure-Object -Property CellY -Minimum).Minimum
            $cellW = ($grp.Group[0]).CellW
            $cellH = ($grp.Group[0]).CellH

            $rectX = [float]($offsetX + $cellX * $scale)
            $rectY = [float]($offsetY + $cellY * $scale)
            $rectW = [float]($cellW * $scale)
            $rectH = [float]($cellH * $scale)

            $script:categoryBounds[$grp.Name] = New-Object System.Drawing.RectangleF($rectX, $rectY, $rectW, $rectH)

            $fillBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(35, $color.R, $color.G, $color.B))
            $g.FillRectangle($fillBrush, $rectX, $rectY, $rectW, $rectH)
            $fillBrush.Dispose()

            $borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(200, $color.R, $color.G, $color.B), 2)
            $borderPen.DashStyle = [System.Drawing.Drawing2D]::DashStyle.Solid
            $g.DrawRectangle($borderPen, $rectX, $rectY, $rectW, $rectH)
            $borderPen.Dispose()

            $headerH = [float](14 * $scale + 4)
            $headerBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(60, $color.R, $color.G, $color.B))
            $g.FillRectangle($headerBrush, $rectX, $rectY, $rectW, $headerH)
            $headerBrush.Dispose()

            $fontBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
            $g.DrawString("$($grp.Name) ($($grp.Count))", $catFont, $fontBrush, $rectX + 4, $rectY + 1)
            $fontBrush.Dispose()
        } else {
            $minX = ($grp.Group | Measure-Object -Property X -Minimum).Minimum
            $minY = ($grp.Group | Measure-Object -Property Y -Minimum).Minimum
            $maxX = ($grp.Group | Measure-Object -Property X -Maximum).Maximum + 70
            $maxY = ($grp.Group | Measure-Object -Property Y -Maximum).Maximum + 70

            $rectX = [float]($offsetX + $minX * $scale)
            $rectY = [float]($offsetY + $minY * $scale)
            $rectW = [float](($maxX - $minX) * $scale)
            $rectH = [float](($maxY - $minY) * $scale)

            $script:categoryBounds[$grp.Name] = New-Object System.Drawing.RectangleF($rectX, $rectY, $rectW, $rectH)

            $fillBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(50, $color.R, $color.G, $color.B))
            $g.FillRectangle($fillBrush, $rectX, $rectY, $rectW, $rectH)
            $fillBrush.Dispose()

            $borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(180, $color.R, $color.G, $color.B), 1.5)
            $g.DrawRectangle($borderPen, $rectX, $rectY, $rectW, $rectH)
            $borderPen.Dispose()

            $fontBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(60, 60, 80))
            $g.DrawString("$($grp.Name) ($($grp.Count))", $catFont, $fontBrush, $rectX + 3, $rectY + 1)
            $fontBrush.Dispose()
        }

        $iconBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(180, $color.R, $color.G, $color.B))
        foreach ($item in $grp.Group) {
            $ix = [float]($offsetX + $item.X * $scale)
            $iy = [float]($offsetY + $item.Y * $scale)
            $iconSize = [float](5 * $scale + 2)
            $g.FillRectangle($iconBrush, $ix, $iy, $iconSize, $iconSize)
        }
        $iconBrush.Dispose()
    }

    $catFont.Dispose()
    $g.Dispose()

    $previewCanvas.Image = $bmp
    if ($oldImage) { $oldImage.Dispose() }

    $selectedCats = @()
    foreach ($catName in $catCheckboxes.Keys) {
        if ($catCheckboxes[$catName].Checked) { $selectedCats += $catName }
    }
    $layoutNames = @('按列排列', '按行排列', '网格区域', '自由区域')
    $layoutName = if ($layoutMode -lt $layoutNames.Count) { $layoutNames[$layoutMode] } else { '自定义' }
    $previewInfoLabel.Text = "  预览: $($plan.Count) 个图标 / $($selectedCats.Count) 个分类 | 布局: $layoutName | 拖拽分类区域可调整偏移"
}

$previewCanvas.Add_MouseDown({
    if ($_.Button -eq 'Left') {
        foreach ($cat in $script:categoryBounds.Keys) {
            $rect = $script:categoryBounds[$cat]
            if ($_.X -ge $rect.X -and $_.X -le ($rect.X + $rect.Width) -and $_.Y -ge $rect.Y -and $_.Y -le ($rect.Y + $rect.Height)) {
                $script:isDragging = $true
                $script:dragCategory = $cat
                $script:dragStartX = $_.X
                $script:dragStartY = $_.Y
                if (-not $script:categoryOffsets.ContainsKey($cat)) {
                    $script:categoryOffsets[$cat] = @{ X = 0; Y = 0 }
                }
                $script:dragStartOffsetX = $script:categoryOffsets[$cat].X
                $script:dragStartOffsetY = $script:categoryOffsets[$cat].Y
                $previewCanvas.Cursor = 'SizeAll'
                break
            }
        }
    }
})

$previewCanvas.Add_MouseMove({
    if ($script:isDragging -and $script:dragCategory) {
        $dx = $_.X - $script:dragStartX
        $dy = $_.Y - $script:dragStartY

        $screenW = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Width
        $screenH = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea.Height
        $scaleX = [double]$previewCanvas.Width / [double]$screenW
        $scaleY = [double]$previewCanvas.Height / [double]$screenH
        $scale = [Math]::Min($scaleX, $scaleY) * 0.95

        $realDx = [int]($dx / $scale)
        $realDy = [int]($dy / $scale)

        $script:categoryOffsets[$script:dragCategory].X = $script:dragStartOffsetX + $realDx
        $script:categoryOffsets[$script:dragCategory].Y = $script:dragStartOffsetY + $realDy

        Draw-Preview
    } else {
        $hover = $false
        foreach ($cat in $script:categoryBounds.Keys) {
            $rect = $script:categoryBounds[$cat]
            if ($_.X -ge $rect.X -and $_.X -le ($rect.X + $rect.Width) -and $_.Y -ge $rect.Y -and $_.Y -le ($rect.Y + $rect.Height)) {
                $hover = $true
                break
            }
        }
        if ($hover) { $previewCanvas.Cursor = 'Hand' } else { $previewCanvas.Cursor = 'Default' }
    }
})

$previewCanvas.Add_MouseUp({
    if ($_.Button -eq 'Left') {
        $script:isDragging = $false
        $script:dragCategory = $null
        $previewCanvas.Cursor = 'Default'
    }
})

$layoutCombo.Add_SelectedIndexChanged({ $script:categoryOffsets.Clear(); Draw-Preview })
$spacingCombo.Add_SelectedIndexChanged({ $script:categoryOffsets.Clear(); Draw-Preview })
$marginCombo.Add_SelectedIndexChanged({ $script:categoryOffsets.Clear(); Draw-Preview })
$catGapCombo.Add_SelectedIndexChanged({ $script:categoryOffsets.Clear(); Draw-Preview })
$sortCombo.Add_SelectedIndexChanged({ Draw-Preview })

$selectAllBtn.Add_Click({
    foreach ($catName in $catCheckboxes.Keys) {
        $catCheckboxes[$catName].Checked = $true
    }
})

$deselectAllBtn.Add_Click({
    foreach ($catName in $catCheckboxes.Keys) {
        $catCheckboxes[$catName].Checked = $false
    }
})

$refreshBtn.Add_Click({
    Collect-DesktopIcons | Out-Null
    Update-CategoryCheckboxes
    $script:categoryOffsets.Clear()
    Draw-Preview
    Update-StatusBar
})

$arrangeBtn.Add_Click({
    $hwndListView = [DesktopIconHelperV3]::GetDesktopListViewHandle()
    if ($hwndListView -eq [IntPtr]::Zero) {
        [System.Windows.Forms.MessageBox]::Show('无法获取桌面图标列表句柄，请确保桌面使用标准图标视图', '错误', 'OK', 'Error')
        return
    }

    $iconCount = [DesktopIconHelperV3]::GetIconCount($hwndListView)

    $iconNames = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $iconCount; $i++) {
        $text = [DesktopIconHelperV3]::GetIconText($hwndListView, $i)
        $iconNames.Add($text) | Out-Null
    }

    $beforePositions = @{}
    for ($i = 0; $i -lt $iconCount; $i++) {
        $pos = [DesktopIconHelperV3]::GetIconPosition($hwndListView, $i)
        if ($pos -ne $null) {
            $beforePositions[$iconNames[$i]] = @{ X = $pos[0]; Y = $pos[1] }
        }
    }

    $plan = Get-ArrangementPlan
    if ($plan.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('没有需要排列的图标', '提示', 'OK', 'Information')
        return
    }

    $result = [System.Windows.Forms.MessageBox]::Show(
        "将排列 $($plan.Count) 个桌面图标到对应分类区域。`n`n检测到桌面共 $iconCount 个图标。`n`n注意: 请确保桌面图标视图设置为「大图标」，且关闭了「自动排列图标」。`n`n排列后可通过「撤销上次排列」恢复原位置。`n`n继续吗？",
        '确认排列',
        'YesNo',
        'Question'
    )
    if ($result -ne 'Yes') { return }

    $successCount = 0
    $notFoundCount = 0
    $notFoundNames = [System.Collections.ArrayList]::new()

    $usedIndices = @{}

    foreach ($planItem in $plan) {
        $planDisplayName = $planItem.DisplayName
        $planDisplayNameLower = $planDisplayName.ToLower()
        $found = $false

        for ($i = 0; $i -lt $iconCount; $i++) {
            if ($usedIndices.ContainsKey($i)) { continue }

            $iconText = $iconNames[$i]
            $iconTextLower = $iconText.ToLower()

            if ($iconTextLower -eq $planDisplayNameLower) {
                [DesktopIconHelperV3]::SetIconPosition($hwndListView, $i, $planItem.X, $planItem.Y) | Out-Null
                $successCount++
                $usedIndices[$i] = $true
                $found = $true
                break
            }
        }

        if (-not $found) {
            $notFoundCount++
            $notFoundNames.Add($planDisplayName) | Out-Null
        }
    }

    if ($beforePositions.Count -gt 0) {
        $script:lastPositions = $beforePositions
        $undoBtn.Enabled = $true
        $posOut = @{}
        foreach ($key in $beforePositions.Keys) {
            $posOut[$key] = $beforePositions[$key]
        }
        $posOut | ConvertTo-Json -Depth 3 | Set-Content $lastPositionsPath -Encoding UTF8
    }

    $msg = "排列完成！`n成功排列: $successCount 个"
    if ($notFoundCount -gt 0) {
        $msg += "`n未找到: $notFoundCount 个"
        if ($notFoundNames.Count -le 5) {
            $msg += "`n  - " + ($notFoundNames -join "`n  - ")
        }
    }
    [System.Windows.Forms.MessageBox]::Show($msg, '排列结果', 'OK', 'Information')
    Update-StatusBar
})

$undoBtn.Add_Click({
    if (-not $script:lastPositions -or $script:lastPositions.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('没有可撤销的排列记录', '提示', 'OK', 'Information')
        return
    }

    $hwndListView = [DesktopIconHelperV3]::GetDesktopListViewHandle()
    if ($hwndListView -eq [IntPtr]::Zero) {
        [System.Windows.Forms.MessageBox]::Show('无法获取桌面图标列表句柄', '错误', 'OK', 'Error')
        return
    }

    $result = [System.Windows.Forms.MessageBox]::Show(
        "将恢复 $($script:lastPositions.Count) 个图标到排列前的位置。`n`n继续吗？",
        '确认撤销',
        'YesNo',
        'Question'
    )
    if ($result -ne 'Yes') { return }

    $iconCount = [DesktopIconHelperV3]::GetIconCount($hwndListView)
    $iconNames = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $iconCount; $i++) {
        $iconNames.Add([DesktopIconHelperV3]::GetIconText($hwndListView, $i)) | Out-Null
    }

    $successCount = 0
    $usedIndices = @{}

    foreach ($iconName in $script:lastPositions.Keys) {
        $pos = $script:lastPositions[$iconName]
        $lowerName = $iconName.ToLower()

        for ($i = 0; $i -lt $iconCount; $i++) {
            if ($usedIndices.ContainsKey($i)) { continue }
            if ($iconNames[$i].ToLower() -eq $lowerName) {
                [DesktopIconHelperV3]::SetIconPosition($hwndListView, $i, $pos.X, $pos.Y) | Out-Null
                $successCount++
                $usedIndices[$i] = $true
                break
            }
        }
    }

    $script:lastPositions = $null
    $undoBtn.Enabled = $false
    if (Test-Path $lastPositionsPath) { Remove-Item $lastPositionsPath -Force }

    [System.Windows.Forms.MessageBox]::Show("撤销完成！`n恢复位置: $successCount 个", '撤销结果', 'OK', 'Information')
    Update-StatusBar
})

$resetBtn.Add_Click({
    $script:categoryOffsets.Clear()
    Draw-Preview
})

function Load-RestoreItems {
    $restoreCheckList.Items.Clear()
    $script:restoreItems = [System.Collections.ArrayList]::new()

    foreach ($cat in $script:categoryRules.Keys) {
        $catPath = Join-Path $desktopPath $cat
        if (Test-Path $catPath) {
            $files = Get-ChildItem $catPath -File
            foreach ($f in $files) {
                $script:restoreItems.Add([PSCustomObject]@{
                    Name = $f.Name
                    SourcePath = $f.FullName
                    FolderPath = $catPath
                }) | Out-Null
                $restoreCheckList.Items.Add("$($f.Name) (来自 $cat)") | Out-Null
            }
        }
    }

    $otherPath = Join-Path $desktopPath '其他'
    if (Test-Path $otherPath) {
        $files = Get-ChildItem $otherPath -File
        foreach ($f in $files) {
            $script:restoreItems.Add([PSCustomObject]@{
                Name = $f.Name
                SourcePath = $f.FullName
                FolderPath = $otherPath
            }) | Out-Null
            $restoreCheckList.Items.Add("$($f.Name) (来自 其他)") | Out-Null
        }
    }

    $folderPath = Join-Path $desktopPath '文件夹'
    if (Test-Path $folderPath) {
        $files = Get-ChildItem $folderPath -File
        foreach ($f in $files) {
            $script:restoreItems.Add([PSCustomObject]@{
                Name = $f.Name
                SourcePath = $f.FullName
                FolderPath = $folderPath
            }) | Out-Null
            $restoreCheckList.Items.Add("$($f.Name) (来自 文件夹)") | Out-Null
        }
    }
}

$restoreSelectAllBtn.Add_Click({
    for ($i = 0; $i -lt $restoreCheckList.Items.Count; $i++) {
        $restoreCheckList.SetItemChecked($i, $true)
    }
})

$restoreDeselectBtn.Add_Click({
    for ($i = 0; $i -lt $restoreCheckList.Items.Count; $i++) {
        $restoreCheckList.SetItemChecked($i, $false)
    }
})

$restoreBtn.Add_Click({
    $selectedItems = [System.Collections.ArrayList]::new()
    for ($i = 0; $i -lt $restoreCheckList.Items.Count; $i++) {
        if ($restoreCheckList.GetItemChecked($i)) {
            $selectedItems.Add($script:restoreItems[$i]) | Out-Null
        }
    }

    if ($selectedItems.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('请先勾选要恢复的项目', '提示', 'OK', 'Information')
        return
    }

    $result = [System.Windows.Forms.MessageBox]::Show(
        "将 $($selectedItems.Count) 个图标文件恢复到桌面根目录。`n`n继续吗？",
        '确认恢复',
        'YesNo',
        'Question'
    )
    if ($result -ne 'Yes') { return }

    $successCount = 0
    $errorCount = 0

    foreach ($item in $selectedItems) {
        try {
            $destPath = Join-Path $desktopPath $item.Name
            if (Test-Path $destPath) {
                $baseName = [System.IO.Path]::GetFileNameWithoutExtension($item.Name)
                $ext = [System.IO.Path]::GetExtension($item.Name)
                $counter = 1
                while (Test-Path $destPath) {
                    $destPath = Join-Path $desktopPath "$baseName ($counter)$ext"
                    $counter++
                }
            }
            Move-Item -Path $item.SourcePath -Destination $destPath -Force
            $successCount++
        } catch {
            $errorCount++
        }
    }

    [System.Windows.Forms.MessageBox]::Show("恢复完成！`n成功: $successCount 个`n失败: $errorCount 个", '恢复结果', 'OK', 'Information')
    Load-RestoreItems
})

$tabControl.Add_SelectedIndexChanged({
    if ($tabControl.SelectedIndex -eq 1) {
        Load-RestoreItems
    }
    if ($tabControl.SelectedIndex -eq 2) {
        Load-CustomCategoryGrid
    }
})

$form.Add_FormClosing({
    $unchecked = @()
    foreach ($catName in $catCheckboxes.Keys) {
        if (-not $catCheckboxes[$catName].Checked) { $unchecked += $catName }
    }

    $outConfig = @{
        LayoutIndex = $layoutCombo.SelectedIndex
        SpacingIndex = $spacingCombo.SelectedIndex
        MarginIndex = $marginCombo.SelectedIndex
        CatGapIndex = $catGapCombo.SelectedIndex
        SortIndex = $sortCombo.SelectedIndex
        CategoryOffsets = $script:categoryOffsets
        UncheckedCats = $unchecked
    }
    $outConfig | ConvertTo-Json -Depth 3 | Set-Content $configPath -Encoding UTF8
})

$form.Add_Shown({ Draw-Preview; Update-StatusBar })

[void]$form.ShowDialog()
