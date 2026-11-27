-- Загрузка библиотеки Rayfield (замени ссылку на актуальную, если нужно)
local Rayfield = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source'))()

-- Создание главного окна
local Window = Rayfield:CreateWindow({
    Name = "Executor Hub",
    LoadingTitle = "Загрузка...",
    LoadingSubtitle = "by User",
    Theme = "Default",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = "ExecutorConfig"
    },
    Discord = {
        Enabled = false,
        Invite = "noinvitelink",
        RememberJoins = true
    },
    KeySystem = false
})

-- ==================== ВКЛАДКА COMBAT ====================
local CombatTab = Window:CreateTab("COMBAT", 4483362458)

local CombatSection = CombatTab:CreateSection("Основное")

CombatTab:CreateToggle({
    Name = "Aimbot",
    CurrentValue = false,
    Flag = "AimbotToggle",
    Callback = function(Value)
        if Value then
            print("Aimbot включен (заготовка)")
            -- Здесь логика аимбота
        else
            print("Aimbot выключен")
        end
    end,
})

CombatTab:CreateSlider({
    Name = "FOV",
    Range = {0, 360},
    Increment = 1,
    Suffix = "°",
    CurrentValue = 90,
    Flag = "FOVSlider",
    Callback = function(Value)
        print("FOV изменен на:", Value)
    end,
})

CombatTab:CreateButton({
    Name = "Silent Aim",
    Callback = function()
        print("Silent Aim активирован (заготовка)")
    end,
})

-- ==================== ВКЛАДКА ESP ====================
local ESPTab = Window:CreateTab("ESP", 4483362458)

local ESPSection = ESPTab:CreateSection("Визуал")

ESPTab:CreateToggle({
    Name = "ESP Игроки",
    CurrentValue = false,
    Flag = "ESPPlayers",
    Callback = function(Value)
        if Value then
            print("ESP игроков включен (заготовка)")
            -- Здесь логика отрисовки
        else
            print("ESP игроков выключен")
        end
    end,
})

ESPTab:CreateToggle({
    Name = "ESP Предметы",
    CurrentValue = false,
    Flag = "ESPItems",
    Callback = function(Value)
        print("ESP предметов:", Value)
    end,
})

ESPTab:CreateColorPicker({
    Name = "Цвет ESP",
    Color = Color3.fromRGB(255, 0, 0),
    Flag = "ESPColor",
    Callback = function(Value)
        print("Цвет изменен")
    end,
})

-- ==================== ВКЛАДКА SETTINGS ====================
local SettingsTab = Window:CreateTab("SETTINGS", 4483362458)

local SettingsSection = SettingsTab:CreateSection("Управление скриптом")

-- Кнопка полной выгрузки
SettingsTab:CreateButton({
    Name = "Полная выгрузка скрипта",
    Callback = function()
        -- 1. Уведомление
        Rayfield:Notify({
            Title = "Выгрузка",
            Content = "Скрипт выгружается...",
            Duration = 2,
            Image = 4483362458,
        })
        
        -- 2. Уничтожение UI Rayfield (если поддерживается)
        pcall(function()
            if Rayfield.Destroy then
                Rayfield:Destroy()
            end
        end)
        
        -- 3. Очистка окружения (базовая)
        -- Внимание: getgenv() специфичен для executor'ов
        if getgenv then
            -- Удаляем переменные, которые мог создать этот скрипт
            getgenv().Rayfield = nil
            -- Добавь сюда другие переменные твоего скрипта
        end
        
        -- 4. Попытка остановить циклы (если использовались)
        -- Если ты использовал task.spawn или RunService, их нужно останавливать отдельно
        
        print("[Executor Hub] Скрипт выгружен.")
    end,
})

-- Кнопка перезагрузки (на всякий случай)
SettingsTab:CreateButton({
    Name = "Перезагрузить UI",
    Callback = function()
        -- Просто уведомление, так как полноценная перезагрузка требует перезапуска скрипта
        Rayfield:Notify({
            Title = "Инфо",
            Content = "Для перезагрузки выполни скрипт заново",
            Duration = 3,
            Image = 4483362458,
        })
    end,
})

-- Загрузка конфигурации (если включено сохранение)
Rayfield:LoadConfiguration()
