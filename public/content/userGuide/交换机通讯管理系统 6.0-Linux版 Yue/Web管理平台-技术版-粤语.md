# Web管理平台-技術版

## 一、登入
打開「交换机通讯管理系统WEB管理」頁面，會自動打開瀏覽器，入到登入介面  
用戶名：admin  
密  碼：88888  
撳「登录」，入到WEB頁面  
ht&#8203;tps://127.0.0.1:6061/Login/Index，呢個地址係訪問計費伺服器嘅地址  
同一個局域網嘅，可以將計費IP127.0.0.1改成安裝WEB伺服器嘅IP地址嚟訪問  
舉例如下：  
<span class="blue">ht&#8203;tps://192.168.6.20:6061/Login/Index</span>  
<span class="blue">用戶名：admin</span>  
<span class="blue">密碼：88888</span>  
如果喺服務端設定好其他管理員，直接登入管理員帳號就得

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/1.png" alt=""/>
<br /><br />


入到頁面，主要分為「主页」、「语音交换机设置」、「组织架构」、「计费设置」、「系统设置」  
截圖如下：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/2.png" alt=""/>


## 二、主頁
### 1、快捷方式
&emsp;「基本信息快捷方式」同「其他基础设置快捷方式」，唔使喺導航欄度搵，可以直接撳落去，跳去對應嘅操作介面  
如下圖所示：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/3.png" alt=""/>

### 2、版本資訊
可以喺呢個介面睇涉及嘅版本資訊，亦都可以撳版本資訊睇更多相關資訊  
如下圖所示：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/4.png" alt=""/>

## 三、語音交換機設定
語音交換機設定主要有以下功能（如下圖所示）

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/5.png" alt=""/>  

### 1、交換機設定    
（1）查詢  
如果交換機太多，可以輸入要查詢嘅交換機名稱，撳「查询」掣就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/88.png" alt=""/> <br /><br />

（2）刪除  
剔選想刪除嘅交換機，撳「删除」掣，再撳確定就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/89.png" alt=""/> <br /><br />

（3）添加
請按照交換機嘅品牌睇配置文檔：  
<div style="display:flex; gap:16px; flex-wrap:wrap; margin:10px 50px;">
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/星纵" style="flex:0 0 18%;">星纵配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/鼎信" style="flex:0 0 18%;">鼎信配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/亿联" style="flex:0 0 18%;">亿联配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/德视伟业" style="flex:0 0 18%;">德视伟业配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/华为" style="flex:0 0 18%;">华为配置</a>
</div>
<br /><br />

（4）啟動  
剔選一部或者多部想啟動嘅交換機，撳「启动」掣，睇下「工作状态」係咪正常，如果有異常，請檢查交換機配置係咪有錯  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/90.png" alt=""/> <br /><br />

（5）停止  
剔選一部或者多部想停止嘅交換機，撳「停止」掣，睇下「工作状态」係咪停止  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/91.png" alt=""/> <br /><br />


### 2、話費重算
喺調整費率或者計費異常嘅時候，按新規則重新計算歷史通話記錄嘅費用，確保計費結果可以修正、可以追溯。  
按需要設定好重算條件，填好重算日期同想重算嘅話務類型  
撳「开始」之後，等進度條完成就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/29.png" alt=""/><br /><br />

### 3、分機資訊
分機資訊功能：新增、批量新增、刪除、查詢
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/30.png" alt=""/><br /><br />
（1）新增分機  
&emsp;新增「分机信息」，撳「分机姓名」，揀啱啱建立好嘅員工資訊，部門資訊會跟住員工同步，其他分機屬性按需要填好，儲存就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/31.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/32.png" alt=""/><br /><br />
填好之後撳「保存」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/33.png" alt=""/><br /><br />
（2）批量添加分機  
<span class="red">分機資訊可以批量新增分機號碼同相關員工資訊</span>    
<span class="red">（分機號碼係連續而且數量較多，建議用批量新增）</span>  
打開「分机信息」，撳「批量新增」，填好條件，撳「保存」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/34.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/35.png" alt=""/><br /><br />
（3）刪除分機  
揀一個或者多個分機，撳刪除掣，就可以刪除一個或者多個分機  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/36.png" alt=""/><br /><br />
（4）查詢分機  
輸入想查詢嘅分機資訊，撳查詢就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/37.png" alt=""/><br /><br />
### 4、中繼資訊
中繼配置係呼叫中心系統同外部營運商網絡對接嘅核心配置模組  
管理員可以定義內部交換機打外線嗰陣嘅路由規則、出局碼，以及綁定嘅物理/邏輯線路  
（1）查詢  
如果中繼太多，可以輸入要查詢嘅交換機名稱，撳「查询」掣就得
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/92.png" alt=""/><br /><br />

