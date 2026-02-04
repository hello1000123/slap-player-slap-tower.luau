-- XOÁ TouchInterest TRONG SARA JINEUN PART → Không chết/không biến mất khi chạm
-- Giữ nguyên part để nhảy, chỉ nuke "phần chạm"

local function disableTouchOnDisappearParts()
    local count = 0
    
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") or obj:IsA("MeshPart") or obj:IsA("Part") then
            local nameReal = obj.Name
            local nameLower = obj.Name:lower()
            
            -- XOÁ NGUYÊN killpart / killbrick các kiểu (nếu còn)
            if nameLower:match("^killpart%-%d+$") 
            or nameLower:match("killpart") 
            or nameLower:match("killbrick") 
            or nameLower:match("instantkill") 
            or nameLower:match("kill") then
                obj:Destroy()
                count = count + 1
            end
            
            -- Với 사라지는 파트: XOÁ TouchInterest để disable .Touched
            if nameReal:match("사라지는 파트") or nameReal:match("사라지는") then
                local touch = obj:FindFirstChild("TouchInterest")
                if touch then
                    touch:Destroy()
                    count = count + 1
                end
                
                -- Bonus: Làm part an toàn hơn (nếu game dùng Transparency/CanCollide để kill)
                obj.CanCollide = true
                obj.Transparency = 0
                obj.CanTouch = true  -- Giữ để nhảy bình thường
            end
        end
    end
    
    print("ĐÃ XOÁ " .. count .. " TouchInterest / killpart. Giờ nhảy 사라지는 thoải mái, không chết!")
end

-- Chạy ngay 1 lần
disableTouchOnDisappearParts()

-- Nếu game respawn part/script liên tục (troll obby), bật loop này
--[[
spawn(function()
    while true do
        wait(1.2)  -- delay nhẹ tránh lag + anti-cheat
        disableTouchOnDisappearParts()
    end
end)
--]]
