# Web管理平台-技术版

## 一、登录
打开“交换机通讯管理系统WEB管理“页面，会自动打开浏览器，进入登录界面  
用户名：admin  
密  码：88888  
点击“登录“，进入WEB页面  
ht&#8203;tps://127.0.0.1:6061/Login/Index，此地址为访问计费服务器地址  
同一个局域网的可以把计费IP127.0.0.1改成安装WEB服务器的IP地址进行访问  
举例如下：  
<span class="blue">ht&#8203;tps://192.168.6.20:6061/Login/Index</span>  
<span class="blue">用户名：admin</span>  
<span class="blue">密码：88888</span>  
如在服务端设置好其他管理员，直接登录管理员账号即可

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/1.png" alt=""/>
<br /><br />


进入页面，主要分为“主页”、“语音交换机设置”、“组织架构”、“计费设置”、“系统设置”  
截图如下：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/2.png" alt=""/>


## 二、主页
### 1、快捷方式
&emsp;"基本信息快捷方式"以及"其他基础设置快捷方式"，可无需在导航栏中进行寻找，可直接点击跳转到对应操作界面  
如下图所示：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/3.png" alt=""/>

### 2、版本信息
可根据此界面对所涉及道德版本信息进行查看，也可以点击把本信息查看更多相关信息  
如下图所示：
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/4.png" alt=""/>

## 三、语音交换机设置
语音交换机设置主要有以下功能（如下图所示）

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/5.png" alt=""/>  

### 1、交换机设置    
（1）查询  
在交换机过多的情况下，可输入需要查询的交换机名称，点击"查询"按钮即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/88.png" alt=""/> <br /><br />

（2）删除  
勾选想要删除的交换机，点击"删除"按钮，点击确定即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/89.png" alt=""/> <br /><br />

（3）添加
请按照交换机的品牌查看配置文档：  
<div style="display:flex; gap:16px; flex-wrap:wrap; margin:10px 50px;">
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/星纵" style="flex:0 0 18%;">星纵配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/鼎信" style="flex:0 0 18%;">鼎信配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/亿联" style="flex:0 0 18%;">亿联配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/德视伟业" style="flex:0 0 18%;">德视伟业配置</a>
  <a href="../../softwareInstall/交换机通讯管理系统 6.0-Linux版/交换机配置手册/华为" style="flex:0 0 18%;">华为配置</a>
</div>
<br /><br />

（4）启动  
勾选一个或者多个想要启动的交换机，点击"启动"按钮，观察"工作状态"是否为正常，如有异常请排查交换机配置是否有误  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/90.png" alt=""/> <br /><br />

（5）停止  
勾选一个或者多个想要停止的交换机，点击"停止"按钮，观察"工作状态"是否为停止  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/91.png" alt=""/> <br /><br />


### 2、话费重算
在费率调整或计费异常时，对历史通话记录按新规则重新计算费用，保证计费结果可修正、可追溯。  
根据需求设置好重算条件，填写好重算日期以及想要重算的话务类型  
点击"开始"后，等待进度条完成即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/29.png" alt=""/><br /><br />

### 3、分机信息
分机信息功能：新增、批量新增、删除、查询
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/30.png" alt=""/><br /><br />
（1）新增分机  
&emsp;新增“分机信息“，点击”分机姓名“，选择刚创建的员工信息，部门信息会随着员工进行同步，其它分机属性按需求填写好保存即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/31.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/32.png" alt=""/><br /><br />
填写好点击“保存”即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/33.png" alt=""/><br /><br />
（2）批量添加分机  
<span class="red">分机信息可以批量新增分机号码和相关员工信息</span>    
<span class="red">（分机号码是连续的且较多建议使用批量新增）</span>  
打开“分机信息“，点击”批量新增“，填写好条件，点击”保存“即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/34.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/35.png" alt=""/><br /><br />
（3）删除分机  
选择一个或者多个分机，点击删除按钮即可对一个或多个分机进行删除  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/36.png" alt=""/><br /><br />
（4）查询分机  
输入想要查询的分机信息，点击查询即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/37.png" alt=""/><br /><br />
### 4、中继信息
中继配置是呼叫中心系统与外部运营商网络对接的核心配置模  
管理员可以定义内部交换机拨打外线时的路由规则、出局码以及绑定的物理/逻辑线路  
（1）查询  
在中继过多的情况下，可输入需要查询的交换机名称，点击"查询"按钮即可
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/92.png" alt=""/><br /><br />