（2）添加
撳頁面左上角嘅「添加」掣。  
喺彈出嘅表單入面，揀對應嘅交換機名稱。  
填寫中繼端口（例如SIPTrunk名稱）同中繼名稱。  
設定出局碼（通常係9或者0，要同話機撥號習慣一致）。  
揀營運商名稱，並填寫相應嘅通話費率。  
儲存之後，新記錄就會出現喺列表入面。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/93.png" alt=""/><br /><br />

（3）刪除  
剔選想刪除嘅中繼，撳「删除」掣，再撳確定就得
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/94.png" alt=""/><br /><br />

（4）修改中繼  
&emsp;1）單條修改  
喺列表入面搵到要修改嘅記錄，撳右邊操作欄嘅「编辑」掣，修改完成之後儲存就得。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/95.png" alt=""/><br /><br />

&emsp;2）批量修改  
剔選多個想編輯嘅中繼，撳「批量设置」，修改完成之後儲存就得。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/96.png" alt=""/><br /><br />

### 5、電話號碼變換
電話號碼變換用嚟對呼叫過程中嘅主叫或者被叫號碼做格式轉換同修正。  
喺實際通訊入面，因為內部PBX分機號長度、營運商要求嘅號碼格式（例如使唔使加區號、使唔使去掉前綴）唔一致  
系統需要透過電話號碼變換設定規則，自動對號碼做「增、刪、改」，確保呼叫可以正確路由並成功接通。  

（1）查詢  
如果號碼變換規則太多，可以輸入要查詢嘅條件，支援輸入交換機名稱、號碼等關鍵字，用嚟快速篩選已有嘅變換規則，撳「查询」掣就得
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/97.png" alt=""/><br /><br />

（2）添加  
撳「添加」掣之後會彈出新建表單，用嚟新增一條號碼變換規則  
喺彈出嘅表單入面，揀呢條規則生效嘅交換機名稱  
揀通話方向：內線、去電、來電或者三者  
填寫開頭號碼：例如營運商要求去掉前綴 0，就填 0   
填寫變換號碼：如果要去掉，就留空或者填入特定嘅替換字符；如果只係加前綴，就填寫要加嘅數字，例如 86  
儲存之後，新記錄就會出現喺列表入面。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/98.png" alt=""/><br /><br />


（3）刪除  
剔選想刪除嘅一條或者多條號碼變換規則，撳「删除」掣刪除就得。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/99.png" alt=""/><br /><br />


（4）編輯   
撳對應記錄右邊操作欄嘅藍色「编辑」掣，修改完成之後儲存，就可以修改現有規則。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/100.png" alt=""/><br /><br />



### 6、話單過濾
話單過濾用嚟設定規則，將唔需要計費或者冇實際業務價值嘅通話記錄（話單）從計費系統入面剔走。  
透過配置過濾條件，系統可以喺生成話單之前或者生成話單嗰陣攔截，避免內部通話、測試呼叫或者特定騷擾號碼產生錯誤嘅話單記錄，從而保證計費數據乾淨同準確。  
（1）查詢  
如果話單過濾規則太多，可以輸入要查詢嘅條件，支援輸入分機號、電話號碼或者中繼名稱等關鍵字，用嚟快速搵到已有嘅過濾規則，用嚟快速篩選已有嘅變換規則，撳「查询」掣就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/101.png" alt=""/><br /><br />

（2）添加  
撳「添加」掣之後會彈出新建表單，用嚟新增一條話單過濾規則  
<span class="red">注：「话单过滤」遵循嘅係「同時滿足（AND）」嘅匹配邏輯。只有當一條通話記錄嘅「通话方向」、「分机号码」、「电话号码」以及「中继名称」全部匹配某一條規則嗰陣，呢條話單先會被過濾（唔生成話單或者唔計費）。</span>  
喺彈出嘅表單入面，揀呢條規則生效嘅交換機名稱。  
剔選需要過濾嘅通話方向：去電、來電、內線（可以揀多個）  
填寫需要過濾嘅分機號碼：主叫號碼  
填寫需要過濾嘅電話號碼：被叫號碼  
揀呢條規則生效嘅中繼名稱：如果唔限制特定中繼，可以留空  
儲存之後，新規則要重啟之後先生效，之後嘅通話就唔會再生成對應話單。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/102.png" alt=""/><br /><br />

