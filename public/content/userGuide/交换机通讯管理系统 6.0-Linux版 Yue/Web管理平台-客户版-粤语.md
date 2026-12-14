# Web管理平台-客戶版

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
呢個模組係俾技術人員用嘅，所以唔喺度解釋  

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
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/96.png" alt=""/><br />

### 5、電話號碼變換
呢個模組係俾技術人員用嘅，所以唔喺度解釋

### 6、話單過濾
呢個模組係俾技術人員用嘅，所以唔喺度解釋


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

### 2、網關通訊連接
呢個模組係俾技術人員用嘅，所以唔喺度解釋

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
呢個模組係俾技術人員用嘅，所以唔喺度解釋
### 3、SIP網關通訊連接
呢個模組係俾技術人員用嘅，所以唔喺度解釋
### 4、SIP網關接口參數
呢個模組係俾技術人員用嘅，所以唔喺度解釋
### 5、酒管通訊連接
呢個模組係俾技術人員用嘅，所以唔喺度解釋
### 6、酒管接口參數
呢個模組係俾技術人員用嘅，所以唔喺度解釋
### 7、業務參數
呢個模組係俾技術人員用嘅，所以唔喺度解釋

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