（2）添加
点击页面左上角的"添加"按钮。  
在弹出的表单中，选择对应的交换机名称。  
填写中继端口（如SIPTrunk名称）和中继名称。  
设置出局码（通常为9或0，需与话机拨号习惯一致）。  
选择运营商名称，并填写相应的通话费率。  
保存后，新记录将出现在列表中。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/93.png" alt=""/><br /><br />

（3）删除  
勾选想要删除的中继，点击"删除"按钮，点击确定即可
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/94.png" alt=""/><br /><br />

（4）修改中继  
&emsp;1）单条修改  
在列表中找到需要修改的记录，点击右侧操作列的"编辑"按钮，修改完成后保存即可。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/95.png" alt=""/><br /><br />

&emsp;2）批量修改  
勾选多个想要编辑的中继，点击"批量设置"，修改完成后保存即可。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/96.png" alt=""/><br /><br />

### 5、电话号码变换
电话号码变换用于对呼叫过程中的主叫或被叫号码进行格式转换和修正。  
在实际通信中，由于内部PBX分机号长度、运营商要求的号码格式（如是否需要加区号、是否去掉前缀）不一致  
系统需要通过电话号码变换设定规则，自动对号码进行“增、删、改”，以确保呼叫能够正确路由并成功接通。  

（1）查询  
在号码变换规则过多的情况下，可输入需要查询的条件，支持输入交换机名称、号码等关键字，用于快速筛选已有的变换规则，点击"查询"按钮即可
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/97.png" alt=""/><br /><br />

（2）添加  
点击"添加"按钮后弹出新建表单，用于新增一条号码变换规则  
在弹出的表单中，选择该规则生效的交换机名称  
选择通话方向：内线、去电、来电或两者三者  
填写开头号码：例如运营商要求去掉前缀 0，则填 0   
填写变换号码：如果需要去掉，则留空或填入特定的替换字符；如果只是加前缀，则填写加上的数字，如 86  
保存后，新记录将出现在列表中。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/98.png" alt=""/><br /><br />


（3）删除  
勾选想要删除的一个或多个号码变换规则，点击"删除"按钮删除即可。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/99.png" alt=""/><br /><br />


（4）编辑   
点击对应记录右侧操作列的蓝色"编辑"按钮，修改完成后保存来修改现有规则即可。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/100.png" alt=""/><br /><br />



### 6、话单过滤
话单过滤用于设定规则，将不需要计费或不产生实际业务价值的通话记录（话单）从计费系统中剔除。  
通过配置过滤条件，系统可以在生成话单前或生成话单时进行拦截，避免内部通话、测试呼叫或特定骚扰号码产生错误的话单记录，从而保证计费数据的干净和准确。  
（1）查询  
在话单过滤规则过多的情况下，可输入需要查询的条件，支持输入分机号、电话号码或中继名称等关键字，用于快速定位已有的过滤规则，用于快速筛选已有的变换规则，点击"查询"按钮即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/101.png" alt=""/><br /><br />

（2）添加  
点击"添加"按钮后弹出新建表单，用于新增一条话单过滤规则  
<span class="red">注："话单过滤"遵循的是"同时满足（AND）"的匹配逻辑。只有当一条通话记录的“通话方向”、“分机号码”、“电话号码”以及“中继名称”全部匹配某条规则时，该话单才会被过滤（不生成话单或不计费）。</span>  
在弹出的表单中，选择该规则生效的交换机名称。  
勾选需要过滤的通话方向：去电、来电、内线（可多选）  
填写需要被过滤的分机号码：主叫号码  
填写需要被过滤的电话号码：被叫号码  
选择该规则生效的中继名称：如不限制特定中继可留空  
保存后，新规则重启后生效，后续通话将不再生成对应话单。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/102.png" alt=""/><br /><br />