（3）刪除  
剔選想刪除嘅一條或者多條話單過濾規則，撳「删除」掣刪除就得。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/103.png" alt=""/><br /><br />


（4）編輯  
撳對應記錄右邊操作欄嘅藍色「编辑」掣，修改完成之後儲存，就可以修改現有規則。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/104.png" alt=""/><br /><br />


## 四、組織架構
組織架構主要有以下功能（如下圖所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/25.png" alt=""/><br /><br />

### 1、部門資訊
部門資訊功能介紹：新增、移動、查詢、刪除  
（1）新增部門  
右鍵撳「部门信息」可以新增部門，新增部門之後可以繼續右鍵啱啱建立好嘅部門嚟建立子部門  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/38.png" alt=""/><br /><br />
<br /><br />
&emsp;&emsp;&emsp;&emsp;&emsp;填好新增嘅部門資訊之後撳儲存就得
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/39.png" alt=""/><br /><br />

<br /><br />
&emsp;&emsp;&emsp;&emsp;&emsp;亦都可以修改相應嘅部門資訊
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/40.png" alt=""/><br /><br />


（2）移動部門  
<span class="red">注：喺左邊揀中想移動嘅部門，一次只可以移動一個部門</span>  
撳「移动」，揀要移去嘅部門之後，撳「保存」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/41.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/42.png" alt=""/><br /><br />

（3）查詢部門  
輸入想查詢嘅部門名稱，撳查詢圖示就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/43.png" alt=""/><br /><br />

（4）刪除部門  
剔選想刪除嘅部門，撳「删除」掣，再撳「确定」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/44.png" alt=""/><br /><br />

### 2、員工資訊
員工資訊功能介紹：新增、刪除、批量設置、移動、導出、查詢、高級查詢、導出  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/45.png" alt=""/><br /><br />
（1）添加員工  
新增員工資訊：組織架構---員工資訊---添加  
舉例說明如下：  
組織架構---員工資訊---新增，員工資訊按需要填寫  
<span class="red">注意：部門名稱唔可以手動填寫，要先添加好對應嘅部門資訊之後先可以揀</span>  
填好之後撳「保存」   
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/46.png" alt=""/><br /><br />

（2）刪除員工  
剔選想刪除嘅員工，撳刪除掣就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/47.png" alt=""/><br /><br />

（3）批量設置員工  
揀中想批量設置嘅員工，撳批量設置掣就得  
<span class="red">注意：批量設置只可以設置後付費嘅費用限額</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/48.png" alt=""/><br /><br />

（4）移動員工  
揀中想移動嘅員工，撳移動掣，揀想移去嘅部門就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/49.png" alt=""/><br /><br />

（5）導入員工  
撳「导入」掣可以批量導入員工  
打開「员工信息」，撳「导入」，會彈出「员工导入」頁面；  
先揀「模板下载」，下載模板  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/50.png" alt=""/><br /><br />

按照下載嘅導入模板，填好員工導入資訊 例如：  
<img src="/YFBDocument/content/assets/img/userGuide/5.0/CH/21.png" alt=""/><br /><br />

撳「浏览」，揀要導入嘅檔案，軟件就會自動讀取檔案，如果資訊冇問題就會顯示「导入中请稍等」 例如：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/51.png" alt=""/><br /><br />


（6）查詢員工  
輸入想查詢嘅條件，撳查詢就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/52.png" alt=""/><br /><br />


（7）高級查詢  
撳高級查詢之後，填寫想查詢嘅員工嘅詳細資訊就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/53.png" alt=""/><br /><br />


（8）導出員工  
員工可以導入，當然亦都可以導出  
員工導出可以揀導出檔案類型：導出單一檔案、單一檔案按部門多標籤拆分、多個檔案按部門拆分，揀好類型導出就得  
導出單一檔案：就係將所有數據都放喺導出excel檔案嘅一個工作表入面  
單一檔案按部門多標籤拆分：導出excel檔案，按部門拆分，每個部門喺一個工作表入面  
多個檔案按部門拆分：按部門拆分，一個部門係一個excel檔案  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/54.png" alt=""/><br /><br />



## 五、計費設定
計費設定主要有以下功能（如下圖所示）

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/55.png" alt=""/><br /><br />

### 1、營運商設定
呢個模組係俾技術人員用嘅，所以唔喺度解釋

