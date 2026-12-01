# 金寶湯糾察: 線條小狗x金寶湯聯乘版資源地圖

非官方現場報料 Web App。地圖上綠點代表係好多貨，黃點係好少，紅點係冇晒。官方名單有、但未有人報數量的舖可以選擇顯示做灰點，預設關閉。
可以淨係睇或者幫手回報，打地址揀舖或者自己喺地圖釘低位置，再報時間同數量，唔使登入。

活動詳情請參考[金寶湯香港官方Facebook](https://www.facebook.com/100069856033663/posts/1461128022892385/?mibextid=wwXIfr&rdid=ISPKlix7ntfGjlsH#)

如有問題敬請通知及多多包涵 - Gary.TC

<p align="center">
  <img src="public/og.jpg" alt="金寶湯糾察" width="640">
</p>

## 點用

- 即刻試用：[maltese-gumboton.grok.me](https://maltese-gumboton.grok.me/)
- 時間滑桿跟**目擊時間**，由 10 分鐘到 7 日，預設 1 日。報料時間只係顯示交表嗰刻。
- 頂部可剔品牌組（百佳／惠康／其他）、顏色（多貨／少量／無貨），同埋合併附近釘。灰點「未報」要另外剔先會出現。
- 地區可以多選。揀咗之後地圖會框住嗰幾區，選擇記喺瀏覽器。
- 顏色篩選會先收起未剔嘅報料，釘色跟剩下最新一條目擊。灰點唔會蓋過已有報料。
- 同一個舖只得一粒釘，彈出視窗最多列 5 條。撳地址會開 Google 地圖搜尋。
- 留言最多 50 字。每個舖只留最新 5 條，超過 7 日嘅報料唔再顯示。
- 地圖用香港地政總署圖磚，畫面有地政總署標誌同「地圖由地政總署提供」。頁首註明數據非官方。

交報料：`POST /api/reports`，JSON 欄位係 `brand`、`name`、`address`、`lat`、`lng`、`qty`（好多／好少／冇晒，亦接受多貨／少量／無貨）、`note`、`at`（目擊時間，ISO）。`GET /api/reports` 讀返近 7 日、未隱藏嘅報料。公開介面同公開 API 都唔會回傳報料來源或 IP。

管理員頁係 `/desk`。登入後可以改數量、留言、目擊時間，隱藏一條報料，或者從灰點名單移除多咗的官方舖。網站表格記為「平台」，經 API 交的記為「API」，一併記下 IP，只在呢頁顯示。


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