（3）删除  
勾选想要删除的一个或多个话单过滤规则，点击"删除"按钮删除即可。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/103.png" alt=""/><br /><br />


（4）编辑  
点击对应记录右侧操作列的蓝色"编辑"按钮，修改完成后保存来修改现有规则即可。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/104.png" alt=""/><br /><br />


## 四、组织架构
组织架构主要有以下功能（如下图所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/25.png" alt=""/><br /><br />

### 1、部门信息
部门信息功能介绍：新增、移动、查询、删除  
（1）新增部门  
右键点击“部门信息”可新增部门，新增部门后可继续右键刚刚创建好的部门进行创建子部门  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/38.png" alt=""/><br /><br />
<br /><br />
&emsp;&emsp;&emsp;&emsp;&emsp;填写好新增的部门信息后点击保存即可
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/39.png" alt=""/><br /><br />

<br /><br />
&emsp;&emsp;&emsp;&emsp;&emsp;也可以对相应的部门信息进行修改
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/40.png" alt=""/><br /><br />


（2）移动部门  
<span class="red">注：左侧选中想要移动的部门，一次只能移动一个部门</span>  
点击“移动“，选择要移动到的部门后，点击”保存“即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/41.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/42.png" alt=""/><br /><br />

（3）查询部门  
输入想要查询的部门名称，点击查询图标即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/43.png" alt=""/><br /><br />

（4）删除部门  
勾选想要删除的部门，点击“删除”按钮，再点击“确定”即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/44.png" alt=""/><br /><br />

### 2、员工信息
员工信息功能介绍：新增、删除、批量设置、移动、导出、查询、高级查询、导出  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/45.png" alt=""/><br /><br />
（1）添加员工  
新增员工信息：组织架构---员工信息---添加  
举例说明如下：  
组织架构---员工信息---新增，员工信息按需求填写  
<span class="red">注意：部门名称不可手动填写，只能再添加好对应部门信息之后才可进行选择</span>  
填写好点击“保存“   
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/46.png" alt=""/><br /><br />

（2）删除员工  
勾选想要删除的员工，点击删除按钮即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/47.png" alt=""/><br /><br />

（3）批量设置员工  
选中想要批量设置的员工，点击批量设置按钮即可  
<span class="red">注意：批量设置只可以设置后付费的费用限额</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/48.png" alt=""/><br /><br />

（4）移动员工  
选中想要移动的员工，点击移动按钮选择想要移动到的部门即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/49.png" alt=""/><br /><br />

（5）导入员工  
点击“导入”按钮可以对员工进行批量导入  
打开“员工信息“，点击”导入“，会弹出”员工导入“页面；  
先选择“模板下载“，下载模板  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/50.png" alt=""/><br /><br />

按下载的导入模板，填写好员工导入信息 例如：  
<img src="/YFBDocument/content/assets/img/userGuide/5.0/CH/21.png" alt=""/><br /><br />

点击“浏览”，选择要导入的文件，软件就会自动读取文件，若信息无误即会显示“导入中请稍等” 例如：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/51.png" alt=""/><br /><br />


（6）查询员工  
输入想要查询的条件，点击查询即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/52.png" alt=""/><br /><br />


（7）高级查询  
点击高级查询后，填写想要查询的员工的详细信息即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/53.png" alt=""/><br /><br />


（8）导出员工  
员工可以导入，当然也可以导出  
员工导出可选导出文件类型：导出单一文件、单一文件按部门多标签拆分、多个文件按部门拆分，选择类型导出即可  
导出单一文件：就是把所有数据都放在导出excel文件的一个工作表中  
单一文件按部门多标签拆分：导出excel文件，按部门分拆，每一个部门在一个工作表中  
多个文件按部门拆分：按部门拆分，一个部门是一个excel文件  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/54.png" alt=""/><br /><br />



## 五、计费设置
计费设置主要有以下功能（如下图所示）

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/55.png" alt=""/><br /><br />

### 1、运营商设置
此模块为技术人员使用，所以不在这里进行解释