### 2、話費賬單
（1）發送設定  
&emsp;發送設定：係用嚟測試可唔可以用電郵發送賬單嘅設定  
&emsp;郵件發送伺服器（SMTP）  
&emsp;伺服器地址：填寫公司伺服器地址  
&emsp;端口號：預設  
&emsp;用戶名同密碼：填寫公司發送賬單郵箱嘅電郵地址同密碼（<span class="red">用戶名一定要填寫完整</span>）  
&emsp;<span class="red">注意：如果係個人郵箱，請按照個人使用郵箱嘅網站嘅指引開通SMTP服務，並攞到SMTP開通密碼，將以上嘅伺服器地址、端口號、用戶名（即個人郵箱），密碼（即開通SMTP授權之後網站俾嘅授權密碼）對照網站配置要求進行配置</span>  
&emsp;撳「测试连接」，顯示「连接成功」就係成功  
&emsp;代理伺服器：按需要啟用伺服器，如果啟用咗代理伺服器，而郵件發送伺服器有問題，就會由代理伺服器發送郵件  
&emsp;發送測試：  
&emsp;地址：填寫接收測試郵件嘅地址，撳「发送」，如果接收郵箱收到郵件，證明郵件伺服器冇問題，就可以設定其他賬單設定需要嘅嘢喇  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/56.png" alt=""/><br /><br />

（2）賬單設定  
按需要設定賬單發送週期，並設定好參數，撳「保存」  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/57.png" alt=""/><br /><br />

（3）公司賬單  
&emsp;要發送公司賬單，剔選「启用」，設定要接收賬單嘅對象，添加接收賬單人員（注：接收賬單人員一定要填好郵箱資訊）；  
&emsp;郵件內容設定：可以隨意設定內容，同埋設定係咪將通話明細隨郵件發送  
如下圖：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/58.png" alt=""/><br /><br />
（4）賬單部門  
賬單部門設定請參考「公司賬單」  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/59.png" alt=""/><br /><br />
（5）個人賬單  
個人賬單設定請參考「公司賬單」  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/60.png" alt=""/><br /><br />

### 3、業務預警
&emsp;業務預警有通話費用預警、話單異常預警、通訊異常預警同電話盜打預警，詳細設定 可以參考 話費賬單-發送設定   
&emsp;<span class="red">發送設定測試請參考話費賬單功能入面嘅發送測試</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/56.png" alt=""/><br /><br />
（1）通話費用預警  
通話費用預警設定，當話機用咗嘅費用去到設定嘅預警費用，就會發電郵提醒  
如果要用通話費用預警功能  
首先剔選：「启用」  
設定好預警接收郵箱對象同相應嘅接收郵箱  
預警郵件內容亦都可以按需要填寫  
舉例如下圖所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/61.png" alt=""/><br /><br />
（2）話單異常預警  
長時間未接收到話單，就會發送預警郵件。  
需要撳「启用」  
預警參數：按需要設定相應未接收到話單嘅時間，到時就發送預警郵件  
接收對象：按需要設定接收預警郵件嘅人員同相應郵箱  
內容設定：程式會根據預警情況發送相應嘅預警郵件，方便工作人員及時知道同處理預警情況  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/62.png" alt=""/><br /><br />
（3）通訊異常預警    
接收異常預警喺以下異常情況會發送預警郵件  
1）通訊連接中斷預警  
2）數據庫插入異常預警  
需要使用接收異常預警功能  
需要撳「启用」  
預警參數：按需要設定相應未接收到話單嘅時間，到時就發送預警郵件  
接收對象：按需要設定接收預警郵件嘅人員同相應郵箱  
內容設定：程式會根據兩種預警情況發送相應嘅預警郵件，方便工作人員及時知道係邊種預警並處理預警情況  
舉例如下圖所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/63.png" alt=""/><br /><br />
（4）電話盜打預警    
電話盜打預警設定，系統出現非指定國家嘅通話記錄，可能係被盜打，就會發電郵提醒     
如果要用通話費用預警功能  
首先剔選：「启用」  
接收設定：設定好預警接收郵箱對象同相應嘅接收郵箱  
內容設定：預警郵件內容亦都可以按需要填寫  
可信區號國家地名：增加可信區號，當系統出現該區號國家嘅通話記錄，就唔會發電郵提醒。  
舉例如下圖所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/64.png" alt=""/><br /><br />

