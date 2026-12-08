# 妨害ゲーム 共通中継プログラム
# Stream to Earn の「HTTP」プリセットから届いたギフトを、このプロジェクトのすべてのゲーム（HTMLファイル）に伝えます。
# ゲームを変えても起動しなおす必要はありません。ゲーム画面がアクティブでなくてもギフトが届きます。
# 一覧にないIDも、そのままゲームに伝えます（新しいゲームを足しても、このファイルを直さなくても動きます）。
# 使い方：gift_relay.bat をダブルクリック → このウィンドウを開いたまま配信する
# ゲームの WIN が増減したら、Stream to Earn の勝利ウィジェットのホットキー（勝ち Alt+= ／ 負け Alt+-）を押します（/s2e/win・/s2e/lose）。

$Port = 8787
$Gifts = @(
  # プリンの夜徘徊
  @('1','妨害','敵がふってくる','プリンの夜徘徊'), @('2','妨害','敵の大群','プリンの夜徘徊'), @('3','妨害','鉄球の雨','プリンの夜徘徊'), @('4','妨害','左右反転','プリンの夜徘徊'), @('5','妨害','ジャンプ弱体','プリンの夜徘徊'), @('6','妨害','鈍足','プリンの夜徘徊'), @('7','妨害','画面ゆれ','プリンの夜徘徊'), @('8','妨害','暗闇','プリンの夜徘徊'), @('9','妨害','スタートに戻す','プリンの夜徘徊'), @('0','妨害','強制終了','プリンの夜徘徊'), @('collapse','妨害','地面が全部落ちる','プリンの夜徘徊'), @('boss','妨害','ボス出現','プリンの夜徘徊'), @('warp','救済','ゴール前ワープ','プリンの夜徘徊'), @('ramen','救済','ラーメンパワー','プリンの夜徘徊'), @('star','救済','無敵','プリンの夜徘徊'), @('winplus','救済','WINプラス','プリンの夜徘徊'), @('giant','救済','巨大化','プリンの夜徘徊'), @('wipe','救済','敵全滅','プリンの夜徘徊'), @('bike','救済','バイク','プリンの夜徘徊'), @('heli','救済','ヘリコプター','プリンの夜徘徊'),
  # みんなのつみきタワー
  @('name','妨害','なまえブロック','みんなのつみきタワー'), @('big','妨害','でっかブロック','みんなのつみきタワー'), @('ice','妨害','つるつる氷','みんなのつみきタワー'), @('ball','妨害','まんまるボール','みんなのつみきタワー'), @('jelly','妨害','ぷるぷるゼリー','みんなのつみきタワー'), @('bomb','妨害','ばくだんブロック','みんなのつみきタワー'), @('wind','妨害','突風','みんなのつみきタワー'), @('quake','妨害','地震','みんなのつみきタワー'), @('iron','妨害','鉄球おとし','みんなのつみきタワー'), @('flip','妨害','左右反転','みんなのつみきタワー'), @('glue','救済','ボンドで固める','みんなのつみきタワー'), @('net','救済','セーフティネット','みんなのつみきタワー'), @('slow','救済','スローモーション','みんなのつみきタワー'), @('small','救済','ちびブロック','みんなのつみきタワー'), @('winplus','救済','WINプラス','みんなのつみきタワー'),
  # みんなのレンガくずし
  @('row','妨害','レンガ+1列','みんなのレンガくずし'), @('hard','妨害','名前つき固いレンガ','みんなのレンガくずし'), @('short','妨害','はじき板ちぢむ','みんなのレンガくずし'), @('fast','妨害','玉が速くなる','みんなのレンガくずし'), @('wind','妨害','横風','みんなのレンガくずし'), @('blink','妨害','玉が点滅','みんなのレンガくずし'), @('flip','妨害','左右反転','みんなのレンガくずし'), @('mover','妨害','動くおじゃまレンガ','みんなのレンガくずし'), @('long','救済','はじき板のびる','みんなのレンガくずし'), @('multi','救済','玉が3つに','みんなのレンガくずし'), @('barrier','救済','バリア','みんなのレンガくずし'), @('pierce','救済','突き抜ける玉','みんなのレンガくずし'), @('slow','救済','スロー','みんなのレンガくずし'), @('clearrow','救済','1列消す','みんなのレンガくずし'), @('winplus','救済','WINプラス','みんなのレンガくずし'),
  # ギフト雀荘 ふたり打ち
  @('possess','妨害','CPUに乗り移る','ギフト雀荘 ふたり打ち'), @('cpudouble','妨害','CPUが2回ツモる','ギフト雀荘 ふたり打ち'), @('cpulucky','妨害','CPUの有効牌ツモ','ギフト雀荘 ふたり打ち'), @('cpugood','妨害','CPUの手が良くなる','ギフト雀荘 ふたり打ち'), @('see','妨害','当たり牌が透ける','ギフト雀荘 ふたり打ち'), @('shuffle','妨害','手牌シャッフル','ギフト雀荘 ふたり打ち'), @('blind','妨害','目かくし','ギフト雀荘 ふたり打ち'), @('timer','妨害','時間制限','ギフト雀荘 ふたり打ち'), @('force','妨害','強制ツモ切り','ギフト雀荘 ふたり打ち'), @('redeal','救済','配牌やり直し','ギフト雀荘 ふたり打ち'), @('lucky','救済','有効牌ツモ','ギフト雀荘 ふたり打ち'), @('peek','救済','のぞき見','ギフト雀荘 ふたり打ち'), @('skip','救済','CPUお休み','ギフト雀荘 ふたり打ち'), @('trade','救済','牌交換券','ギフト雀荘 ふたり打ち'), @('exorcise','救済','おはらい','ギフト雀荘 ふたり打ち'), @('heal','救済','お小づかい','ギフト雀荘 ふたり打ち'), @('winplus','救済','WINプラス','ギフト雀荘 ふたり打ち'), @('intrude_normal','妨害','乱入（普通）','ギフト雀荘 ふたり打ち'), @('intrude_strong','妨害','乱入（強）','ギフト雀荘 ふたり打ち'), @('intrude_weak','救済','乱入（弱）','ギフト雀荘 ふたり打ち'),
  # みんなの空のぼり
  @('poke','妨害','つつき鳥','みんなの空のぼり'), @('gust','妨害','突風','みんなの空のぼり'), @('bees','妨害','ハチの群れ','みんなの空のぼり'), @('punch','妨害','巨大パンチ','みんなの空のぼり'), @('meteor','妨害','いん石','みんなの空のぼり'), @('dragon','妨害','雲の竜','みんなの空のぼり'), @('tostart','妨害','スタートへ戻す','みんなの空のぼり'), @('minus5','妨害','-5WIN','みんなの空のぼり'), @('minus15','妨害','-15WIN','みんなの空のぼり'), @('boost','救済','ジャンプ台','みんなの空のぼり'), @('rocket','救済','ロケット','みんなの空のぼり'), @('barrier','救済','バリア','みんなの空のぼり'), @('cushion','救済','クッション雲','みんなの空のぼり'), @('togoal','救済','てっぺんへテレポート','みんなの空のぼり'), @('plus5','救済','+5WIN','みんなの空のぼり'), @('plus15','救済','+15WIN','みんなの空のぼり'),
  # プリンの大空ダッシュ（仮）
  @('enemy','妨害','敵機','プリンの大空ダッシュ（仮）'), @('squad','妨害','敵の編隊','プリンの大空ダッシュ（仮）'), @('ace','妨害','エース機','プリンの大空ダッシュ（仮）'), @('missile','妨害','追尾ミサイル','プリンの大空ダッシュ（仮）'), @('rocks','妨害','いん石群','プリンの大空ダッシュ（仮）'), @('turb','妨害','乱気流','プリンの大空ダッシュ（仮）'), @('flip','妨害','操作反転','プリンの大空ダッシュ（仮）'), @('fog','妨害','霧','プリンの大空ダッシュ（仮）'), @('stall','妨害','エンジン不調','プリンの大空ダッシュ（仮）'), @('tostart','妨害','距離リセット','プリンの大空ダッシュ（仮）'), @('boss','妨害','ボス出現','プリンの大空ダッシュ（仮）'), @('down','妨害','機体ダウン','プリンの大空ダッシュ（仮）'), @('bird','妨害','鳥にされる','プリンの大空ダッシュ（仮）'), @('0','妨害','強制終了','プリンの大空ダッシュ（仮）'), @('barrier','救済','バリア','プリンの大空ダッシュ（仮）'), @('power','救済','連射強化','プリンの大空ダッシュ（仮）'), @('bomb','救済','全滅ボム','プリンの大空ダッシュ（仮）'), @('heal','救済','回復','プリンの大空ダッシュ（仮）'), @('boost','救済','ブースト','プリンの大空ダッシュ（仮）'), @('wing','救済','僚機','プリンの大空ダッシュ（仮）'), @('up','救済','機体アップ','プリンの大空ダッシュ（仮）'), @('jet','救済','戦闘機に乗りかえ','プリンの大空ダッシュ（仮）'), @('ahead','救済','距離進む','プリンの大空ダッシュ（仮）'), @('warp','救済','ゴール近くへワープ','プリンの大空ダッシュ（仮）'), @('winplus','救済','WINプラス','プリンの大空ダッシュ（仮）'),
  # 連打ゲーム（仮）：どのギフトでもこの1つ。本文に coins・gift・count を入れる
  @('renda','妨害','値段分だけ数字が増える','プリンの連打百裂拳'),
  # ギフトバトル（仮）：どのギフトでもこの1つ。本文に coins・gift・uid・avatar（{picture}）を入れる
  @('battle','妨害','ギフトでバトル（バラで挑戦者）','プリンのギフトバトル（仮）'),
  # プリンのリズムラン（仮）
  @('block','妨害','障害物追加','プリンのリズムラン（仮）'), @('double','妨害','障害物2倍','プリンのリズムラン（仮）'), @('fast','妨害','早送り','プリンのリズムラン（仮）'), @('mute','妨害','無音','プリンのリズムラン（仮）'), @('dark','妨害','暗転','プリンのリズムラン（仮）'), @('flip','妨害','操作反転','プリンのリズムラン（仮）'), @('wave','妨害','道のうねり','プリンのリズムラン（仮）'), @('levelup','妨害','難易度アップ','プリンのリズムラン（仮）'), @('0','妨害','強制終了','プリンのリズムラン（仮）'), @('barrier','救済','バリア','プリンのリズムラン（仮）'), @('heal','救済','ミス取り消し','プリンのリズムラン（仮）'), @('star','救済','無敵','プリンのリズムラン（仮）'), @('guide','救済','お助けガイド','プリンのリズムラン（仮）'), @('slow','救済','スロー','プリンのリズムラン（仮）'), @('winplus','救済','WINプラス','プリンのリズムラン（仮）'),
  # プリンのお絵かきジャッジ（仮）
  @('quake','妨害','手ぶれ','プリンのお絵かきジャッジ（仮）'), @('thin','妨害','ペンが極細','プリンのお絵かきジャッジ（仮）'), @('rainbow','妨害','色が勝手に変わる','プリンのお絵かきジャッジ（仮）'), @('flip','妨害','左右反転','プリンのお絵かきジャッジ（仮）'), @('heavy','妨害','ペンが重い','プリンのお絵かきジャッジ（仮）'), @('blind','妨害','見えない','プリンのお絵かきジャッジ（仮）'), @('noerase','妨害','消せない','プリンのお絵かきジャッジ（仮）'), @('doodle','妨害','ラクガキ（名前参上）','プリンのお絵かきジャッジ（仮）'), @('scribble','妨害','ぐちゃぐちゃ線','プリンのお絵かきジャッジ（仮）'), @('timecut','妨害','時間マイナス','プリンのお絵かきジャッジ（仮）'), @('change','妨害','お題チェンジ','プリンのお絵かきジャッジ（仮）'), @('timeplus','救済','時間プラス','プリンのお絵かきジャッジ（仮）'), @('hint','救済','お手本','プリンのお絵かきジャッジ（仮）'), @('easy','救済','合格点ダウン','プリンのお絵かきジャッジ（仮）'), @('peek','救済','AIのつぶやき','プリンのお絵かきジャッジ（仮）'), @('winplus','救済','WINプラス','プリンのお絵かきジャッジ（仮）')
)

