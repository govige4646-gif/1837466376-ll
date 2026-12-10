local Windows = GameMain:GetMod("Windows");--先注册一个新的MOD模块
local tbWindow = Windows:CreateWindow("PrayerWindow");
--local Prayer = GameMain:GetMod("Prayer");


-- fixed interfaces.
function tbWindow:OnInit()
  print("PrayerWindow initializing!");
  self.window.contentPane =  UIPackage.CreateObject("Prayer", "PrayerWindow");--载入UI包里的窗口
  self.window.closeButton = self:GetChild("frame"):GetChild("n5");
  
  --声望值显示
  self.pop1 = self:GetChild("Txt_Pop1_Value");
  self.pop2 = self:GetChild("Txt_Pop2_Value");
  self.pop3 = self:GetChild("Txt_Pop3_Value");
  
  --声望值调整
  self.bt_pop1 = self:GetChild("Btn_Pop_1");
  --print("self.bt_pop1",self.bt_pop1);
  self.bt_pop2 = self:GetChild("Btn_Pop_2");
  self.bt_pop3 = self:GetChild("Btn_Pop_3");
  self.bt_pop4 = self:GetChild("Btn_Pop_4");
  self.bt_pop5 = self:GetChild("Btn_Pop_5");
  self.bt_pop6 = self:GetChild("Btn_Pop_6");
  --print("self.bt_pop1",self.bt_pop1);
  
  self.combo_school = self:GetChild("ComB_SchoolSelect");
  self.relation_input = self:GetChild("Input_Relation");
  self.relation_set = self:GetChild("RelationSelect");
  
  --self.bt_pop1.data = self;
  self.bt_pop1.data = self;
  self.bt_pop2.data = self;
  self.bt_pop3.data = self;
  self.bt_pop4.data = self;
  self.bt_pop5.data = self;
  self.bt_pop6.data = self;
  print("self.bt_pop1",self.bt_pop1);
  --self.bt_pop1.onClick:Add(On_Btn_Pop_1_Push);
  --self.bt_pop2.data = self;
  --self.bt_pop2.onClick:Add(On_Btn_Pop_2_Push);
  --self.bt_pop3.data = self;
 -- self.bt_pop3.onClick:Add(On_Btn_Pop_3_Push);
  self.bt_pop1.onClick:Add(On_Btn_Pop_Push);
  self.bt_pop2.onClick:Add(On_Btn_Pop_Push);
  self.bt_pop3.onClick:Add(On_Btn_Pop_Push);
  self.bt_pop4.onClick:Add(On_Btn_Pop_Push);
  self.bt_pop5.onClick:Add(On_Btn_Pop_Push);
  self.bt_pop6.onClick:Add(On_Btn_Pop_Push);
  
 
  
  --关系调整
  
  --self.relation = self:GetChild("Txt_RelationValue");
  self.relation_set.data = self;
  self.relation_set.onClick:Add(On_Btn_RelationSetup_Push);
  
  self.combo_school.data = self;
  self.combo_school.onChanged:Add(function ()
	print("combo_school changed!");
    self:UpdateRelation()
  end);
  self.window:Center();
  print("PrayerWindow init finish!");
end

function tbWindow:OnShowUpdate()
  print("PrayerWindow OnShowUpdate start!");

  self:UpdatePop();
  self:UpdateRelation();
  print("PrayerWindow OnShowUpdate finish!");
end

function tbWindow:OnShown()
  
end

function tbWindow:OnUpdate(dt)

end

-- 关闭窗口
function tbWindow:OnHide()
  self.relation_input.title = "0";
end

--更新声望值
function tbWindow:UpdatePop()
	print("PrayerWindow UpdatePop start !");
	SchoolMgr = CS.XiaWorld.SchoolMgr.Instance;
	
	self.pop1.text = SchoolMgr.GoodScore;
	self.pop2.text = SchoolMgr.BadScore;
	self.pop3.text = SchoolMgr.BaseScore;

	print("正道声望",SchoolMgr.GoodScore);
	print("邪道声望",SchoolMgr.BadScore)
	print("门派声望",SchoolMgr.BaseScore)

	print("PrayerWindow UpdatePop end !");
end

--更新关系值
function tbWindow:UpdateRelation()
	print("PrayerWindow UpdateRelation start !");
	self.combo_school = self:GetChild("ComB_SchoolSelect"); 
	self.relation = self:GetChild("Txt_RelationValue");
	local selectedSchool = self.combo_school.value;
	self.relation.text = CS.XiaWorld.SchoolMgr.Instance:GetSchoolRelation(selectedSchool);
	print(self.combo_school.text,"关系",self.relation.text);
	
	--print(self.combo_school.text)
	--print(self.combo_school)
	--print(self:GetChild("ComB_SchoolSelect"))
	--print(self.combo_school.value)
	--print(self.combo_school.text)
	--print(self.combo_school.title)
	print("PrayerWindow UpdateRelation end !");
end

function On_Btn_Pop_Push(context)
	print("On_Btn_Pop_Push !");
	print(context.sender.name);
	
	local self = context.sender.data;
	SchoolMgr = CS.XiaWorld.SchoolMgr.Instance;
	
	if(context.sender.name ==  "Btn_Pop_1") then
		SchoolMgr.GoodScore = SchoolMgr.GoodScore - 100;
	elseif (context.sender.name ==  "Btn_Pop_2") then
		SchoolMgr.BadScore = SchoolMgr.BadScore - 100;
	elseif (context.sender.name ==  "Btn_Pop_3") then
		SchoolMgr.BaseScore = SchoolMgr.BaseScore - 100;
	elseif (context.sender.name ==  "Btn_Pop_4") then
		SchoolMgr.GoodScore = SchoolMgr.GoodScore + 100;
	elseif (context.sender.name ==  "Btn_Pop_5") then
		SchoolMgr.BadScore = SchoolMgr.BadScore + 100;
	else
		SchoolMgr.BaseScore = SchoolMgr.BaseScore + 100;
	end
	--SchoolMgr.GoodScore = SchoolMgr.BaseScore - 500;
	self:UpdatePop();
end

function On_Btn_RelationSetup_Push(context)
	print("On_Btn_RelationSetup_Push !");
	local self = context.sender.data;
	local selectedSchool = self.combo_school.value;
	local setValue = self.relation_input.title;
	print("Change relation :",selectedSchool,"add ",setValue)
	CS.XiaWorld.SchoolMgr.Instance:AddSchoolRelation(selectedSchool,setValue)
	
	self:UpdateRelation();
end