（5）外呼風險預警   
啟用開關：頁面右上角有 OFF/ON 開關，用嚟控制呢個預警功能嘅開啟同關閉  
預警條件：  
工作時間-白天時段：設定白天嘅開始同結束時間  
工作時間-夜間時段：設定夜間嘅開始同結束時間  
高頻呼叫：  
可以剔選「工作时间内每X分钟呼叫量超过分机数量的X%进行告警」  
可以剔選「工作时间内每X分钟呼叫量超过上月每X分钟的峰值进行告警」  
異地呼叫：  
可以剔選「工作时间内每X分钟异地呼叫量(手机号非属地号码)超过分机数量的X%进行告警」  
可以剔選「工作时间内每X分钟异地呼叫量(手机号非属地号码)超过上月每X分钟的峰值进行告警」  
異常風險：  
可以剔選「非工作时间内呼叫量大于等于X进行告警」  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/115.png" alt=""/><br /><br />

接收對象：  
管理員：剔選之後，系統會向管理員帳號發送預警通知  
其他人員：剔選之後，可以喺輸入框入面填寫其他接收人嘅電郵地址，多個地址用英文逗號分隔  
內容設定：可以分別設定預警郵件嘅「主题」，以及「高频呼叫」、「高频峰值」、「异地呼叫」、「异地峰值」、「异常风险」等各類預警嘅內容模板  
【按条件生成默认内容】掣：撳咗之後，系統會根據預設嘅規則自動生成標準化嘅預警內容，唔使自己手動編寫  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/116.png" alt=""/><br /><br />

## 六、錄音設定
錄音設定主要有以下功能（如下圖所示） 
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/65.png" alt=""/><br /><br />

### 1、分機資訊
（1）新增錄音分機  
撳「添加」掣，填寫需要新增嘅錄音分機資訊，撳儲存就得  
<span class="red" style="font-size:22px">注：只有華為分機支援按需錄音，其他預設為自動錄音</span>
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/66.png" alt=""/><br /><br />

（2）批量添加錄音分機  
&emsp;撳「批量添加」掣，輸入想批量添加分機嘅號碼同增加數量，雙擊部門名稱揀批量新增分機所屬嘅部門，其他按需要填寫，撳儲存就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/67.png" alt=""/><br /><br />

（3）批量設置分機  
剔選想設置嘅一個或者多個分機，撳「批量设置」，就可以修改  
<span class="red" style="font-size:22px">注：批量設置只可以設置分機係咪啟用錄音、查詢類型以及錄音類型</span>
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/68.png" alt=""/><br /><br />

（4）刪除錄音分機  
剔選一個或者多個想刪除嘅分機，撳「删除」掣，確定就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/69.png" alt=""/><br /><br />

（5）查詢錄音分機  
輸入想查詢嘅分機號碼，撳查詢掣就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/70.png" alt=""/><br /><br />

### 2、讀取錄音檔案  
讀取錄音檔案用嚟將儲存喺伺服器本地嘅通話錄音檔案同步到系統嘅數據庫，並同相應嘅通話話單關聯起嚟。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/105.png" alt=""/><br /><br />
「读取」掣：核心執行掣。  
撳咗之後，系統會即刻開始掃描下面指定目錄入面嘅錄音檔案，並將佢哋讀取到系統數據庫。  
錄音檔案地址（輸入框）：  
顯示系統目前配置嘅錄音檔案存放路徑。  
圖中顯示為 /app/manageweb/recording。  
呢個通常係伺服器（Linux環境）上面嘅絕對路徑。系統每次讀取嗰陣，都會去呢個目錄下面搵音頻檔案。  
讀取資訊（文字顯示區域）：  
撳「读取」掣之後，呢個區域會即時顯示系統掃描嘅過程資訊。  
讀取成功數量：  
位於介面左下角，顯示上一次「读取」操作成功同步到系統嘅錄音檔案數量。  
## 七、酒店中間件
酒店中間件主要有以下功能（如下圖所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/71.png" alt=""/><br /><br />
### 1、分機資訊
分機資訊功能：添加、批量添加、批量設置、刪除、查詢
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/72.png" alt=""/><br /><br />
（1）新增分機  
&emsp;新增「分机信息」，撳「分机姓名」，揀啱啱建立好嘅員工資訊，部門資訊會跟住員工同步，其他分機屬性按需要填好，儲存就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/73.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/74.png" alt=""/><br /><br />

填好之後撳「保存」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/75.png" alt=""/><br /><br />

（2）批量添加分機  
<span class="red">分機資訊可以批量新增分機號碼同相關員工資訊</span>    
<span class="red">（分機號碼係連續而且數量較多，建議用批量新增）</span>  
打開「分机信息」，撳「批量新增」，填好條件，撳「保存」就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/76.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/77.png" alt=""/><br /><br />