$enc = New-Object System.Text.UTF8Encoding($false)
# Stream to Earn 勝利ウィジェットのホットキー（仮想キーコード）。勝ち Alt+= → 0xBB（日本語キーボードでは Alt+;）、負け Alt+- → 0xBD（たいせー確認 2026-11-04）
$S2eWinVk = 0xBB
$S2eLoseVk = 0xBD
$CanKeys = $true
try {
  # keybd_event を使う（ファイルを作らずメモリ上だけで用意する）
  $asm = [System.Reflection.Emit.AssemblyBuilder]::DefineDynamicAssembly((New-Object System.Reflection.AssemblyName('RelayKeys')), [System.Reflection.Emit.AssemblyBuilderAccess]::Run)
  $mod = $asm.DefineDynamicModule('RelayKeys')
  $tb = $mod.DefineType('RelayKeys.Native', 'Public, Class')
  $mb = $tb.DefinePInvokeMethod('keybd_event', 'user32.dll', ([System.Reflection.MethodAttributes]'Public, Static, PinvokeImpl'), [System.Reflection.CallingConventions]::Standard, [void], [Type[]]@([byte], [byte], [uint32], [UIntPtr]), [System.Runtime.InteropServices.CallingConvention]::Winapi, [System.Runtime.InteropServices.CharSet]::Auto)
  $mb.SetImplementationFlags($mb.GetMethodImplementationFlags() -bor [System.Reflection.MethodImplAttributes]::PreserveSig)
  $KeyApi = $tb.CreateType()
} catch { $CanKeys = $false }
function Press-AltKey([int]$vk, [int]$sc) {
  # 確認用 s2e_keytest と同じ押し方（スキャンコードつき、少し間をあける）
  $up = [uint32]2
  $KeyApi::keybd_event([byte]0x12, [byte]0x38, [uint32]0, [UIntPtr]::Zero)   # Alt を押す
  Start-Sleep -Milliseconds 80
  $KeyApi::keybd_event([byte]$vk, [byte]$sc, [uint32]0, [UIntPtr]::Zero)
  Start-Sleep -Milliseconds 120
  $KeyApi::keybd_event([byte]$vk, [byte]$sc, $up, [UIntPtr]::Zero)
  Start-Sleep -Milliseconds 80
  $KeyApi::keybd_event([byte]0x12, [byte]0x38, $up, [UIntPtr]::Zero)        # Alt をはなす
}
function Send-S2eKeys([string]$kind, [int]$n) {
  # Stream to Earn 勝利ウィジェットのホットキー：勝ち Alt+= ／ 負け Alt+-（どのウィンドウが前でも効く）
  if (-not $CanKeys) { return $false }
  if ($kind -eq 'win') { $vk = $S2eWinVk; $sc = 0x27 } else { $vk = $S2eLoseVk; $sc = 0x0C }   # スキャンコード：; キー 0x27、- キー 0x0C
  for ($i = 0; $i -lt $n; $i++) { Press-AltKey $vk $sc; Start-Sleep -Milliseconds 200 }
  return $true
}
$clients = New-Object System.Collections.ArrayList