### 2、话费账单
（1）发送设置  
&emsp;发送设置：是用来测试是否可以用邮件发送账单设置的  
&emsp;邮件发送服务器（SMTP）  
&emsp;服务器地址：填写公司服务器地址  
&emsp;端口号：默认  
&emsp;用户名和密码：填写公司发送账单邮箱的邮箱和密码（<span class="red">用户名一定要填写完整</span>）  
&emsp;<span class="red">注意：如果是个人邮箱，请按照个人使用邮箱的网站的指导对SMTP服务进行开通，并且获取SMTP开通密码，将以上的服务器地址、端口号、用户名（为个人邮箱），密码（为开启SMTP授权后网站给出的授权密码）对照网站配置要求进行配置</span>  
&emsp;点击“测试连接”，显示“连接成功”则成功  
&emsp;代理服务器：按需求启用服务器，如果启用代理服务器，邮件发送服务器有问题，则有代理服务器发送邮件  
&emsp;发送测试：  
&emsp;地址：填写接收测试邮件地址，点击“发送”，接收邮件收到邮件，证明邮件服务器没有问题，就可以设置其它账单设置需求了  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/56.png" alt=""/><br /><br />

（2）账单设置  
按需求设置账单发送周期，并设置好参数，点击“保存“  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/57.png" alt=""/><br /><br />

（3）公司账单  
&emsp;要发送公司账单，勾选“启用”，设置要介绍账单的对象，添加接收账单人员（注：接收账单人员必须填写好邮箱信息）；  
&emsp;邮件内容设置：可以随意设置内容和是否把通话明细随邮件发送  
如下图：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/58.png" alt=""/><br /><br />
（4）账单部门  
账单部门设置请参考“公司账单”  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/59.png" alt=""/><br /><br />
（5）个人账单  
个人账单设置请参考“公司账单”  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/60.png" alt=""/><br /><br />

### 3、业务预警
&emsp;业务预警有通话费用预警、话单异常预警、通讯异常预警和电话盗打预警，详细设置 可参考 话费账单-发送设置   
&emsp;<span class="red">发送设置测试请参考话费账单功能中的发送测试</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/56.png" alt=""/><br /><br />
（1）通话费用预警  
通话费用预警设置，当话机所用费用到达设置的预警费用时，就会发送邮件提醒  
如需使用通话费用预警功能  
首先勾选：“启用”  
设置好预警接收邮箱对象和接收相应的邮箱  
预警邮件内容也可根据需求填写  
举例如下图所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/61.png" alt=""/><br /><br />
（2）话单异常预警  
长时间未接收话单，会发送预警邮件。  
需要点击“启用”  
预警参数：根据需求设置相应未接收到话单时间，就发送预警邮件  
接收对象：根据需求设置接收预警邮件人员和相应邮箱  
内容设置：程序会根据预警情况发送相应的预警邮件，方便工作人员及时知道并处理预警情况  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/62.png" alt=""/><br /><br />
（3）通讯异常预警    
接收异常预警在以下异常情况下会发送预警邮件  
1）通讯连接中断预警  
2）数据库插入异常预警  
需要使用接收异常预警功能  
需要点击“启用”  
预警参数：根据需求设置相应未接收到话单时间，就发送预警邮件  
接收对象：根据需求设置接收预警邮件人员和相应邮箱  
内容设置：程序会根据两种预警情况发送相应的预警邮件，方便工作人员及时知道是哪种预警并处理预警情况  
举例如下图所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/63.png" alt=""/><br /><br />
（4）电话盗打预警    
电话盗打预警设置，系统出现非指定国家的通话记录，可能被盗打，就会发送邮件提醒     
如需使用通话费用预警功能  
首先勾选：“启用”  
接收设置：设置好预警接收邮箱对象和接收相应的邮箱  
内容设置：预警邮件内容也可根据需求填写  
可信区号国家地名：增加可信区号，当系统出现该区号国家的通话记录，不会发送邮件提醒。  
举例如下图所示：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/64.png" alt=""/><br /><br />