（3）批量設置分機  
剔選想設置嘅一個或者多個分機，撳「批量设置」
<span class="red">分機類型解釋：</span>  
客房分機：客房分機喺酒店版話務台使用  
辦公分機：辦公分機喺辦公版話務台使用  
客服分機：客服分機係俾使用話務台嘅操作人員用嘅  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/78.png" alt=""/><br /><br />

（4）刪除分機  
揀一個或者多個分機，撳刪除掣，就可以刪除一個或者多個分機  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/79.png" alt=""/><br /><br />
（5）查詢分機  
輸入想查詢嘅分機資訊，撳查詢就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/80.png" alt=""/><br /><br />


### 2、PMSI連接
PMSi連接，系統管理員可以配置需要對接嘅交換機品牌、型號、網絡地址及鑒權資訊，確保系統可以成功抓取話單、同步分機狀態等。  
同時仲提供咗「分机等级编码」配置，用嚟定義唔同級別分機（例如內線、市話、國內長途、國際長途）嘅呼叫權限，實現精細嘅通話控制。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/106.png" alt=""/>
（1）左邊面板：通訊設定（核心連接參數）  
呢個區域用嚟定義同交換機對接嘅底層網絡同鑒權資訊。  
交換機品牌：揀對接嘅語音網關設備品牌。  
交換機型號：揀具體嘅設備型號。  
IP地址（必填）：	語音交換機嘅內網 IP 地址。  
端口號（必填）	：交換機開放嘅 API 或者通訊服務端口。  
用戶名：系統用嚟連接交換機接口嘅帳號。圖中係一長串字符，通常係系統自動生成嘅 API Token 或者專門分配嘅對接帳號。  
密碼：對應上述帳號嘅密碼。  
<br />  <br />  

（2）右邊面板：分機等級編碼（呼叫權限控制）
呢個區域用嚟定義 PBX 內部唔同分機等級嘅呼出權限，防止員工越權撥打（例如普通員工唔可以打國際長途）。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/107.png" alt=""/><br /><br />  
國際長途：擁有最高權限，可以打國際長途嘅分機級別編碼。圖中配置為 内线|市话|国内长途|国际长途，表示允許上述所有類型嘅呼叫。  
國內長途：允許打國內長途（但唔可以打國際長途）嘅分機級別編碼。圖中配置為 内线|市话|国内长途。  
市話：只允許打市內電話嘅分機級別編碼。圖中配置為 内线|市话。 
內線：權限最低，只可以做內部通話嘅分機級別編碼。圖中配置為 内线。  
限制外線呼入：用嚟定義需要限制外部呼入嘅分機級別編碼。  
全部限制：用嚟定義完全禁用外呼同外呼嘅分機級別編碼。  <br /><br />  

（3）初次配置流程  
喺「通讯设置」入面，揀正確嘅交換機品牌同型號。  
準確填寫交換機嘅 IP 地址同端口號。  
輸入管理員分配嘅用戶名同密碼。  
撳頂部嘅 【测试连接】 掣。  
如果提示「连接成功」，即係網絡同帳號正常。  
如果提示「连接超时」或者「认证失败」，請檢查 IP、端口同帳號密碼。  
連接測試通過之後，撳 【保存】 掣，完成配置。  

### 3、SIP網關通訊連接
可以透過SIP網關通訊連接嚟配置叫醒、房態迷你吧等相關設定  
填好對應SIP網關IP地址以及相關端口號，用戶名密碼係SIP網關登入頁面嘅用戶名密碼  
撳「保存」掣之後重啟服務就得  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/117.png" alt=""/>

### 4、SIP網關接口參數
SIP網關接口參數模組用嚟配置系統同SIP語音網關對接時所需嘅業務層參數，主要包括叫醒語音檔案同話務台功能配置。  
透過設定唔同語言嘅叫醒語音檔案名，系統可以實現多語言叫醒服務；透過配置話務台嘅語音號碼、日服號碼及振鈴策略，可以實現總機轉接、排隊策略及通話監聽等功能，保障酒店通訊服務順暢同靈活。  
（1）叫醒  
1. 叫醒
呢個區域用嚟配置叫醒服務所使用嘅語音提示檔案。系統會根據客戶使用嘅語言，調用對應嘅語音檔案嚟播放。  
中文檔案名：用嚟播放中文叫醒提示嘅語音檔案名  
英文檔案名：用嚟播放英文叫醒提示嘅語音檔案名  
日文檔案名：用嚟播放日文叫醒提示嘅語音檔案名  
韓文檔案名：用嚟播放韓文叫醒提示嘅語音檔案名  
<span class="red">注：語音檔案名需要同實際存放喺網關或者伺服器入面嘅檔案名完全一致，否則叫醒功能將無法播放對應嘅語音提示。</span>  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/118.png" alt=""/>

