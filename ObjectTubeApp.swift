import SwiftUI
import WebKit

@main
struct StartersApp: App {
    var body: some Scene {
        WindowGroup {
            WebView()
                .ignoresSafeArea()
        }
    }
}

struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.bounces = false
        webView.loadHTMLString(Self.htmlContent, baseURL: URL(string: "https://youtube.com"))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    static let htmlContent = """
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>ObjectTube</title>
<style>
  * { box-sizing: border-box; -webkit-tap-highlight-color: transparent; }
  body {
    margin: 0;
    font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;
    background: repeating-linear-gradient(90deg, #cbd2d8 0px, #cbd2d8 6px, #c2cad2 6px, #c2cad2 8px);
    color: #111;
    padding-top: env(safe-area-inset-top);
    padding-bottom: 65px;
  }
  .nav-bar {
    position: sticky; top: 0; z-index: 100; height: 46px;
    background: linear-gradient(180deg, #b0bccd 0%, #6d84a2 50%, #587294 51%, #466083 100%);
    border-top: 1px solid #cdd5df; border-bottom: 1px solid #2d3e54;
    display: flex; align-items: center; justify-content: center;
    box-shadow: 0 2px 4px rgba(0,0,0,0.25);
  }
  .nav-title {
    color: #fff; font-size: 19px; font-weight: bold;
    text-shadow: 0 -1px 0 rgba(0,0,0,0.6); letter-spacing: -0.3px;
  }
  .player-wrap {
    margin: 12px; background: #000; border-radius: 10px; overflow: hidden;
    border: 1px solid #8a95a1; box-shadow: 0 1px 3px rgba(0,0,0,0.3);
  }
  .player-aspect { position: relative; width: 100%; padding-top: 56.25%; }
  .player-aspect iframe { position: absolute; top: 0; left: 0; width: 100%; height: 100%; border: 0; }
  .now-playing {
    background: linear-gradient(180deg, #f9f9f9 0%, #e4e4e4 100%);
    padding: 8px 12px; font-size: 13px; font-weight: bold; color: #333; border-top: 1px solid #ccc;
  }
  .section-label {
    margin: 14px 16px 6px; font-size: 14px; font-weight: bold;
    color: #4c566c; text-shadow: 0 1px 0 rgba(255,255,255,0.8);
  }
  .grouped-list {
    margin: 0 12px 16px; background: #fff; border-radius: 10px;
    border: 1px solid #a8b1ba; overflow: hidden; box-shadow: 0 1px 0 rgba(255,255,255,0.8);
  }
  .list-row {
    display: flex; justify-content: space-between; align-items: center;
    padding: 13px 14px; border-bottom: 1px solid #d9d9d9;
    font-size: 16px; font-weight: bold; color: #000; cursor: pointer;
  }
  .list-row:last-child { border-bottom: none; }
  .list-row:active, .list-row.active {
    background: linear-gradient(180deg, #058cf5 0%, #015fe6 100%); color: #fff;
  }
  .list-row .sub { font-size: 12px; font-weight: normal; color: #666; display: block; margin-top: 2px; }
  .list-row:active .sub, .list-row.active .sub { color: #dbeaff; }
  .chevron { color: #8c8c8c; font-size: 18px; font-weight: bold; }
  .list-row:active .chevron, .list-row.active .chevron { color: #fff; }
  .tab-bar {
    position: fixed; bottom: 0; left: 0; right: 0; height: 52px;
    background: linear-gradient(180deg, #333 0%, #1a1a1a 50%, #0a0a0a 51%, #000 100%);
    border-top: 1px solid #444; display: flex; z-index: 100;
  }
  .tab-btn {
    flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: center;
    color: #999; font-size: 11px; font-weight: bold; cursor: pointer; margin: 3px 4px; border-radius: 6px;
  }
  .tab-btn .icon { font-size: 18px; margin-bottom: 1px; }
  .tab-btn.active { background: rgba(255,255,255,0.14); color: #fff; text-shadow: 0 0 8px #38a9ff; }
</style>
</head>
<body>
  <div class="nav-bar"><div class="nav-title" id="headerTitle">BFDI Player</div></div>
  <div class="player-wrap">
    <div class="player-aspect">
      <iframe id="ytPlayer" src="https://youtube.com" allowfullscreen></iframe>
    </div>
    <div class="now-playing" id="nowPlaying">Now Playing: All Episodes (Master Playlist)</div>
  </div>
  <div class="section-label">SELECT SEASON / PLAYLIST</div>
  <div class="grouped-list" id="episodeList"></div>
  <div class="tab-bar">
    <div class="tab-btn active" onclick="switchShow('bfdi', this)"><div class="icon">🏝️</div><div>BFDI</div></div>
    <div class="tab-btn" onclick="switchShow('ii', this)"><div class="icon">📱</div><div>II</div></div>
    <div class="tab-btn" onclick="switchShow('one', this)"><div class="icon">🎒</div><div>ONE</div></div>
  </div>
<script>
  const shows = {
    bfdi: {
      title: "BFDI Player",
      items: [
        { name: "All Episodes (Master Playlist)", sub: "Auto-updating full series feed", url: "https://youtube.com" },
        { name: "Season 1: BFDI (Full Compilation)", sub: "Episodes 1–25 in one video", url: "https://youtube.com" },
        { name: "Season 2: BFDIA (Playlist)", sub: "BFDIA 1 through 24+", url: "https://youtube.com" },
        { name: "Season 3: IDFB 1 (Welcome Back)", sub: "Ready for IDFB 2!", url: "https://youtube.com" },
        { name: "Season 4a: BFB Pre-Split", sub: "Episodes 1–16 playlist", url: "https://youtube.com" },
        { name: "Season 4b: BFB Post-Split", sub: "Episodes 17–30 playlist", url: "https://youtube.com" },
        { name: "Season 5: BFDI: TPOT", sub: "Auto-updating TPOT playlist", url: "https://youtube.com" }
      ]
    },
    ii: {
      title: "MePhone4 Player (II)",
      items: [
        { name: "All Episodes (Master Playlist)", sub: "AnimationEpic full series", url: "https://youtube.com" },
        { name: "Season 2: Inanimate Insanity II", sub: "Full Season 2 playlist", url: "https://youtube.com" },
        { name: "Season 3: Invitational", sub: "Full Season 3 playlist", url: "https://youtube.com" }
      ]
    },
    one: {
      title: "hfjONE Player",
      items: [
        { name: "Full Series Playlist (1–18)", sub: "Cheesy Hfj official playlist", url: "https://youtube.com" },
        { name: "Season 1 Compilation (1–9)", sub: "Full first half in one video", url: "https://youtube.com" },
        { name: "Season 2 Compilation (10–18)", sub: "Full second half in one video", url: "https://youtube.com" }
      ]
    }
  };
  function switchShow(key, btn) {
    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    const data = shows[key];
    document.getElementById('headerTitle').textContent = data.title;
    const listEl = document.getElementById('episodeList');
    listEl.innerHTML = '';
    data.items.forEach((item, index) => {
      const row = document.createElement('div');
      row.className = 'list-row' + (index === 0 ? ' active' : '');
      row.innerHTML = `<div>${item.name}<span class="sub">${item.sub}</span></div><div class="chevron">›</div>`;
      row.onclick = () => {
        document.querySelectorAll('.list-row').forEach(r => r.classList.remove('active'));
        row.classList.add('active');
        document.getElementById('ytPlayer').src = item.url;
        document.getElementById('nowPlaying').textContent = 'Now Playing: ' + item.name;
      };
      listEl.appendChild(row);
    });
    document.getElementById('ytPlayer').src = data.items[0].url;
    document.getElementById('nowPlaying').textContent = 'Now Playing: ' + data.items[0].name;
  }
  switchShow('bfdi', document.querySelector('.tab-btn'));
</script>
</body>
</html>
"""
}