（5）外呼风险预警   
启用开关：页面右上角有 OFF/ON 开关，用于控制该预警功能的开启与关闭  
预警条件：  
工作时间-白天时段：设置白天的起止时间  
工作时间-夜间时段：设置夜间的起止时间  
高频呼叫：  
可勾选“工作时间内每X分钟呼叫量超过分机数量的X%进行告警”  
可勾选“工作时间内每X分钟呼叫量超过上月每X分钟的峰值进行告警”  
异地呼叫：  
可勾选“工作时间内每X分钟异地呼叫量(手机号非属地号码)超过分机数量的X%进行告警”  
可勾选“工作时间内每X分钟异地呼叫量(手机号非属地号码)超过上月每X分钟的峰值进行告警”  
异常风险：  
可勾选“非工作时间内呼叫量大于等于X进行告警”  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/115.png" alt=""/><br /><br />

接收对象：  
管理员：勾选后，系统会向管理员账号发送预警通知  
其他人员：勾选后，可在输入框中填写其他接收人的电子邮箱地址，多个地址用英文逗号分隔  
内容设置：可分别设置预警邮件的“主题”，以及“高频呼叫”、“高频峰值”、“异地呼叫”、“异地峰值”、“异常风险”等各类预警的内容模板  
【按条件生成默认内容】按钮：点击后，系统会根据预设的规则自动生成标准化的预警内容，免去手动编写的麻烦  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/116.png" alt=""/><br /><br />

## 六、录音设置
录音设置主要有以下功能（如下图所示） 
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/65.png" alt=""/><br /><br />

### 1、分机信息
（1）新增录音分机  
点击"添加"按钮，填写需要新增的录音分机信息，点击保存即可  
<span class="red" style="font-size:22px">注：仅华为分机支持按需录音，其他默认为自动录音</span>
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/66.png" alt=""/><br /><br />

（2）批量添加录音分机  
&emsp;点击"批量添加"按钮，输入想要批量添加分机的号码以及增加数量，双击部门名称选择批量新增分机的所属部门，其他按需填写，点击保存即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/67.png" alt=""/><br /><br />

（3）批量设置分机  
勾选想要设置的一个或多个分机，点击"批量设置"，即可进行修改  
<span class="red" style="font-size:22px">注：批量设置只可以设置分机的是否启用录音、查询类型以及录音类型</span>
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/68.png" alt=""/><br /><br />

（4）删除录音分机  
勾选一个或多个想要删除的分机，点击"删除"按钮，确定即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/69.png" alt=""/><br /><br />

（5）查询录音分机  
输入想要查询的分机号码，点击查询按钮即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/70.png" alt=""/><br /><br />

### 2、读取录音文件  
读取录音文件用于将存储在服务器本地的通话录音文件同步至系统的数据库中，并与相应的通话话单进行关联。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/105.png" alt=""/><br /><br />
"读取"按钮：核心执行按钮。  
点击后，系统会立即开始扫描下方指定目录中的录音文件，并将其读取到系统数据库中。  
录音文件地址（输入框）：  
显示当前系统配置的录音文件存放路径。  
图中显示为 /app/manageweb/recording。  
这通常是服务器（Linux环境）上的绝对路径。系统每次读取时，都会去这个目录下寻找音频文件。  
读取信息（文本展示区域）：  
当点击"读取"按钮后，该区域会实时显示系统扫描的过程信息。  
读取成功数量：  
位于界面左下角，显示上一次“读取”操作成功同步到系统中的录音文件数量。  
## 七、酒店中间件
酒店中间件主要有以下功能（如下图所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/71.png" alt=""/><br /><br />
### 1、分机信息
分机信息功能：添加、批量添加、批量设置、删除、查询
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/72.png" alt=""/><br /><br />
（1）新增分机  
&emsp;新增“分机信息“，点击”分机姓名“，选择刚创建的员工信息，部门信息会随着员工进行同步，其它分机属性按需求填写好保存即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/73.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/74.png" alt=""/><br /><br />

填写好点击“保存”即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/75.png" alt=""/><br /><br />

（2）批量添加分机  
<span class="red">分机信息可以批量新增分机号码和相关员工信息</span>    
<span class="red">（分机号码是连续的且较多建议使用批量新增）</span>  
打开“分机信息“，点击”批量新增“，填写好条件，点击”保存“即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/76.png" alt=""/><br /><br />
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/77.png" alt=""/><br /><br />