function Send-Bytes($stream, [string]$text) {
  $b = $enc.GetBytes($text); $stream.Write($b, 0, $b.Length); $stream.Flush()
}
function Send-Response($client, [string]$status, [string]$type, [string]$body) {
  $s = $client.GetStream()
  $bytes = $enc.GetBytes($body)
  $head = "HTTP/1.1 $status`r`nContent-Type: $type`r`nAccess-Control-Allow-Origin: *`r`nAccess-Control-Allow-Private-Network: true`r`nContent-Length: $($bytes.Length)`r`nConnection: close`r`n`r`n"
  Send-Bytes $s $head
  $s.Write($bytes, 0, $bytes.Length); $s.Flush()
  $client.Close()
}
function Read-Request($client) {
  # ヘッダーと本文（Content-Length 分）を読み切って、1行目を返す
  $s = $client.GetStream(); $s.ReadTimeout = 2000
  $ms = New-Object System.IO.MemoryStream
  $buf = New-Object byte[] 8192
  $headerEnd = -1; $need = 0
  while ($true) {
    $n = $s.Read($buf, 0, $buf.Length)
    if ($n -le 0) { break }
    $ms.Write($buf, 0, $n)
    $all = $ms.ToArray()
    if ($headerEnd -lt 0) {
      $text = [System.Text.Encoding]::ASCII.GetString($all)
      $headerEnd = $text.IndexOf("`r`n`r`n")
      if ($headerEnd -ge 0) {
        if ($text.Substring(0, $headerEnd) -match '(?im)^Content-Length:\s*(\d+)') { $need = [int]$Matches[1] }
      }
    }
    if ($headerEnd -ge 0 -and $all.Length -ge $headerEnd + 4 + $need) { break }
  }
  $all = $ms.ToArray()
  $head = [System.Text.Encoding]::ASCII.GetString($all)
  $body = ''
  if ($headerEnd -ge 0 -and $all.Length -gt $headerEnd + 4) { $body = $enc.GetString($all, $headerEnd + 4, $all.Length - $headerEnd - 4) }
  $hdr = @{}
  foreach ($h in (($head -split "`r`n`r`n")[0] -split "`r`n" | Select-Object -Skip 1)) {
    $i = $h.IndexOf(':'); if ($i -gt 0) { $hdr[$h.Substring(0, $i).Trim().ToLower()] = $h.Substring($i + 1).Trim() }
  }
  return @{ Line = ($head -split "`r`n")[0]; Body = $body; Headers = $hdr }
}
function Test-FromWebPage($hdr) {
  # ウェブページ（インターネットのサイト）からの通信かどうか（2026-12-08 追加：セキュリティ）
  # ゲームはファイルとして開く（file://）ので Origin は "null"。Stream to Earn はブラウザではないので Origin も Sec-Fetch-Site もない。
  # 自分の URL 一覧ページ（http://127.0.0.1:8787/）の「試す」も通す。それ以外のサイトから来たものは断る。
  $o = $hdr['origin']; $site = $hdr['sec-fetch-site']
  $self = '^https?://(127\.0\.0\.1|localhost):' + $Port + '$'
  if ($o -and $o -ne 'null' -and $o -notmatch $self) { return $true }
  $ref = $hdr['referer']; if ($ref -and $ref -match '^https?://' -and $ref -notmatch ('^https?://(127\.0\.0\.1|localhost):' + $Port + '/')) { return $true }
  if ($site -and $site -ne 'same-origin' -and $site -ne 'none' -and $o -ne 'null') { return $true }
  return $false
}
function Get-SenderName([string]$path, [string]$body) {
  # 送った人の名前：URL の ?name=… か、本文(JSON)の name / nickname / user などから取り出す
  $name = ''
  if ($path -match '[?&]name=([^&]*)') { $name = [System.Uri]::UnescapeDataString(($Matches[1] -replace '\+',' ')) }
  if (-not $name -and $body.Trim().StartsWith('{')) {
    try {
      $j = $body | ConvertFrom-Json
      foreach ($k in @('name','nickname','nickName','displayName','username','userName','uniqueId','user')) {
        $v = $j.$k
        if ($v -and ($v -is [string]) -and $v.Trim()) { $name = $v; break }
      }
    } catch {}
  }
  $name = ($name -replace '[\r\n\t]',' ').Trim()
  if ($name -match '^\{.*\}$' -or $name -match '^%.*%$') { $name = '' }   # 変数が置き換わっていないときは出さない
  if ($name.Length -gt 16) { $name = $name.Substring(0, 16) }
  return $name
}
function Get-GiftInfo([string]$path, [string]$body) {
  # 連打ゲーム用（2026-11-19）：値段 coins・ギフト名 gift・個数 count・TikTok の ID uid（2026-12-01）を URL の ?coins=… か本文(JSON)から取り出す。ないときは空のまま（ほかのゲームには関係なし）
  $info = @{}
  $j = $null
  if ($body.Trim().StartsWith('{')) { try { $j = $body | ConvertFrom-Json } catch {} }
  foreach ($k in @('coins','gift','count','uid','avatar')) {
    $v = ''
    if ($path -match ('[?&]' + $k + '=([^&]*)')) { $v = [System.Uri]::UnescapeDataString(($Matches[1] -replace '\+',' ')) }
    if (-not $v -and $j) { $x = $j.$k; if ($null -ne $x) { $v = "$x" } }
    $v = ($v -replace '[\r\n\t]',' ').Trim()
    if ($v -match '^\{.*\}$' -or $v -match '^%.*%$') { $v = '' }   # 変数が置き換わっていないときは空
    $max = 40; if ($k -eq 'avatar') { $max = 1000; if ($v -notmatch '^https?://') { $v = '' } }   # アイコンの URL（ギフトバトル、2026-12-07）は長いので 1000 まで
    if ($v.Length -gt $max) { $v = $v.Substring(0, $max) }
    if ($v) { $info[$k] = $v }
  }
  return $info
}
function Send-ToGames([string]$id, [string]$name, $info) {
  $o = @{ id = $id; name = $name }
  if ($info) { foreach ($k in $info.Keys) { $o[$k] = $info[$k] } }
  $msg = ($o | ConvertTo-Json -Compress)
  $dead = @()
  foreach ($g in $clients) {
    try { Send-Bytes $g.GetStream() "data: $msg`n`n" } catch { $dead += $g }
  }
  foreach ($d in $dead) { [void]$clients.Remove($d); try { $d.Close() } catch {} }
}
function Get-IndexHtml {
  $rows = ''; $lastGame = ''
  foreach ($g in $Gifts) {
    if ($g[3] -ne $lastGame) { $rows += "<tr><th colspan='4' class='game'>$($g[3])</th></tr>`n"; $lastGame = $g[3] }
    $u = "http://127.0.0.1:$Port/gift/$($g[0])"
    $rows += "<tr><td>$($g[1])</td><td>$($g[2])</td><td><code>$u</code></td><td><a href='/gift/$($g[0])?name=テスト' target='t'>試す</a></td></tr>`n"
  }
  return @"
<!doctype html><html lang="ja"><head><meta charset="utf-8"><title>妨害ゲーム 共通中継プログラム</title>
<style>body{font-family:sans-serif;background:#141231;color:#e9f3ff;padding:16px}table{border-collapse:collapse}td,th{padding:6px 10px;border-bottom:1px solid #2d2a5e;text-align:left}code{color:#ffcf4a}a{color:#4fe0c0}th.game{color:#9fe3ff;font-size:18px;padding-top:18px}</style></head>
<body><h1>妨害ゲーム 共通中継プログラム</h1>
<p>つながっているゲーム：$($clients.Count) 台</p>
<p>どのゲームもこの中継1つで動きます。ゲームを切りかえるときは、前のゲームのタブを閉じてから次のゲームを開いてください（同じIDを使うゲームが2つ開いていると、両方に届きます）。</p>
<p>Stream to Earn の HTTP プリセットで、ギフトごとに下の URL を送り先にしてください（メソッドは POST）。「試す」でゲームに届くか確認できます。</p>
<p>送った人の名前を出すには、本文(JSON)に <code>{"name": "（視聴者の名前の変数）"}</code> を入れてください。変数の書き方は Stream to Earn の Help ボタンで確認できます。URL の最後に <code>?name=名前</code> を付けても出せます。</p>
<p>ゲームの WIN が増減すると、この中継が Stream to Earn の勝利ウィジェットのホットキー（勝ち Alt+= ／ 負け Alt+-）を押します。ためし：<a href='/s2e/win' target='t'>勝ち +1</a> ／ <a href='/s2e/lose' target='t'>負け +1</a></p>
<table><tr><th>種類</th><th>ギフト</th><th>送り先 URL</th><th></th></tr>
$rows
</table><iframe name="t" style="display:none"></iframe></body></html>
"@
}

try {
  $listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Loopback, $Port)
  $listener.Start()
} catch {
  Write-Host "ポート $Port を開けませんでした。中継プログラムがすでに起動していないか確認してください。" -ForegroundColor Red
  Read-Host "Enter で閉じます"; exit 1
}