（2）話務台  
呢個區域用嚟配置話務台嘅相關業務參數。  
語音號碼：PBX俾話務台配置嘅隊列號碼  
日服號碼：話務台所配置嘅實體IP話機號碼  
當前置忙號碼：當話務台處於休息狀態嗰陣，對應嘅話務台號碼會顯示喺呢度  
振鈴策略：當有多個分機屬於同一個話務組嗰陣，來電時嘅振鈴分配方式    
監聽URL：用嚟做通話監聽功能嘅接口地址。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/119.png" alt=""/>


### 5、酒管通訊連接
酒管通訊連接用嚟配置本系統（呼叫中心/計費系統）同外部酒店管理系統（PMS）之間嘅底層網絡通訊參數。  
透過建立呢個連接，系統可以同酒管系統進行數據交互，實現例如：入住自動開通外線、退房自動鎖定外線、客房狀態即時同步等業務。正確配置通訊參數係保障酒店前台同電話系統聯動嘅前提。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/108.png" alt=""/>
<b>（1）介面功能說明</b>
「保存」掣：位於頁面左上角。填寫或者修改完所有參數之後，一定要撳呢個掣，配置先會生效。  
「启用」開關：控制呢個通訊連接嘅開啟同關閉。  
通訊方式：揀同酒管系統對接嘅通訊接口類型。  
連接類型：揀網絡傳輸層協議。  
目標IP地址：酒管系統（PMS）伺服器嘅 IP 地址。  
目標端口號：酒管系統監聽通訊嘅端口號。  
本地IP地址：本系統（呼叫中心）所在伺服器嘅本地 IP 地址。  
本地端口號：本系統監聽酒管系統回傳數據嘅端口。  
<br /><br />  
<b>（2）常用操作指南</b>  
&emsp;<b>1）初次配置與對接流程</b>  
<b>攞參數：</b>向酒管系統供應商索取佢伺服器嘅 IP 地址 同 端口號，並確認佢支援嘅連接類型（TCP 或者 UDP）。  
<b>填寫配置：</b>喺本頁面填入對應嘅目標 IP、目標端口，並揀正確嘅連接類型。  
<b>確認本地端口：</b>保持預設嘅本地端口 2556（除非呢個端口被佔用，需要聯絡開發人員修改）。  
<b>開啟開關：</b>將「启用」開關撥去開啟狀態。  
<b>儲存生效：</b>撳「保存」掣。  
<b>驗證聯動：</b>聯絡酒店前台，做一次「模擬退房」或者「模擬入住」操作，睇下電話系統可唔可以正確同步客房狀態（例如退房之後打外線提示「权限不足」）。  
<br /><br />  
&emsp;<b>2）點樣臨時斷開同酒管系統嘅連接</b>  
將「启用」開關撥去關閉狀態，並撳「保存」。系統會停止向酒管系統發送或者接收數據，但唔會丟失已有嘅配置。  


### 6、酒管接口參數
酒管接口參數用嚟定義本系統（呼叫中心/計費系統）同外部酒店管理系統（PMS）之間數據交互嘅具體格式同業務規則。  
透過配置傳輸編碼、號碼對應關係以及話單輸出格式，系統可以確保話單數據、客房狀態等準確無誤咁傳遞俾酒管系統，從而實現入住自動開通、退房自動鎖閉、迷你吧計費等聯動功能。正確配置接口參數係保障酒店前台同電話系統數據一致嘅核心前提。  
介面頂部係操作掣同基礎傳輸設定，主體區域包含「话单输出」、「入住/退房」、「换房」、「叫醒」、「房态迷你吧」等多個業務標籤頁。  
「保存」掣：位於頁面左上角。填寫或者修改完參數之後，一定要撳呢個掣，配置先會生效。  
基礎傳輸設定：包括「传输编码」、「号码对应关系」、「号码前缀」以及「返回响应确认消息」剔選項。呢啲參數需要根據酒管系統接口文檔進行配置。  
業務標籤頁：撳唔同嘅標籤頁，可以切換配置唔同業務場景（例如話單輸出、入住退房、叫醒等）下嘅接口參數。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/109.png" alt=""/><br /><br />  