（3）批量设置分机  
勾选想要设置的一个或多个分机，点击"批量设置"
<span class="red">分级类型解释：</span>  
客房分机：客房分机在酒店版话务台中使用  
办公分机：办公分机在办公版话务台中使用  
客服分机：客服分机为使用话务台的操作人员使用  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/78.png" alt=""/><br /><br />

（4）删除分机  
选择一个或者多个分机，点击删除按钮即可对一个或多个分机进行删除  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/79.png" alt=""/><br /><br />
（5）查询分机  
输入想要查询的分机信息，点击查询即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/80.png" alt=""/><br /><br />


### 2、PMSI连接
PMSi连接，系统管理员可以配置需要对接的交换机品牌、型号、网络地址及鉴权信息，以确保系统能够成功抓取话单、同步分机状态等。  
同时还提供了“分机等级编码”配置，用于定义不同级别分机（如内线、市话、国内长途、国际长途）的呼叫权限，实现精细化的通话控制。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/106.png" alt=""/>
（1）左侧面板：通讯设置（核心连接参数）  
此区域用于定义与交换机对接的底层网络和鉴权信息。  
交换机品牌：选择对接的语音网关设备品牌。  
交换机型号：选择具体的设备型号。  
IP地址（必填）：	语音交换机的内网 IP 地址。  
端口号（必填）	：交换机开放的 API 或通信服务端口。  
用户名：系统用于连接交换机接口的账号。图中为一长串字符，通常是系统自动生成的 API Token 或专门分配的对接账号。  
密码：对应上述账号的密码。  
<br />  <br />  

（2）右侧面板：分机等级编码（呼叫权限控制）
此区域用于定义 PBX 内部不同分机等级的呼出权限，防止员工越权拨打（例如普通员工不能拨打国际长途）。
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/107.png" alt=""/><br /><br />  
国际长途：拥有最高权限，可以拨打国际长途的分机级别编码。图中配置为 内线|市话|国内长途|国际长途，表示允许上述所有类型的呼叫。  
国内长途：允许拨打国内长途（但不能拨打国际长途）的分机级别编码。图中配置为 内线|市话|国内长途。  
市话：仅允许拨打市内电话的分机级别编码。图中配置为 内线|市话。 
内线：权限最低，只能进行内部通话的分机级别编码。图中配置为 内线。  
限制外线呼入：用于定义需要限制外部呼入的分机级别编码。  
全部限制：用于定义完全禁用外呼和外呼的分机级别编码。  <br /><br />  

（3）初次配置流程  
在"通讯设置"中，选择正确的交换机品牌和型号。  
准确填写交换机的 IP 地址和端口号。  
输入管理员分配的用户名和密码。  
点击顶部的 【测试连接】 按钮。  
如果提示“连接成功”，说明网络和账号正常。  
如果提示“连接超时”或“认证失败”，请检查 IP、端口和账号密码。  
连接测试通过后，点击 【保存】 按钮，完成配置。  

### 3、SIP网关通讯连接
可通过SIP网关通讯连接来配置叫醒、房态迷你吧等相关设置  
填写好对应SIP网关IP地址以及相关端口号，用户名密码为SIP网关登陆页面用户名密码  
点击"保存"按钮后重启服务即可  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/117.png" alt=""/>

### 4、SIP网关接口参数
SIP网关接口参数模块用于配置系统与SIP语音网关对接时所需的业务层参数，主要包括叫醒语音文件和话务台功能配置。  
通过设置不同语言的叫醒语音文件名，系统可以实现多语言叫醒服务；通过配置话务台的语音号码、日服号码及振铃策略，可以实现总机转接、排队策略及通话监听等功能，保障酒店通信服务的顺畅与灵活。  
（1）叫醒  
1. 叫醒
此区域用于配置叫醒服务所使用的语音提示文件。系统会根据客户使用的语言，调用对应的语音文件进行播放。  
中文文件名：用于播放中文叫醒提示的语音文件名  
英文文件名：用于播放英文叫醒提示的语音文件名  
日文文件名：用于播放日文叫醒提示的语音文件名  
韩文文件名：用于播放韩文叫醒提示的语音文件名  
<span class="red">注：语音文件名需与实际存放在网关或服务器中的文件名完全一致，否则叫醒功能将无法播放对应的语音提示。</span>  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/118.png" alt=""/>

