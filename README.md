# 金寶湯糾察: 線條小狗x金寶湯聯乘版資源地圖

非官方現場報料 Web App。地圖上綠點代表好多貨，橙黃點係好少，紅點係冇晒。官方名單有、但未有人報數量的舖可以選擇顯示做灰點，預設關閉。曾經報過、但超出所選時間的舖會留做灰點「未報」，唔會從地圖消失。
只可以睇或者幫手回報已收錄的店舖，唔可以喺地圖空白位自己落釘，亦唔使登入。

詳情請參考[金寶湯官方 Facebook](https://www.facebook.com/share/1MCNJTc3h6/?mibextid=wwXIfr)。官方地址（非即時更新）：[【金寶湯｜線條小狗 4罐禮品裝】分店列表](https://docs.google.com/document/d/1utbUxE3w15LOii3FxsbG2Q34GuGM6keUolN_V07po4I/edit?usp=sharing)。

如有問題敬請通知及多多包涵 - Gary.TC

<p align="center">
  <img src="public/og.jpg" alt="金寶湯糾察" width="640">
</p>

## 點用

- 即刻試用：[maltese-gumboton.grok.me](https://maltese-gumboton.grok.me/)
- 時間滑桿跟**目擊時間**，一級級停：10 分鐘、30 分鐘、1 小時、3 小時、6 小時、12 小時、1 日（預設）、3 日、7 日、全部。報料時間只係顯示交表嗰刻；同目擊相差超過 30 分鐘先會另外寫出。
- 篩選由上至下：數量（好多／好少／冇晒／未報）、品牌（百佳／惠康／其他）、地區、店名。顏色以該時間窗內**最新一條**目擊為準，取消勾選唔會退回更早的顏色。
- 地區可以多選。揀咗之後地圖會框住嗰幾區，選擇記喺瀏覽器。再喺店名格打「惠康 天晴」或「百佳 天瑞商場」，會列出該區的舖，撳一行就跳去地圖。
- 灰點「未報」要另外剔先會顯示官方未報過的舖。
- 同一個舖只得一粒釘，彈出視窗最多列 5 條。撳地址會開 Google 搜尋。釘有白邊；合併附近釘時，群組跟入面最好的貨量上色。合併掣喺地圖右上角。
- 報料只可以揀清單入面的舖，或者撳已有的釘再選「更新呢間舖現況」。留言最多 50 字。
- 篩選後冇報料，可以一撳「擴大至 7 日」或「重設篩選」。
- 地圖用香港地政總署圖磚，畫面有地政總署標誌同「地圖由地政總署提供」。頁面註明數據非官方。

交報料：`POST /api/reports`，JSON 欄位係 `brand`、`name`、`address`、`lat`、`lng`、`qty`（好多／好少／冇晒，亦接受多貨／少量／無貨）、`note`、`at`（目擊時間，ISO）。座標要喺香港範圍，目擊時間唔可以係未來，亦唔收早過 7 日。`GET /api/reports` 讀未隱藏的報料，每舖最多最新 5 條，時間窗由頁面自己篩。公開介面同公開 API 都唔會回傳報料來源或 IP。

管理員頁係 `/desk`。登入後可以改數量、留言、目擊時間，隱藏或復原一條報料，從灰點名單移除多咗的官方舖，以及下載全部 CSV。網站表格記為「平台」，經 API 交的記為「API」；帶有效 `X-API-Key` 的記為「Bot／自動」。來源同 IP 只在呢頁顯示。可以封鎖某個 IP：對方仍然收到成功，但該筆不會出現喺公開地圖。


## Credits

- 應用程式製作人：[Gary.TC](https://github.com/rayony)
- 靈感來源：[Maltese.hk](https://www.instagram.com/maltese.hk/)
- 地圖圖磚：香港特別行政區政府地政總署。顯示時用佢指定嘅字句：「地圖由地政總署提供」／「Map from Lands Department」。
- 畫圖用 [MapLibre GL JS](https://maplibre.org/)（BSD-3-Clause）。
- 界面同程式由 [Grok](https://grok.com) 協助整
- 線條小狗原作者：[Moonlab](https://www.instagram.com/moonlab_studio/)

## License

程式、自己寫嘅文字同界面用 [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/)。歡迎非商業再用，但要註明 **Gary.TC**。

地圖圖磚同區界唔喺呢個授權入面，版權仍然係香港特別行政區政府。唔好把它當成可以轉授或者當係自己嘅地圖。地政總署 Map API 要求地圖上面見到「Map from Lands Department」，並保留地政總署標誌。資料只供參考，政府冇保證準確，亦唔負責使用上嘅損失。詳見 [CSDI Map API 說明](https://portal.csdi.gov.hk/csdi-webpage/apidoc/ImageryMapAPI) 同 [免責聲明](https://api.portal.hkmapservice.gov.hk/disclaimer)（2026-07-08 修訂）。