### 7、業務參數
業務參數用嚟配置酒店計費業務中嘅核心費率、房態顏色映射、入住退房聯動邏輯、叫醒重試規則以及電話消費限額。  
透過設定呢啲參數，系統可以靈活應對唔同酒店嘅實際營運需要，確保最終生成嘅話單費用準確無誤，並實現客房電話同酒管系統狀態嘅高度自動化聯動。  
（1）附加費/稅費  
呢個模組係俾技術人員用嘅，所以唔喺度解釋，呢頁用嚟配置唔同通話類型嘅附加費率同稅費率。
附加費(%)：喺原有通話費基礎上額外收取嘅服務費比例。圖中市話、國內長途、港澳台長途、國際長途、IP長途、本地聲訊台、本地撥號上網、本地400/800及其他類型嘅附加費均設定為 0.15（即 15%）。  
稅費(%)：喺通話費及附加費基礎上收取嘅稅費比例。  
<span class="red">注：最終嘅話單費用 = 通話費 + 通話費×附加費率 + （通話費+附加費）×稅費率。具體計算邏輯需要同酒管系統確認一致。</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/110.png" alt=""/>

（2）房態設定  
呢頁用嚟定義系統中各種客房狀態所對應嘅顯示顏色，方便前台或者管理人員直觀識別。  
撳「添加」掣可以新增一條房態規則。  
亦都可以撳顏色位置嚟修改對應嘅房態顏色。  
列表中展示咗房態名稱、代表顏色及其色值。  
撳對應記錄右邊嘅【删除】掣可以移除呢條房態規則。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/111.png" alt=""/>

 
（3）入住/退房  
呢個標籤頁用嚟配置客人辦理入住或者退房嗰陣，系統自動執行嘅房態變更同分機權限變更規則。  
房態變化：  
入住：客人辦理入住嗰陣，客房狀態自動變更為指定狀態（圖中為 住脏房-OD）。  
退房：客人辦理退房嗰陣，客房狀態自動變更為指定狀態（圖中為 空脏房-VD）。  
夜審：夜審操作之後客房狀態變更為指定狀態（圖中為 住脏房-OD）。  
切換為：用嚟批量切換房態時嘅目標狀態（圖中為 空脏房-VD）。  
分機變化：  
入住：客人辦理入住嗰陣，客房分機權限自動變更為指定級別。  
退房：客人辦理退房嗰陣，客房分機權限自動變更為指定級別。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/112.png" alt=""/>


（4）叫醒  
呢個標籤頁用嚟配置叫醒服務失敗時嘅重試規則。  
重試次數：叫醒失敗之後自動重試嘅次數，預設為 2 次。  
間隔時間(秒)：每次重試之間嘅等待時間，預設為 180 秒。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/113.png" alt=""/>


（5）電話限額  
呢個標籤頁用嚟配置客房電話嘅預設消費限額。  
預設電話限額(元)：當客房電話消費達到呢個金額嗰陣，系統會自動限制佢呼出。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/114.png" alt=""/>

## 八、系統設定
系統設定主要有以下功能（如下圖所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/81.png" alt=""/><br /><br />

### 1、管理員資訊
   管理員資訊功能有：新增管理員、刪除管理員、批量設置同查詢

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/82.png" alt=""/><br /><br />

（1）新增管理員  
電郵地址建議填寫；剔選管理員相關功能權限；設定好管理嘅員工資訊  
設定好儲存就得  
<span class="red">注意：管理員用戶名唔可以重複創建；</span>  
<span class="red">管理員可以設定唔同嘅數據權限，喺話單查詢及統計嗰陣，只會顯示已揀員工/話務類型嘅話單資訊。</span>    
舉例如下：  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/83.png" alt=""/><br /><br />


<span class="red">有使用話務台或者中間件功能嘅客戶</span>  
<span class="red">可以揀新增管理員入面嘅「普通用户」角色作為話務台/中間件客服登入帳戶</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/84.png" alt=""/><br /><br />

（2）刪除管理員  
剔選要刪除嘅管理員，撳「删除」就得    
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/85.png" alt=""/><br /><br />
（3）批量設置  
剔選要設置嘅管理員，可以批量設置---數據權限嘅員工，設定好儲存就得   
例如：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/86.png" alt=""/><br /><br />

（4）查詢管理員  
查詢條件可以係：用戶名或者姓名  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/87.png" alt=""/><br /><br />

### 2、固話資訊庫
呢個模組係俾技術人員用嘅，所以唔喺度解釋

### 3、手機資訊庫
呢個模組係俾技術人員用嘅，所以唔喺度解釋

### 4、數據庫維護  
呢個模組係俾技術人員用嘅，所以唔喺度解釋