Write-Host "====================================================="
Write-Host " 妨害ゲーム 共通中継プログラム（ポート $Port）" -ForegroundColor Cyan
Write-Host " このウィンドウを開いたまま配信してください。"
Write-Host " 送り先 URL の一覧： http://127.0.0.1:$Port/"
Write-Host " 止めるときは このウィンドウを閉じるか Ctrl+C"
Write-Host "====================================================="

$lastPing = Get-Date
while ($true) {
  while ($listener.Pending()) {
    $c = $listener.AcceptTcpClient()
    try { $req = Read-Request $c } catch { try { $c.Close() } catch {}; continue }
    $line = $req.Line
    $parts = $line -split ' '
    $method = $parts[0]; $path = if ($parts.Length -gt 1) { $parts[1] } else { '/' }
    if (Test-FromWebPage $req.Headers) {
      $from = if ($req.Headers['origin']) { $req.Headers['origin'] } elseif ($req.Headers['referer']) { $req.Headers['referer'] } else { '不明' }
      Write-Host ("{0}  ウェブページからの通信を断りました（{1}）" -f (Get-Date -Format 'HH:mm:ss'), $from) -ForegroundColor Yellow
      Send-Bytes $c.GetStream() "HTTP/1.1 403 Forbidden`r`nContent-Type: text/plain`r`nContent-Length: 9`r`nConnection: close`r`n`r`nForbidden"
      try { $c.Close() } catch {}
      continue
    }

    if ($method -eq 'OPTIONS') {
      $s = $c.GetStream()
      Send-Bytes $s "HTTP/1.1 204 No Content`r`nAccess-Control-Allow-Origin: *`r`nAccess-Control-Allow-Methods: GET, POST, OPTIONS`r`nAccess-Control-Allow-Headers: *`r`nAccess-Control-Allow-Private-Network: true`r`nContent-Length: 0`r`nConnection: close`r`n`r`n"
      $c.Close(); continue
    }
    if ($path -like '/events*') {
      $s = $c.GetStream()
      Send-Bytes $s "HTTP/1.1 200 OK`r`nContent-Type: text/event-stream`r`nCache-Control: no-cache`r`nAccess-Control-Allow-Origin: *`r`nAccess-Control-Allow-Private-Network: true`r`nConnection: keep-alive`r`n`r`nretry: 2000`n: connected`n`n"
      [void]$clients.Add($c)
      Write-Host ("{0}  ゲームがつながりました（{1} 台）" -f (Get-Date -Format 'HH:mm:ss'), $clients.Count) -ForegroundColor Green
      continue
    }
    if ($path -match '^/s2e/(win|lose)') {
      $kind = $Matches[1]; $n = 1
      if ($path -match '[?&]n=(\d+)') { $n = [Math]::Min(100, [Math]::Max(1, [int]$Matches[1])) }
      Send-Response $c '200 OK' 'text/plain; charset=utf-8' 'OK'
      $ok = Send-S2eKeys $kind $n
      $label = if ($kind -eq 'win') { "勝ち +$n（Alt+=）" } else { "負け +$n（Alt+-）" }
      if ($ok) { Write-Host ("{0}  Stream to Earn 勝利ウィジェット：{1}" -f (Get-Date -Format 'HH:mm:ss'), $label) -ForegroundColor Magenta }
      else { Write-Host ("{0}  キーを押せませんでした（{1}）" -f (Get-Date -Format 'HH:mm:ss'), $label) -ForegroundColor Red }
      continue
    }
    if ($path -match '^/gift/([A-Za-z0-9_\-]+)') {
      $id = $Matches[1]
      $names = @($Gifts | Where-Object { $_[0] -eq $id } | ForEach-Object { "$($_[2])" } | Select-Object -Unique)
      if ($names.Count -gt 0) { $name = $names -join ' / ' } else { $name = "一覧にないID: $id" }
      $sender = Get-SenderName $path $req.Body
      $info = Get-GiftInfo $path $req.Body
      Send-ToGames $id $sender $info
      $who = ''; if ($sender) { $who = "（$sender さん）" }
      $extra = ''
      if ($info.Count -gt 0) { $extra = "  [" + ((@('gift','coins','count','uid') | Where-Object { $info.ContainsKey($_) } | ForEach-Object { "$_=$($info[$_])" }) -join ' ') + "]" }
      if ($info.ContainsKey('avatar')) { $extra += '  アイコンあり' }
      Write-Host ("{0}  {1}{2}{3}  → ゲーム {4} 台" -f (Get-Date -Format 'HH:mm:ss'), $name, $who, $extra, $clients.Count)
      Send-Response $c '200 OK' 'text/plain; charset=utf-8' 'OK'
      continue
    }
    Send-Response $c '200 OK' 'text/html; charset=utf-8' (Get-IndexHtml)
  }
  if (((Get-Date) - $lastPing).TotalSeconds -ge 10) {
    $dead = @(); foreach ($g in $clients) { try { Send-Bytes $g.GetStream() ": ping`n`n" } catch { $dead += $g } }
    foreach ($d in $dead) { [void]$clients.Remove($d); try { $d.Close() } catch {}; Write-Host ("{0}  ゲームとの接続が切れました（{1} 台）" -f (Get-Date -Format 'HH:mm:ss'), $clients.Count) -ForegroundColor Yellow }
    $lastPing = Get-Date
  }
  Start-Sleep -Milliseconds 15
}