（2）话务台  
此区域用于配置话务台的相关业务参数。  
语音号码：PBX给话务台所配置的队列号码  
日服号码：话务台所配置的实体IP话机号码  
当前置忙号码：当话务台处于休息状态时，对应的话务台号码会显示在此处  
振铃策略：当有多个分机属于同一话务组时，来电时的振铃分配方式    
监听URL：用于通话监听功能的接口地址。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/119.png" alt=""/>


### 5、酒馆通讯连接
酒管通讯连接用于配置本系统（呼叫中心/计费系统）与外部酒店管理系统（PMS）之间的底层网络通信参数。  
通过建立此连接，系统可以与酒管系统进行数据交互，实现诸如：入住自动开通外线、退房自动锁定外线、客房状态实时同步等业务。正确配置通信参数是保障酒店前台与电话系统联动的前提。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/108.png" alt=""/>
<b>（1）界面功能说明</b>
"保存"按钮：位于页面左上角。填写或修改完所有参数后，必须点击此按钮配置才会生效。  
"启用"开关：控制该通讯连接的开启与关闭。  
通讯方式：选择与酒管系统对接的通信接口类型。  
连接类型：选择网络传输层协议。  
目标IP地址：酒管系统（PMS）服务器的 IP 地址。  
目标端口号：酒管系统监听通信的端口号。  
本地IP地址：本系统（呼叫中心）所在服务器的本地 IP 地址。  
本地端口号：本系统监听酒管系统回传数据的端口。  
<br /><br />  
<b>（2）常用操作指南</b>  
&emsp;<b>1）初次配置与对接流程</b>  
<b>获取参数：</b>向酒管系统供应商索取其服务器的 IP 地址 和 端口号，并确认其支持的连接类型（TCP 或 UDP）。  
<b>填写配置：</b>在本页面填入对应的目标 IP、目标端口，并选择正确的连接类型。  
<b>确认本地端口：</b>保持默认的本地端口 2556（除非该端口被占用，需联系开发人员修改）。  
<b>开启开关：</b>将"启用"开关拨至开启状态。  
<b>保存生效：</b>点击"保存"按钮。  
<b>验证联动：</b>联系酒店前台，进行一次“模拟退房”或“模拟入住”操作，观察电话系统是否能正确同步客房状态（如退房后拨打外线提示“权限不足”）。  
<br /><br />  
&emsp;<b>2）如何临时断开与酒管系统的连接</b>  
将"启用"开关拨至关闭状态，并点击"保存"。系统将停止向酒管系统发送或接收数据，但不会丢失已有的配置。  


### 6、酒馆接口参数
酒管接口参数用于定义本系统（呼叫中心/计费系统）与外部酒店管理系统（PMS）之间数据交互的具体格式和业务规则。  
通过配置传输编码、号码对应关系以及话单输出格式，系统可以确保话单数据、客房状态等准确无误地传递给酒管系统，从而实现入住自动开通、退房自动锁闭、迷你吧计费等联动功能。正确配置接口参数是保障酒店前台与电话系统数据一致性的核心前提。  
界面顶部为操作按钮与基础传输设置，主体区域包含“话单输出”、“入住/退房”、“换房”、“叫醒”、“房态迷你吧”等多个业务标签页。  
"保存"按钮：位于页面左上角。填写或修改完参数后，必须点击此按钮配置才会生效。  
基础传输设置：包括“传输编码”、“号码对应关系”、“号码前缀”以及“返回响应确认消息”勾选项。这些参数需根据酒管系统接口文档进行配置。  
业务标签页：点击不同的标签页，可切换配置不同业务场景（如话单输出、入住退房、叫醒等）下的接口参数。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/109.png" alt=""/><br /><br />  

