--[[
    STR X - Loader Script
    هذا هو السكربت الرئيسي الذي يقوم بتحميل الوحدات الأخرى.
    هذا هو الرابط الذي ستشاركه مع الآخرين.
]]

-- == روابط المستودع الذي يحتوي على الملفات الفعلية (مستودع STR-X-Test) ==
local GuiModuleURL = "https://raw.githubusercontent.com/14ahmed1635-commits/STR-X-Test/refs/heads/main/GuiModule.lua"
local CoreLogicModuleURL = "https://raw.githubusercontent.com/14ahmed1635-commits/STR-X-Test/refs/heads/main/CoreLogicModule.lua"

-- == تحميل الوحدات ==
local GuiModule = loadstring(game:HttpGet(GuiModuleURL))()
local CoreLogicModule = loadstring(game:HttpGet(CoreLogicModuleURL))()

-- == الحصول على الإعدادات من CoreLogicModule ==
local settings = CoreLogicModule.GetSettings()

-- == بدء تشغيل السكربت وتمرير الإعدادات بشكل صحيح ==
GuiModule.Initialize(game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"), settings)
CoreLogicModule.Initialize(GuiModule.UpdateSuspicionBar)

warn("[+] STR X Script Loaded Successfully!")