### 7、业务参数
业务参数用于配置酒店计费业务中的核心费率、房态颜色映射、入住退房联动逻辑、叫醒重试规则以及电话消费限额。  
通过设置这些参数，系统可以灵活应对不同酒店的实际运营需求，确保最终生成的话单费用准确无误，并实现客房电话与酒管系统状态的高度自动化联动。  
（1）附加费/税费  
此模块为技术人员使用，所以不在这里进行解释页用于配置不同通话类型的附加费率和税费率。
附加费(%)：在原有通话费基础上额外收取的服务费比例。图中市话、国内长途、港澳台长途、国际长途、IP长途、本地声讯台、本地拨号上网、本地400/800及其他类型的附加费均设置为 0.15（即 15%）。  
税费(%)：在通话费及附加费基础上收取的税费比例。  
<span class="red">注：最终的话单费用 = 通话费 + 通话费×附加费率 + （通话费+附加费）×税费率。具体计算逻辑需与酒管系统确认一致。</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/110.png" alt=""/>

（2）房态设置  
此页用于定义系统中各种客房状态所对应的显示颜色，便于前台或管理人员直观识别。  
点击"添加"按钮可新增一条房态规则。  
也可点击颜色位置来修改对应的房态颜色。  
列表中展示了房态名称、代表颜色及其色值。  
点击对应记录右侧的【删除】按钮可移除该房态规则。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/111.png" alt=""/>

 
（3）入住/退房  
此标签页用于配置客人办理入住或退房时，系统自动执行的房态变更和分机权限变更规则。  
房态变化：  
入住：客人办理入住时，客房状态自动变更为指定状态（图中为 住脏房-OD）。  
退房：客人办理退房时，客房状态自动变更为指定状态（图中为 空脏房-VD）。  
夜审：夜审操作后客房状态变更为指定状态（图中为 住脏房-OD）。  
切换为：用于批量切换房态时的目标状态（图中为 空脏房-VD）。  
分机变化：  
入住：客人办理入住时，客房分机权限自动变更为指定级别。  
退房：客人办理退房时，客房分机权限自动变更为指定级别。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/112.png" alt=""/>


（4）叫醒  
此标签页用于配置叫醒服务失败时的重试规则。  
重试次数：叫醒失败后自动重试的次数，默认为 2 次。  
间隔时间(秒)：每次重试之间的等待时间，默认为 180 秒。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/113.png" alt=""/>


（5）电话限额  
此标签页用于配置客房电话的默认消费限额。  
默认电话限额(元)：当客房电话消费达到该金额时，系统将自动限制其呼出。  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/114.png" alt=""/>

## 八、系统设置
系统设置主要有以下功能（如下图所示）
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/81.png" alt=""/><br /><br />

### 1、管理员信息
   管理员信息功能有：新增管理员、删除管理员、批量设置和查询

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/82.png" alt=""/><br /><br />

（1）新增管理员  
电子邮箱建议填写；勾选管理员相关功能权限；设置好管理的员工信息  
设置好保存即可  
<span class="red">注意：管理员用户名不能重复创建；</span>  
<span class="red">管理员可设置不同数据权限，在话单查询及统计时，仅显示已选员工/话务类型的话单信息。</span>    
举例如下：  

<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/83.png" alt=""/><br /><br />


<span class="red">有使用话务台或中间件功能的客户</span>  
<span class="red">可选择新增管理员中的"普通用户"角色作为话务台/中间件客服登录账户</span>  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/84.png" alt=""/><br /><br />

（2）删除管理员  
勾选要删除的管理员，点击“删除”即可    
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/85.png" alt=""/><br /><br />
（3）批量设置  
勾选要设置的管理员，可以批量设置---数据权限的员工，设置好保存即可   
例如：  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/86.png" alt=""/><br /><br />

（4）查询管理员  
查询条件可以是：用户名或姓名  
<img src="/YFBDocument/content/assets/img/userGuide/6.0/manage/CH/87.png" alt=""/><br /><br />

### 2、固话信息库
此模块为技术人员使用，所以不在这里进行解释

### 3、手机信息库
此模块为技术人员使用，所以不在这里进行解释

### 4、数据库维护  
此模块为技术人员使用，所以不在这里进行解释
