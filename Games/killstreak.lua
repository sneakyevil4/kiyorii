local players = game:GetService("Players")
local rs = game:GetService("RunService")
local lighting = game:GetService("Lighting")
local uis = game:GetService("UserInputService")
local lplr = players.LocalPlayer

local remotes = game:GetService("ReplicatedStorage"):WaitForChild("Remotes")
local combatRemote = remotes:WaitForChild("Combat")
local cosmeticsRemote = remotes:WaitForChild("Cosmetics")

local shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local config = require(shared:WaitForChild("Config"))
local combatMod = require(shared:WaitForChild("Combat"))
local items = require(shared:WaitForChild("Items"))

local client = lplr:WaitForChild("PlayerScripts"):WaitForChild("Client")
local movement = require(client:WaitForChild("Character"):WaitForChild("Movement"))
local interaction = require(client:WaitForChild("Combat"):WaitForChild("Interaction"))
local animator = require(client:WaitForChild("Character"):WaitForChild("CharacterAnimator"))

getgenv().KillstreakConfig = getgenv().KillstreakConfig or {}
local cfg = getgenv().KillstreakConfig
if cfg.KillAura == nil then cfg.KillAura = false end
if cfg.Range == nil then cfg.Range = 6 end
if cfg.MaxTargets == nil then cfg.MaxTargets = 5 end
if cfg.AttackCooldown == nil then cfg.AttackCooldown = 0.50 end
if cfg.ForceStrength == nil then cfg.ForceStrength = 1 end
if cfg.FriendCheck == nil then cfg.FriendCheck = false end
if cfg.TeamCheck == nil then cfg.TeamCheck = false end
if cfg.AttackFOV == nil then cfg.AttackFOV = 360 end
if cfg.Aimbot == nil then cfg.Aimbot = false end
if cfg.AimbotSmooth == nil then cfg.AimbotSmooth = 5 end
if cfg.AimbotFOV == nil then cfg.AimbotFOV = 360 end
if cfg.SpeedEnabled == nil then cfg.SpeedEnabled = false end
if cfg.SpeedMult == nil then cfg.SpeedMult = 2.5 end
if cfg.JumpEnabled == nil then cfg.JumpEnabled = false end
if cfg.JumpPower == nil then cfg.JumpPower = 50 end
if cfg.Spinbot == nil then cfg.Spinbot = false end
if cfg.SpinSpeed == nil then cfg.SpinSpeed = 30 end
if cfg.AutoSprint == nil then cfg.AutoSprint = false end
if cfg.FakeLevel == nil then cfg.FakeLevel = 1 end
if cfg.FakeLevelEnabled == nil then cfg.FakeLevelEnabled = false end
if cfg.FakeGold == nil then cfg.FakeGold = 0 end
if cfg.FakeGoldEnabled == nil then cfg.FakeGoldEnabled = false end
if cfg.Triggerbot == nil then cfg.Triggerbot = false end
if cfg.TriggerDelay == nil then cfg.TriggerDelay = 50 end
if cfg.TriggerTeamCheck == nil then cfg.TriggerTeamCheck = false end
if cfg.TriggerFOV == nil then cfg.TriggerFOV = 15 end
if cfg.ProjectileAura == nil then cfg.ProjectileAura = false end
if cfg.ProjectileRange == nil then cfg.ProjectileRange = 10 end
if cfg.ProjectileDelay == nil then cfg.ProjectileDelay = 150 end
if cfg.ESPEnabled == nil then cfg.ESPEnabled = false end
if cfg.ESPTeamCheck == nil then cfg.ESPTeamCheck = false end
if cfg.ESPShowTeam == nil then cfg.ESPShowTeam = false end
if cfg.ESPMaxDistance == nil then cfg.ESPMaxDistance = 1000 end
if cfg.ESPBox == nil then cfg.ESPBox = false end
if cfg.ESPBoxStyle == nil then cfg.ESPBoxStyle = "Corner" end
if cfg.ESPBoxColor == nil then cfg.ESPBoxColor = Color3.fromRGB(255, 25, 25) end
if cfg.ESPTracer == nil then cfg.ESPTracer = false end
if cfg.ESPTracerOrigin == nil then cfg.ESPTracerOrigin = "Bottom" end
if cfg.ESPTracerColor == nil then cfg.ESPTracerColor = Color3.fromRGB(255, 25, 25) end
if cfg.ESPName == nil then cfg.ESPName = false end
if cfg.ESPNameColor == nil then cfg.ESPNameColor = Color3.fromRGB(255, 255, 255) end
if cfg.ESPHealth == nil then cfg.ESPHealth = false end
if cfg.ESPDistance == nil then cfg.ESPDistance = false end
if cfg.ESPDistanceColor == nil then cfg.ESPDistanceColor = Color3.fromRGB(200, 200, 200) end
if cfg.ESPSkeleton == nil then cfg.ESPSkeleton = false end
if cfg.ESPSkeletonColor == nil then cfg.ESPSkeletonColor = Color3.fromRGB(255, 255, 255) end
if cfg.ESPChams == nil then cfg.ESPChams = false end
if cfg.ESPChamsFill == nil then cfg.ESPChamsFill = Color3.fromRGB(255, 0, 0) end
if cfg.ESPChamsOutline == nil then cfg.ESPChamsOutline = Color3.fromRGB(255, 255, 255) end
if cfg.ESPChamsFillTransparency == nil then cfg.ESPChamsFillTransparency = 0.5 end
if cfg.ESPChamsOutlineTransparency == nil then cfg.ESPChamsOutlineTransparency = 0 end
if cfg.AmbienceEnabled == nil then cfg.AmbienceEnabled = false end
if cfg.AmbienceColor == nil then cfg.AmbienceColor = Color3.fromRGB(255, 170, 210) end
if cfg.SkyEnabled == nil then cfg.SkyEnabled = false end
if cfg.SkyboxId == nil then cfg.SkyboxId = "" end
if cfg.FogEnabled == nil then cfg.FogEnabled = false end
if cfg.FogEnd == nil then cfg.FogEnd = 1000 end
if cfg.FogColor == nil then cfg.FogColor = Color3.fromRGB(180, 180, 180) end
if cfg.ClockTimeEnabled == nil then cfg.ClockTimeEnabled = false end
if cfg.ClockTime == nil then cfg.ClockTime = 14 end
if cfg.BrightnessEnabled == nil then cfg.BrightnessEnabled = false end
if cfg.Brightness == nil then cfg.Brightness = 2 end
if cfg.UIBlur == nil then cfg.UIBlur = true end
if cfg.AutoClaimQuests == nil then cfg.AutoClaimQuests = false end
if cfg.AutoClaimGroupReward == nil then cfg.AutoClaimGroupReward = false end
if cfg.Criticals == nil then cfg.Criticals = false end
if cfg.BunnyHop == nil then cfg.BunnyHop = false end
if cfg.Fly == nil then cfg.Fly = false end
if cfg.FlySpeed == nil then cfg.FlySpeed = 60 end
if cfg.KillAuraType == nil then cfg.KillAuraType = "Normal" end
if cfg.OrbitRadius == nil then cfg.OrbitRadius = 5 end
if cfg.WallCheck == nil then cfg.WallCheck = false end
if cfg.HitSound == nil then cfg.HitSound = false end
if cfg.HitSoundId == nil then cfg.HitSoundId = "rbxassetid://9119561046" end

for _, name in ipairs({"__ksConn", "__ksInputConn", "__ksJumpConn", "__ksNoclipConn", "__ksRenderConn", "__ksLoopConn", "__ksEspConn", "__ksChestEspConn"}) do
	if getgenv()[name] then
		pcall(function() getgenv()[name]:Disconnect() end)
		getgenv()[name] = nil
	end
end

do
	local pg = lplr:FindFirstChild("PlayerGui")
	if pg then
		for _, n in ipairs({"KillstreakUI", "RagebotStatusGui", "KillAuraStatusGui", "ChestTpGui", "SuperSuperNamedGui", "kiyorii_esp"}) do
			local old = pg:FindFirstChild(n)
			if old then old:Destroy() end
		end
	end
end

if not getgenv().__ksOldSpeedMult and type(movement.speedMult) == "function" then
	getgenv().__ksOldSpeedMult = movement.speedMult
end
if type(getgenv().__ksOldSpeedMult) == "function" then
	movement.speedMult = function(...)
		local base = getgenv().__ksOldSpeedMult(...)
		if cfg.SpeedEnabled then
			local mult = tonumber(cfg.SpeedMult) or 2.5
			if type(base) == "number" then
				return base * mult
			end
			return mult
		end
		return base
	end
end

local realStats = { Level = nil, Gold = nil }

local function saveRealStats()
	if realStats.Level == nil then
		realStats.Level = lplr:GetAttribute("Level")
	end
	if realStats.Gold == nil then
		realStats.Gold = lplr:GetAttribute("Gold")
	end
end

local function restoreRealStats()
	if not cfg.FakeLevelEnabled and realStats.Level ~= nil then
		pcall(function() lplr:SetAttribute("Level", realStats.Level) end)
	end
	if not cfg.FakeGoldEnabled and realStats.Gold ~= nil then
		pcall(function() lplr:SetAttribute("Gold", realStats.Gold) end)
	end
end

local function inSafeZone(x, y, z)
	local sz = config.SafeZone
	if not sz then return false end
	return y > sz.minY and (x - sz.x) ^ 2 + (z - sz.z) ^ 2 <= sz.radius * sz.radius
end

local function isWallBetween(fromPos, toPos)
	if not cfg.WallCheck then return false end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local char = lplr.Character
	params.FilterDescendantsInstances = char and { char } or {}
	local dir = toPos - fromPos
	if dir.Magnitude < 0.01 then return false end
	local result = workspace:Raycast(fromPos, dir, params)
	if not result then return false end
	local model = result.Instance:FindFirstAncestorOfClass("Model")
	if model then
		local hum = model:FindFirstChildOfClass("Humanoid")
		if hum then return false end
	end
	return true
end

local function isFriendUid(uid)
	if type(uid) ~= "number" or uid <= 0 then return false end
	local ok, result = pcall(function() return lplr:IsFriendsWith(uid) end)
	return ok and result == true
end

local function isTeammateUid(uid)
	if not uid then return false end
	local other = players:GetPlayerByUserId(uid)
	if not other or not lplr then return false end
	return lplr.Team ~= nil and other.Team ~= nil and lplr.Team == other.Team
end

local function getTargets(state, range, useTeamCheck)
	local out = {}
	local sx, sy, sz = state.x, state.y, state.z
	local yaw = state.yaw or 0
	local fov = tonumber(cfg.AttackFOV) or 360
	for _, target in animator.targets() do
		if target and not target.dead and target.uid ~= lplr.UserId then
			if not (cfg.FriendCheck and isFriendUid(target.uid)) then
				if not (useTeamCheck and isTeammateUid(target.uid)) then
					local dx = (target.x or 0) - sx
					local dy = (target.y or 0) - sy
					local dz = (target.z or 0) - sz
					local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
					if dist <= range and not inSafeZone(target.x or 0, target.y or 0, target.z or 0) then
						local okFov = true
						if fov < 360 then
							local angleTo = math.atan2(-(dx), -(dz))
							local diff = math.deg(math.abs((angleTo - yaw + math.pi) % (2 * math.pi) - math.pi))
							okFov = diff <= (fov / 2)
						end
						if okFov then
							out[#out + 1] = { target = target, dist = dist }
						end
					end
				end
			end
		end
	end
	table.sort(out, function(a, b) return a.dist < b.dist end)
	return out
end

local function attackTarget(target, overridePos)
	local state = movement.state
	if not state then return false end
	if movement.dead or (movement.frozen and movement.frozen()) then return false end
	local useX = (overridePos and overridePos.x) or state.x
	local useY = (overridePos and overridePos.y) or state.y
	local useZ = (overridePos and overridePos.z) or state.z
	if inSafeZone(useX, useY, useZ) then return false end

	local heldId = interaction.heldId() or 0
	local strength = tonumber(cfg.ForceStrength) or interaction.attackStrength()
	if strength <= 0 then strength = 1 end

	local fallDistance = state.fallDistance or 0
	local onGround = state.onGround == true
	local sprinting = state.sprinting == true
	local walkDist = state.walkDist or 0
	local walkDistO = state.walkDistO or 0
	local moved = walkDist - walkDistO
	local walkSpeed = (config.Physics and config.Physics.walkSpeed) or 0.1

	if cfg.Criticals then
		local char = lplr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum and hum.FloorMaterial ~= Enum.Material.Air then
			hum.Jump = true
			if movement.state then movement.state.wantJump = true end
		end
	end

	local flags = 0
	if fallDistance > 0 and not onGround then flags = flags + 1 end
	if sprinting then flags = flags + 2 end
	if onGround and moved < walkSpeed then flags = flags + 4 end
	if cfg.Criticals and (flags % 2) == 0 then
		flags = flags + 1
	end

	local maceFall = 0
	if heldId == items.MACE and fallDistance > 0 and not onGround and fallDistance > combatMod.SMASH_MIN_FALL then
		maceFall = fallDistance
	end

	local yaw = state.yaw or 0
	if overridePos then
		local dx = (target.x or 0) - useX
		local dz = (target.z or 0) - useZ
		yaw = math.atan2(-dx, -dz)
	end

	combatRemote:FireServer("attack", target.uid, strength, flags, yaw, heldId, interaction.clock or 0, maceFall, useX, useY, useZ)
	return true
end

local function getAimTarget(state, maxRange, fov, useTeamCheck)
	local best = nil
	local bestDist = math.huge
	local sx, sy, sz = state.x, state.y, state.z
	local yaw = state.yaw or 0
	for _, target in animator.targets() do
		if target and not target.dead and target.uid ~= lplr.UserId then
			if not (cfg.FriendCheck and isFriendUid(target.uid)) then
				if not (useTeamCheck and isTeammateUid(target.uid)) then
					local dx = (target.x or 0) - sx
					local dy = (target.y or 0) - sy
					local dz = (target.z or 0) - sz
					local dist = math.sqrt(dx * dx + dy * dy + dz * dz)
					if dist <= maxRange and not inSafeZone(target.x or 0, target.y or 0, target.z or 0) then
						local angleTo = math.atan2(-dx, -dz)
						local diff = math.deg(math.abs((angleTo - yaw + math.pi) % (2 * math.pi) - math.pi))
						if diff <= ((tonumber(fov) or 360) / 2) and dist < bestDist then
							bestDist = dist
							best = target
						end
					end
				end
			end
		end
	end
	return best
end

local function aimAtTarget(target)
	if not target then return end
	local state = movement.state
	if not state then return end
	local dx = (target.x or 0) - state.x
	local dy = ((target.y or 0) + 0.9) - (state.y + (state.eyeHeight or 1.62))
	local dz = (target.z or 0) - state.z
	local flat = math.sqrt(dx * dx + dz * dz)
	if flat < 0.001 then return end
	local wantYaw = math.atan2(-dx, -dz)
	local wantPitch = math.atan2(dy, flat)
	local smooth = math.max(1, tonumber(cfg.AimbotSmooth) or 5)
	local alpha = math.clamp(1 / smooth, 0.05, 1)
	local curYaw = state.yaw or 0
	local dyaw = (wantYaw - curYaw + math.pi) % (2 * math.pi) - math.pi
	state.yaw = curYaw + dyaw * alpha
	state.pitch = (state.pitch or 0) + (wantPitch - (state.pitch or 0)) * alpha
end

local lastAttackAt = 0
local lastTriggerAt = 0

local function playHitSound()
	if not cfg.HitSound then return end
	local id = tostring(cfg.HitSoundId or "")
	if id == "" then return end
	if not string.find(id, "rbxassetid://") then
		id = "rbxassetid://" .. id
	end
	local s = Instance.new("Sound")
	s.SoundId = id
	s.Volume = 2
	local parent = game:GetService("SoundService")
	local ok = pcall(function() s.Parent = parent end)
	if not ok or not s.Parent then
		pcall(function() s.Parent = workspace end)
	end
	pcall(function() s:Play() end)
	game:GetService("Debris"):AddItem(s, 2)
end

getgenv().__ksConn = rs.Heartbeat:Connect(function()
	local state = movement.state
	if not state then return end

	if cfg.Aimbot then
		local target = getAimTarget(state, math.min(tonumber(cfg.Range) or 6, 10), tonumber(cfg.AimbotFOV) or 360, cfg.TeamCheck)
		if target then
			aimAtTarget(target)
		end
	end

	local now = tick()

	if cfg.Triggerbot then
		if (now - lastTriggerAt) >= 0.5 then
			local triggerTarget = getAimTarget(state, math.min(tonumber(cfg.Range) or 6, 10), tonumber(cfg.TriggerFOV) or 15, cfg.TriggerTeamCheck)
			if triggerTarget and attackTarget(triggerTarget, nil) then
				lastTriggerAt = now
				playHitSound()
				if type(interaction.doSwing) == "function" then pcall(function() interaction.doSwing() end) end
			end
		end
	end

	if not cfg.KillAura then return end
	local cd = tonumber(cfg.AttackCooldown) or 0.5
	if (now - lastAttackAt) < cd then return end

	local range = math.min(tonumber(cfg.Range) or 6, 10)
	local targets
	if cfg.KillAuraType == "Teleport" or cfg.KillAuraType == "Underground" then
		targets = {}
		for _, target in ipairs(animator.targets()) do
			if target and not target.dead and target.uid ~= lplr.UserId then
				if not (cfg.FriendCheck and isFriendUid(target.uid)) and not (cfg.TeamCheck and isTeammateUid(target.uid)) then
					if not inSafeZone(target.x or 0, target.y or 0, target.z or 0) then
						local dx = (target.x or 0) - state.x
						local dy = (target.y or 0) - state.y
						local dz = (target.z or 0) - state.z
						local dist = math.sqrt(dx*dx + dy*dy + dz*dz)
						local hp = math.huge
						local p = players:GetPlayerByUserId(target.uid)
						if p and p.Character then
							local h = p.Character:FindFirstChildOfClass("Humanoid")
							if h then hp = h.Health end
						end
						targets[#targets+1] = { target = target, dist = dist, hp = hp }
					end
				end
			end
		end
		table.sort(targets, function(a,b)
			if a.hp == b.hp then return a.dist < b.dist end
			return a.hp < b.hp
		end)
	else
		targets = getTargets(state, range, cfg.TeamCheck)
	end
	if #targets == 0 then return end

	local maxTargets = math.max(1, math.floor(tonumber(cfg.MaxTargets) or 5))
	local hit = 0
	for _, entry in ipairs(targets) do
		if hit >= maxTargets then break end
		local blocked = false
		if cfg.WallCheck then
			local s = movement.state
			if s then
				blocked = isWallBetween(Vector3.new(s.x, s.y + (s.eyeHeight or 1.62), s.z), Vector3.new(entry.target.x or 0, (entry.target.y or 0) + 0.9, entry.target.z or 0))
			end
		end
		if not blocked and attackTarget(entry.target, nil) then
			hit = hit + 1
		end
	end
	if hit > 0 then
		lastAttackAt = now
		playHitSound()
		if type(interaction.doSwing) == "function" then pcall(function() interaction.doSwing() end) end
	end
end)

local spinAngle = 0
local orbitAngle = 0
local orbitTargetUid = nil
local oldLighting = {Brightness = lighting.Brightness, ClockTime = lighting.ClockTime, FogEnd = lighting.FogEnd, GlobalShadows = lighting.GlobalShadows, Ambient = lighting.Ambient, OutdoorAmbient = lighting.OutdoorAmbient, ColorShift_Top = lighting.ColorShift_Top}
local oldFov = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView
local skyObj = nil
local oldSky = nil

local function applySky()
	if cfg.SkyEnabled then
		if not oldSky then
			oldSky = lighting:FindFirstChildOfClass("Sky")
		end
		if not skyObj then
			skyObj = Instance.new("Sky")
			skyObj.Name = "kiyorii_sky"
		end
		local id = tostring(cfg.SkyboxId or "")
		local asset = id
		if id ~= "" and not string.find(id, "rbxassetid://") then
			asset = "rbxassetid://" .. id
		end
		if asset ~= "" then
			skyObj.SkyboxBk = asset
			skyObj.SkyboxDn = asset
			skyObj.SkyboxFt = asset
			skyObj.SkyboxLf = asset
			skyObj.SkyboxRt = asset
			skyObj.SkyboxUp = asset
		end
		skyObj.SunTextureId = ""
		skyObj.MoonTextureId = ""
		for _, v in ipairs(lighting:GetChildren()) do
			if v:IsA("Sky") and v ~= skyObj then
				v.Parent = nil
			end
		end
		skyObj.Parent = lighting
	else
		pcall(function()
			if skyObj then skyObj.Parent = nil end
			if oldSky and oldSky.Parent ~= lighting then oldSky.Parent = lighting end
		end)
	end
end

local function applyAmbience()
	if cfg.AmbienceEnabled then
		lighting.Ambient = cfg.AmbienceColor
		lighting.OutdoorAmbient = cfg.AmbienceColor
		lighting.ColorShift_Top = cfg.AmbienceColor
	else
		lighting.Ambient = oldLighting.Ambient
		lighting.OutdoorAmbient = oldLighting.OutdoorAmbient
		lighting.ColorShift_Top = oldLighting.ColorShift_Top
	end
end

local function applyJump()
	local char = lplr.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	if cfg.JumpEnabled then
		local power = tonumber(cfg.JumpPower) or 50
		if hum.UseJumpPower ~= false then
			hum.JumpPower = power
		else
			hum.JumpHeight = math.clamp(power / 3, 1, 100)
		end
	end
end

local flyBV = nil
local flyBG = nil

local function stopFly()
	if flyBV then pcall(function() flyBV:Destroy() end) flyBV = nil end
	if flyBG then pcall(function() flyBG:Destroy() end) flyBG = nil end
end

getgenv().__ksRenderConn = rs.RenderStepped:Connect(function(dt)
	if cfg.Fly then
		local char = lplr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local cam = workspace.CurrentCamera
		if hrp and hum and cam then
			if not flyBV or not flyBV.Parent then
				flyBV = Instance.new("BodyVelocity")
				flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
				flyBV.Velocity = Vector3.zero
				flyBV.Parent = hrp
			end
			if not flyBG or not flyBG.Parent then
				flyBG = Instance.new("BodyGyro")
				flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
				flyBG.P = 9e4
				flyBG.Parent = hrp
			end
			local dir = Vector3.zero
			local cf = cam.CFrame
			local function keyDown(key)
				local ok, down = pcall(function()
					return UserInputService:IsKeyDown(key)
				end)
				return ok and down == true
			end
			if keyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
			if keyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
			if keyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
			if keyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
			if keyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0,1,0) end
			if keyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3.new(0,1,0) end
			local speed = tonumber(cfg.FlySpeed) or 60
			flyBV.Velocity = dir.Magnitude > 0 and dir.Unit * speed or Vector3.zero
			flyBG.CFrame = cf
			hum.PlatformStand = true
		end
	else
		if flyBV or flyBG then
			stopFly()
			local char = lplr.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum then hum.PlatformStand = false end
		end
	end
	if cfg.Spinbot then
		local char = lplr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			spinAngle = spinAngle + (tonumber(cfg.SpinSpeed) or 30) * dt * 10
			hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.rad(spinAngle), 0)
		end
	end

	local cam = workspace.CurrentCamera
	if cam and cfg.FOVEnabled then
		cam.FieldOfView = tonumber(cfg.FOV) or 100
	end

	if cfg.ClockTimeEnabled then
		lighting.ClockTime = tonumber(cfg.ClockTime) or 14
	end
	if cfg.BrightnessEnabled then
		lighting.Brightness = tonumber(cfg.Brightness) or 2
	end
	if cfg.FogEnabled then
		lighting.FogEnd = tonumber(cfg.FogEnd) or 1000
		lighting.FogColor = cfg.FogColor
	else
		lighting.FogEnd = oldLighting.FogEnd
	end

	if cfg.AutoSprint and movement.state then
		movement.state.sprinting = true
	end

	if cfg.BunnyHop then
		local char = lplr.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local moving = false
		if hum then
			moving = hum.MoveDirection.Magnitude > 0.1
		end
		if moving and hum then
			hum.Jump = true
		end
		if moving and movement.state and movement.state.onGround then
			movement.state.wantJump = true
		end
	end

		if cfg.KillAura and cfg.KillAuraType ~= "Normal" then
		local state = movement.state
		local char = lplr.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if state and hrp and hum and hum.Health > 0 and not movement.dead then
			local mode = cfg.KillAuraType
			local targets = {}
			if mode == "Teleport" or mode == "Underground" then
				for _, target in ipairs(animator.targets()) do
					if target and not target.dead and target.uid ~= lplr.UserId then
						if not (cfg.FriendCheck and isFriendUid(target.uid)) and not (cfg.TeamCheck and isTeammateUid(target.uid)) then
							local dx = (target.x or 0) - state.x
							local dy = (target.y or 0) - state.y
							local dz = (target.z or 0) - state.z
							local dist = math.sqrt(dx*dx + dy*dy + dz*dz)
							if not inSafeZone(target.x or 0, target.y or 0, target.z or 0) then
								local hp = math.huge
								local p = players:GetPlayerByUserId(target.uid)
								if p and p.Character then
									local h = p.Character:FindFirstChildOfClass("Humanoid")
									if h then hp = h.Health end
								end
								targets[#targets+1] = { target = target, dist = dist, hp = hp }
							end
						end
					end
				end
				table.sort(targets, function(a,b)
					if a.hp == b.hp then return a.dist < b.dist end
					return a.hp < b.hp
				end)
			else
				targets = getTargets(state, math.min(tonumber(cfg.Range) or 6, 10), cfg.TeamCheck)
			end

			local t = targets[1] and targets[1].target
			if t and not t.dead then
				local moving = hum.MoveDirection.Magnitude > 0.1
				if not (mode ~= "Orbit" and moving) then
					local targetPos
					local lookAt = Vector3.new(t.x or 0, (t.y or 0) + 0.9, t.z or 0)
					if mode == "Orbit" then
						orbitAngle = orbitAngle + dt * 6
						local radius = math.clamp(tonumber(cfg.OrbitRadius) or 5, 2, 5)
						local ox = (t.x or 0) + math.cos(orbitAngle) * radius
						local oz = (t.z or 0) + math.sin(orbitAngle) * radius
						targetPos = Vector3.new(ox, (t.y or 0), oz)
					elseif mode == "Teleport" then
						targetPos = Vector3.new(t.x or 0, (t.y or 0) + 3, t.z or 0)
					else
						targetPos = Vector3.new(t.x or 0, (t.y or 0) - 4, t.z or 0)
					end

					local ok = pcall(function()
						hrp.CFrame = CFrame.new(targetPos, lookAt)
						hrp.AssemblyLinearVelocity = Vector3.zero
					end)
					if ok then
						state.x = targetPos.X
						state.y = targetPos.Y
						state.z = targetPos.Z
						local dx = lookAt.X - targetPos.X
						local dz = lookAt.Z - targetPos.Z
						state.yaw = math.atan2(-dx, -dz)
						local flat = math.sqrt(dx*dx + dz*dz)
						state.pitch = flat > 0 and math.atan2(lookAt.Y - (state.y + (state.eyeHeight or 1.62)), flat) or 0
						state.fallDistance = 0
					end
				end
			end
		end
	end
end)

local function applyFakeLevel()
	if not cfg.FakeLevelEnabled then return end
	local level = math.floor(tonumber(cfg.FakeLevel) or 1)
	pcall(function() lplr:SetAttribute("Level", level) end)
end

local function applyFakeGold()
	if not cfg.FakeGoldEnabled then return end
	local gold = math.floor(tonumber(cfg.FakeGold) or 0)
	pcall(function() lplr:SetAttribute("Gold", gold) end)
end

local questsMod = nil
pcall(function()
	questsMod = require(shared:WaitForChild("Quests"))
end)

local function getCurrentQuests()
	if not questsMod then return nil end
	local ok, data = pcall(function()
		return questsMod.decode(lplr:GetAttribute("Quests"))
	end)
	if not ok or not data then return nil end
	local serverNow = workspace:GetServerTimeNow()
	for _, period in ipairs(questsMod.PERIODS or {}) do
		if data[period] and questsMod.periodId and questsMod.freshPart then
			local okId, id = pcall(function() return questsMod.periodId(period, serverNow) end)
			if okId and data[period].id ~= id then
				local okFresh, fresh = pcall(function() return questsMod.freshPart(period, serverNow) end)
				if okFresh and fresh then
					data[period] = fresh
				end
			end
		end
	end
	return data
end

local function claimReadyQuests()
	if not questsMod or not remotes then return end
	local data = getCurrentQuests()
	if not data then return end
	for _, quest in ipairs(questsMod.LIST or {}) do
		local claimed = data[quest.period] and data[quest.period].claimed and data[quest.period].claimed[quest.key]
		local progress = 0
		pcall(function() progress = questsMod.progress(data, quest) end)
		if not claimed and progress >= (quest.goal or math.huge) then
			pcall(function()
				remotes.Quests:InvokeServer("claim", quest.key)
			end)
			task.wait(0.35)
		end
	end
end

local LoopToken = {}
getgenv().__ksLoopToken = LoopToken
task.spawn(function()
	while getgenv().__ksLoopToken == LoopToken do
		pcall(applyFakeLevel)
		pcall(applyFakeGold)
		pcall(applyJump)
		task.wait(0.5)
	end
end)

task.spawn(function()
	while getgenv().__ksLoopToken == LoopToken do
		if cfg.AutoClaimQuests then
			pcall(claimReadyQuests)
		end
		task.wait(2)
	end
end)

task.spawn(function()
	while getgenv().__ksLoopToken == LoopToken do
		if cfg.AutoClaimGroupReward then
			pcall(function()
				if lplr:GetAttribute("GroupReward") ~= true then
					remotes.GroupReward:InvokeServer("claim")
				end
			end)
		end
		task.wait(5)
	end
end)

local esp = {
	objects = {},
	highlights = {},
	connections = {},
}

local function canUseDrawing()
	local ok = pcall(function()
		local d = Drawing.new("Line")
		d:Remove()
	end)
	return ok
end

local drawingOk = canUseDrawing()

local function newDrawing(kind, props)
	if not drawingOk then return nil end
	local ok, obj = pcall(function() return Drawing.new(kind) end)
	if not ok or not obj then return nil end
	for k, v in pairs(props or {}) do
		pcall(function() obj[k] = v end)
	end
	return obj
end

local function removeDrawing(obj)
	if obj then
		pcall(function() obj:Remove() end)
	end
end

local function createEsp(player)
	if player == lplr then return end
	if esp.objects[player] then return end

	local box = {
		TopLeft = newDrawing("Line", {Visible=false, Thickness=1}),
		TopRight = newDrawing("Line", {Visible=false, Thickness=1}),
		BottomLeft = newDrawing("Line", {Visible=false, Thickness=1}),
		BottomRight = newDrawing("Line", {Visible=false, Thickness=1}),
		Left = newDrawing("Line", {Visible=false, Thickness=1}),
		Right = newDrawing("Line", {Visible=false, Thickness=1}),
		Top = newDrawing("Line", {Visible=false, Thickness=1}),
		Bottom = newDrawing("Line", {Visible=false, Thickness=1}),
	}
	local tracer = newDrawing("Line", {Visible=false, Thickness=1})
	local nameText = newDrawing("Text", {Visible=false, Center=true, Outline=true, Size=14})
	local distText = newDrawing("Text", {Visible=false, Center=true, Outline=true, Size=13})
	local healthOutline = newDrawing("Square", {Visible=false, Filled=false, Thickness=1, Color=Color3.fromRGB(0,0,0)})
	local healthFill = newDrawing("Square", {Visible=false, Filled=true})
	local healthText = newDrawing("Text", {Visible=false, Center=true, Outline=true, Size=12})

	local skeleton = {}
	local boneNames = {"HeadUpper","UpperLower","LeftShoulder","LeftUpper","LeftLower","RightShoulder","RightUpper","RightLower","LeftHip","LeftUpperLeg","LeftLowerLeg","RightHip","RightUpperLeg","RightLowerLeg"}
	for _, n in ipairs(boneNames) do
		skeleton[n] = newDrawing("Line", {Visible=false, Thickness=1.5})
	end

	local highlight = Instance.new("Highlight")
	highlight.Enabled = false
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = game:GetService("CoreGui")

	esp.objects[player] = {
		box = box,
		tracer = tracer,
		name = nameText,
		distance = distText,
		healthOutline = healthOutline,
		healthFill = healthFill,
		healthText = healthText,
		skeleton = skeleton,
	}
	esp.highlights[player] = highlight
end

local function removeEsp(player)
	local obj = esp.objects[player]
	if obj then
		for _, line in pairs(obj.box) do removeDrawing(line) end
		removeDrawing(obj.tracer)
		removeDrawing(obj.name)
		removeDrawing(obj.distance)
		removeDrawing(obj.healthOutline)
		removeDrawing(obj.healthFill)
		removeDrawing(obj.healthText)
		for _, line in pairs(obj.skeleton) do removeDrawing(line) end
		esp.objects[player] = nil
	end
	local hl = esp.highlights[player]
	if hl then
		pcall(function() hl:Destroy() end)
		esp.highlights[player] = nil
	end
end

local function hideEsp(obj)
	if not obj then return end
	for _, line in pairs(obj.box) do if line then line.Visible = false end end
	if obj.tracer then obj.tracer.Visible = false end
	if obj.name then obj.name.Visible = false end
	if obj.distance then obj.distance.Visible = false end
	if obj.healthOutline then obj.healthOutline.Visible = false end
	if obj.healthFill then obj.healthFill.Visible = false end
	if obj.healthText then obj.healthText.Visible = false end
	for _, line in pairs(obj.skeleton) do if line then line.Visible = false end end
end

local function getTracerOrigin()
	local origin = cfg.ESPTracerOrigin
	local vp = workspace.CurrentCamera.ViewportSize
	if origin == "Top" then
		return Vector2.new(vp.X / 2, 0)
	elseif origin == "Mouse" then
		local pos = uis:GetMouseLocation()
		return Vector2.new(pos.X, pos.Y)
	elseif origin == "Center" then
		return Vector2.new(vp.X / 2, vp.Y / 2)
	end
	return Vector2.new(vp.X / 2, vp.Y)
end

local function worldToScreen(pos)
	local v, on = workspace.CurrentCamera:WorldToViewportPoint(pos)
	return Vector2.new(v.X, v.Y), on, v.Z
end

local function isEnemy(player)
	if lplr.Team ~= nil and player.Team ~= nil then
		return player.Team ~= lplr.Team
	end
	return true
end

local function getBones(character)
	local head = character:FindFirstChild("Head")
	local upper = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	local lower = character:FindFirstChild("LowerTorso") or upper
	if not head or not upper then return nil end
	return {
		Head = head,
		UpperTorso = upper,
		LowerTorso = lower,
		LeftUpperArm = character:FindFirstChild("LeftUpperArm") or character:FindFirstChild("Left Arm"),
		LeftLowerArm = character:FindFirstChild("LeftLowerArm") or character:FindFirstChild("Left Arm"),
		LeftHand = character:FindFirstChild("LeftHand") or character:FindFirstChild("Left Arm"),
		RightUpperArm = character:FindFirstChild("RightUpperArm") or character:FindFirstChild("Right Arm"),
		RightLowerArm = character:FindFirstChild("RightLowerArm") or character:FindFirstChild("Right Arm"),
		RightHand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm"),
		LeftUpperLeg = character:FindFirstChild("LeftUpperLeg") or character:FindFirstChild("Left Leg"),
		LeftLowerLeg = character:FindFirstChild("LeftLowerLeg") or character:FindFirstChild("Left Leg"),
		LeftFoot = character:FindFirstChild("LeftFoot") or character:FindFirstChild("Left Leg"),
		RightUpperLeg = character:FindFirstChild("RightUpperLeg") or character:FindFirstChild("Right Leg"),
		RightLowerLeg = character:FindFirstChild("RightLowerLeg") or character:FindFirstChild("Right Leg"),
		RightFoot = character:FindFirstChild("RightFoot") or character:FindFirstChild("Right Leg"),
	}
end

local function drawBone(fromPart, toPart, line)
	if not line then return end
	if not fromPart or not toPart then line.Visible = false return end
	local a, onA, zA = worldToScreen(fromPart.Position)
	local b, onB, zB = worldToScreen(toPart.Position)
	if not (onA and onB and zA > 0 and zB > 0) then
		line.Visible = false
		return
	end
	line.From = a
	line.To = b
	line.Visible = true
end

local function updateEsp(player)
	local obj = esp.objects[player]
	local hl = esp.highlights[player]
	if not obj then return end

	if not cfg.ESPEnabled then
		hideEsp(obj)
		if hl then hl.Enabled = false end
		return
	end

	local character = player.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if not character or not hum or not root or hum.Health <= 0 then
		hideEsp(obj)
		if hl then hl.Enabled = false end
		return
	end

	local enemy = isEnemy(player)
	if cfg.ESPTeamCheck and (not enemy) and not cfg.ESPShowTeam then
		hideEsp(obj)
		if hl then hl.Enabled = false end
		return
	end

	local cam = workspace.CurrentCamera
	local distance = (root.Position - cam.CFrame.Position).Magnitude
	if distance > (tonumber(cfg.ESPMaxDistance) or 1000) then
		hideEsp(obj)
		if hl then hl.Enabled = false end
		return
	end

	local rootPos, onScreen, z = worldToScreen(root.Position)
	if not onScreen or z <= 0 then
		hideEsp(obj)
		if hl then hl.Enabled = false end
		return
	end

	local headPos = worldToScreen((root.CFrame * CFrame.new(0, 3, 0)).Position)
	local footPos = worldToScreen((root.CFrame * CFrame.new(0, -3, 0)).Position)
	local height = math.abs(footPos.Y - headPos.Y)
	local width = height * 0.6
	local boxPos = Vector2.new(rootPos.X - width / 2, rootPos.Y - height / 2)

	local color = enemy and cfg.ESPBoxColor or Color3.fromRGB(25, 255, 25)
	local nameColor = enemy and cfg.ESPNameColor or Color3.fromRGB(25, 255, 25)
	local tracerColor = enemy and cfg.ESPTracerColor or Color3.fromRGB(25, 255, 25)

	if cfg.ESPBox then
		if cfg.ESPBoxStyle == "Full" then
			obj.box.Left.From = boxPos
			obj.box.Left.To = boxPos + Vector2.new(0, height)
			obj.box.Right.From = boxPos + Vector2.new(width, 0)
			obj.box.Right.To = boxPos + Vector2.new(width, height)
			obj.box.Top.From = boxPos
			obj.box.Top.To = boxPos + Vector2.new(width, 0)
			obj.box.Bottom.From = boxPos + Vector2.new(0, height)
			obj.box.Bottom.To = boxPos + Vector2.new(width, height)
			for _, k in ipairs({"Left","Right","Top","Bottom"}) do
				obj.box[k].Color = color
				obj.box[k].Visible = true
			end
			for _, k in ipairs({"TopLeft","TopRight","BottomLeft","BottomRight"}) do
				obj.box[k].Visible = false
			end
		else
			local c = width * 0.22
			obj.box.TopLeft.From = boxPos
			obj.box.TopLeft.To = boxPos + Vector2.new(c, 0)
			obj.box.TopRight.From = boxPos + Vector2.new(width, 0)
			obj.box.TopRight.To = boxPos + Vector2.new(width - c, 0)
			obj.box.BottomLeft.From = boxPos + Vector2.new(0, height)
			obj.box.BottomLeft.To = boxPos + Vector2.new(c, height)
			obj.box.BottomRight.From = boxPos + Vector2.new(width, height)
			obj.box.BottomRight.To = boxPos + Vector2.new(width - c, height)
			obj.box.Left.From = boxPos
			obj.box.Left.To = boxPos + Vector2.new(0, c)
			obj.box.Right.From = boxPos + Vector2.new(width, 0)
			obj.box.Right.To = boxPos + Vector2.new(width, c)
			obj.box.Top.From = boxPos + Vector2.new(0, height)
			obj.box.Top.To = boxPos + Vector2.new(0, height - c)
			obj.box.Bottom.From = boxPos + Vector2.new(width, height)
			obj.box.Bottom.To = boxPos + Vector2.new(width, height - c)
			for _, line in pairs(obj.box) do
				line.Color = color
				line.Visible = true
			end
		end
	else
		for _, line in pairs(obj.box) do line.Visible = false end
	end

	if cfg.ESPTracer and obj.tracer then
		obj.tracer.From = getTracerOrigin()
		obj.tracer.To = rootPos
		obj.tracer.Color = tracerColor
		obj.tracer.Visible = true
	elseif obj.tracer then
		obj.tracer.Visible = false
	end

	if cfg.ESPName and obj.name then
		obj.name.Text = player.DisplayName
		obj.name.Position = Vector2.new(rootPos.X, boxPos.Y - 16)
		obj.name.Color = nameColor
		obj.name.Visible = true
	elseif obj.name then
		obj.name.Visible = false
	end

	if cfg.ESPDistance and obj.distance then
		obj.distance.Text = string.format("%d studs", math.floor(distance))
		obj.distance.Position = Vector2.new(rootPos.X, boxPos.Y + height + 2)
		obj.distance.Color = cfg.ESPDistanceColor
		obj.distance.Visible = true
	elseif obj.distance then
		obj.distance.Visible = false
	end

	if cfg.ESPHealth and obj.healthOutline and obj.healthFill then
		local hp = hum.Health
		local maxHp = math.max(hum.MaxHealth, 1)
		local ratio = math.clamp(hp / maxHp, 0, 1)
		local barX = boxPos.X - 6
		obj.healthOutline.Position = Vector2.new(barX, boxPos.Y)
		obj.healthOutline.Size = Vector2.new(3, height)
		obj.healthOutline.Visible = true
		obj.healthFill.Size = Vector2.new(2, height * ratio)
		obj.healthFill.Position = Vector2.new(barX + 1, boxPos.Y + (height * (1 - ratio)))
		obj.healthFill.Color = Color3.fromRGB(255 - (255 * ratio), 255 * ratio, 0)
		obj.healthFill.Visible = true
		if obj.healthText then
			obj.healthText.Text = tostring(math.floor(hp))
			obj.healthText.Position = Vector2.new(barX - 10, boxPos.Y + (height * (1 - ratio)) - 6)
			obj.healthText.Color = Color3.fromRGB(255, 255, 255)
			obj.healthText.Visible = true
		end
	else
		if obj.healthOutline then obj.healthOutline.Visible = false end
		if obj.healthFill then obj.healthFill.Visible = false end
		if obj.healthText then obj.healthText.Visible = false end
	end

	if cfg.ESPSkeleton then
		local bones = getBones(character)
		if bones then
			drawBone(bones.Head, bones.UpperTorso, obj.skeleton.HeadUpper)
			drawBone(bones.UpperTorso, bones.LowerTorso, obj.skeleton.UpperLower)
			drawBone(bones.UpperTorso, bones.LeftUpperArm, obj.skeleton.LeftShoulder)
			drawBone(bones.LeftUpperArm, bones.LeftLowerArm, obj.skeleton.LeftUpper)
			drawBone(bones.LeftLowerArm, bones.LeftHand, obj.skeleton.LeftLower)
			drawBone(bones.UpperTorso, bones.RightUpperArm, obj.skeleton.RightShoulder)
			drawBone(bones.RightUpperArm, bones.RightLowerArm, obj.skeleton.RightUpper)
			drawBone(bones.RightLowerArm, bones.RightHand, obj.skeleton.RightLower)
			drawBone(bones.LowerTorso, bones.LeftUpperLeg, obj.skeleton.LeftHip)
			drawBone(bones.LeftUpperLeg, bones.LeftLowerLeg, obj.skeleton.LeftUpperLeg)
			drawBone(bones.LeftLowerLeg, bones.LeftFoot, obj.skeleton.LeftLowerLeg)
			drawBone(bones.LowerTorso, bones.RightUpperLeg, obj.skeleton.RightHip)
			drawBone(bones.RightUpperLeg, bones.RightLowerLeg, obj.skeleton.RightUpperLeg)
			drawBone(bones.RightLowerLeg, bones.RightFoot, obj.skeleton.RightLowerLeg)
			for _, line in pairs(obj.skeleton) do
				if line and line.Visible then
					line.Color = cfg.ESPSkeletonColor
				end
			end
		else
			for _, line in pairs(obj.skeleton) do line.Visible = false end
		end
	else
		for _, line in pairs(obj.skeleton) do line.Visible = false end
	end

	if hl then
		if cfg.ESPChams then
			hl.Parent = character
			hl.FillColor = cfg.ESPChamsFill
			hl.OutlineColor = cfg.ESPChamsOutline
			hl.FillTransparency = cfg.ESPChamsFillTransparency
			hl.OutlineTransparency = cfg.ESPChamsOutlineTransparency
			hl.Enabled = true
		else
			hl.Enabled = false
		end
	end
end

local function clearAllEsp()
	for player, _ in pairs(esp.objects) do
		removeEsp(player)
	end
end

for _, player in ipairs(players:GetPlayers()) do
	if player ~= lplr then
		createEsp(player)
	end
end

table.insert(esp.connections, players.PlayerAdded:Connect(function(player)
	if player ~= lplr then
		createEsp(player)
	end
end))

table.insert(esp.connections, players.PlayerRemoving:Connect(function(player)
	removeEsp(player)
end))

getgenv().__ksEspConn = rs.RenderStepped:Connect(function()
	for _, player in ipairs(players:GetPlayers()) do
		if player ~= lplr then
			if not esp.objects[player] then
				createEsp(player)
			end
			updateEsp(player)
		end
	end
end)

local cosmeticDefs = {
	helmet = {
		{id="gladiator",name="Gladiator Helmet"},{id="warden",name="Warden Helmet"},{id="sentinel",name="Sentinel Helmet"},{id="voidguard",name="Voidguard Helmet"},{id="dragonhead",name="Ender Dragon Head"},{id="glacite",name="Glacite Golem Head"},{id="blaze",name="Blaze Head"},{id="snowman",name="Snowman Head"},{id="villager",name="Villager Head"},{id="pig",name="Pig Head"},{id="zombie",name="Zombie Head"},{id="skeleton",name="Skeleton Skull"},{id="enderman",name="Enderman Head"},{id="spider",name="Spider Head"},{id="molten",name="Molten Core"},{id="watcher",name="The Watcher"},{id="lantern",name="Jack o' Flame"},{id="glitch",name="Glitch Monitor"},{id="galaxy",name="Galaxy Cube"},{id="stormhead",name="Thundercloud"},{id="strawhat",name="Straw Hat"},{id="icecrown",name="Ice Crown"},{id="grinchhead",name="Grinch Head"},{id="antlers",name="Reindeer Antlers"},{id="santahat",name="Christmas Hat"}
	},
	cloak = {
		{id="moonrise",name="Moonrise Cloak"},{id="sakura",name="Sakura Cloak"},{id="sunset",name="Sunset Cloak"},{id="frost",name="Frost Cloak"},{id="crown",name="Crown Cloak"},{id="diamond",name="Diamond Cloak"},{id="eclipse",name="Eclipse Cloak"},{id="peaks",name="Peaks Cloak"},{id="printstreamcloak",name="Printstream Cloak"},{id="godcape",name="God Cape"},{id="inferno",name="Inferno Cloak"},{id="thunder",name="Thunder Cloak"},{id="pulse",name="Pulse Cloak"},{id="orbit",name="Orbit Cloak"},{id="chroma",name="Chroma Cloak"},{id="santacape",name="Santa Claus Cape"},{id="icebergcape",name="Iceberg Cape"},{id="cocoacape",name="Cocoa Cape"}
	},
	wings = {
		{id="crimsondemon",name="Dragon Wings"},{id="graydemon",name="Gray Wings"},{id="demon",name="Red Wings"},{id="raven",name="Raven Wings"},{id="angel",name="Angel Wings"},{id="butterfly",name="Monarch Wings"},{id="fairy",name="Fairy Wings"},{id="phoenix",name="Phoenix Wings"},{id="sakurademon",name="Sakura Demon Wings"},{id="snowwings",name="Snow Wings"},{id="frostshard",name="Frost Wings"},{id="angeldemon",name="God Wings"}
	}
}

local function nameToId(kind, display)
	if display == "None" then return nil end
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		if item.name == display then return item.id end
	end
	return display
end

local function idToName(kind, id)
	if not id or id == "" then return "None" end
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		if item.id == id then return item.name end
	end
	return id
end

local function namesFor(kind)
	local out = {"None"}
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		out[#out + 1] = item.name
	end
	return out
end

local function equipCosmetic(kind, idOrNil)
	local attr = ({helmet="CosHelmet", cloak="CosCloak", wings="CosWings"})[kind]
	if attr then
		pcall(function() lplr:SetAttribute(attr, idOrNil) end)
	end
	pcall(function()
		cosmeticsRemote:FireServer("equip", kind, idOrNil)
	end)
	task.delay(0.2, function()
		if attr then
			pcall(function() lplr:SetAttribute(attr, idOrNil) end)
		end
	end)
end

local function unlockAllCosmetics()
	local all = {}
	for _, kind in ipairs({"helmet", "cloak", "wings"}) do
		for _, item in ipairs(cosmeticDefs[kind]) do
			all[#all + 1] = item.id
		end
	end
	local owned = "," .. table.concat(all, ",") .. ","
	pcall(function() lplr:SetAttribute("Owned", owned) end)
	pcall(function() lplr:SetAttribute("Exclusives", owned) end)
end

local cosmeticDefs = {
	helmet = {
		{id="gladiator",name="Gladiator Helmet"},{id="warden",name="Warden Helmet"},{id="sentinel",name="Sentinel Helmet"},{id="voidguard",name="Voidguard Helmet"},{id="dragonhead",name="Ender Dragon Head"},{id="glacite",name="Glacite Golem Head"},{id="blaze",name="Blaze Head"},{id="snowman",name="Snowman Head"},{id="villager",name="Villager Head"},{id="pig",name="Pig Head"},{id="zombie",name="Zombie Head"},{id="skeleton",name="Skeleton Skull"},{id="enderman",name="Enderman Head"},{id="spider",name="Spider Head"},{id="molten",name="Molten Core"},{id="watcher",name="The Watcher"},{id="lantern",name="Jack o' Flame"},{id="glitch",name="Glitch Monitor"},{id="galaxy",name="Galaxy Cube"},{id="stormhead",name="Thundercloud"},{id="strawhat",name="Straw Hat"},{id="icecrown",name="Ice Crown"},{id="grinchhead",name="Grinch Head"},{id="antlers",name="Reindeer Antlers"},{id="santahat",name="Christmas Hat"}
	},
	cloak = {
		{id="moonrise",name="Moonrise Cloak"},{id="sakura",name="Sakura Cloak"},{id="sunset",name="Sunset Cloak"},{id="frost",name="Frost Cloak"},{id="crown",name="Crown Cloak"},{id="diamond",name="Diamond Cloak"},{id="eclipse",name="Eclipse Cloak"},{id="peaks",name="Peaks Cloak"},{id="printstreamcloak",name="Printstream Cloak"},{id="godcape",name="God Cape"},{id="inferno",name="Inferno Cloak"},{id="thunder",name="Thunder Cloak"},{id="pulse",name="Pulse Cloak"},{id="orbit",name="Orbit Cloak"},{id="chroma",name="Chroma Cloak"},{id="santacape",name="Santa Claus Cape"},{id="icebergcape",name="Iceberg Cape"},{id="cocoacape",name="Cocoa Cape"}
	},
	wings = {
		{id="crimsondemon",name="Dragon Wings"},{id="graydemon",name="Gray Wings"},{id="demon",name="Red Wings"},{id="raven",name="Raven Wings"},{id="angel",name="Angel Wings"},{id="butterfly",name="Monarch Wings"},{id="fairy",name="Fairy Wings"},{id="phoenix",name="Phoenix Wings"},{id="sakurademon",name="Sakura Demon Wings"},{id="snowwings",name="Snow Wings"},{id="frostshard",name="Frost Wings"},{id="angeldemon",name="God Wings"}
	}
}

local function nameToId(kind, display)
	if display == "None" then return nil end
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		if item.name == display then return item.id end
	end
	return display
end

local function idToName(kind, id)
	if not id or id == "" then return "None" end
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		if item.id == id then return item.name end
	end
	return id
end

local function namesFor(kind)
	local out = {"None"}
	for _, item in ipairs(cosmeticDefs[kind] or {}) do
		out[#out + 1] = item.name
	end
	return out
end

local function equipCosmetic(kind, idOrNil)
	local attr = ({helmet="CosHelmet", cloak="CosCloak", wings="CosWings"})[kind]
	if attr then
		pcall(function() lplr:SetAttribute(attr, idOrNil) end)
	end
	pcall(function()
		cosmeticsRemote:FireServer("equip", kind, idOrNil)
	end)
	task.delay(0.2, function()
		if attr then
			pcall(function() lplr:SetAttribute(attr, idOrNil) end)
		end
	end)
end

local function unlockAllCosmetics()
	local all = {}
	for _, kind in ipairs({"helmet", "cloak", "wings"}) do
		for _, item in ipairs(cosmeticDefs[kind]) do
			all[#all + 1] = item.id
		end
	end
	local owned = "," .. table.concat(all, ",") .. ","
	pcall(function() lplr:SetAttribute("Owned", owned) end)
	pcall(function() lplr:SetAttribute("Exclusives", owned) end)
end

local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

Library.ShowCustomCursor = false

local Window = Library:CreateWindow({
	Title = "kiyorii",
	Footer = "Killstreak FFA",
	NotifySide = "Right",
	ShowCustomCursor = false,
	Center = true,
	AutoShow = true,
	ToggleKeybind = Enum.KeyCode.RightShift,
})

local Tabs = {
	Combat = Window:AddTab("Combat", "swords"),
	Misc = Window:AddTab("Misc", "package"),
	Visual = Window:AddTab("Visual", "eye"),
	Movement = Window:AddTab("Movement", "user"),
	World = Window:AddTab("World", "globe"),
	Settings = Window:AddTab("Settings", "settings"),
}

local CombatMain = Tabs.Combat:AddLeftGroupbox("Kill Aura", "swords")
CombatMain:AddToggle("KillAura", { Text = "Kill Aura", Default = cfg.KillAura, Callback = function(Value) cfg.KillAura = Value end })
local KillAuraSettings = CombatMain:AddDependencyBox()
KillAuraSettings:AddToggle("TeamCheck", { Text = "Team Check", Default = cfg.TeamCheck, Callback = function(Value) cfg.TeamCheck = Value end })
KillAuraSettings:AddToggle("FriendCheck", { Text = "Friend Check", Default = cfg.FriendCheck, Callback = function(Value) cfg.FriendCheck = Value end })
KillAuraSettings:AddToggle("Criticals", { Text = "Criticals", Default = cfg.Criticals, Callback = function(Value) cfg.Criticals = Value end })
KillAuraSettings:AddDropdown("KillAuraType", { Text = "Type", Values = {"Normal","Orbit","Teleport","Underground"}, Default = cfg.KillAuraType, Callback = function(Value) cfg.KillAuraType = Value end })
KillAuraSettings:AddSlider("OrbitRadius", { Text = "Orbit Radius", Default = cfg.OrbitRadius, Min = 2, Max = 5, Rounding = 1, Callback = function(Value) cfg.OrbitRadius = Value end })
KillAuraSettings:AddToggle("WallCheck", { Text = "Wall Check", Default = cfg.WallCheck, Callback = function(Value) cfg.WallCheck = Value end })
KillAuraSettings:AddSlider("Range", { Text = "Range", Default = cfg.Range, Min = 1, Max = 10, Rounding = 1, Callback = function(Value) cfg.Range = Value end })
KillAuraSettings:AddSlider("AttackFOV", { Text = "Attack FOV", Default = cfg.AttackFOV, Min = 1, Max = 360, Rounding = 0, Callback = function(Value) cfg.AttackFOV = Value end })
KillAuraSettings:AddSlider("MaxTargets", { Text = "Max Targets", Default = cfg.MaxTargets, Min = 1, Max = 10, Rounding = 0, Callback = function(Value) cfg.MaxTargets = Value end })
KillAuraSettings:AddSlider("AttackCooldown", { Text = "Attack Cooldown", Default = cfg.AttackCooldown, Min = 0, Max = 2, Rounding = 2, Callback = function(Value) cfg.AttackCooldown = Value end })
KillAuraSettings:AddSlider("ForceStrength", { Text = "Force Strength", Default = cfg.ForceStrength, Min = 0, Max = 1, Rounding = 2, Callback = function(Value) cfg.ForceStrength = Value end })
KillAuraSettings:SetupDependencies({ { Toggles.KillAura, true } })

local AimBox = Tabs.Combat:AddRightGroupbox("Aimbot", "crosshair")
AimBox:AddToggle("Aimbot", { Text = "Aimbot", Default = cfg.Aimbot, Callback = function(Value) cfg.Aimbot = Value end }):AddKeyPicker("AimbotKey", { Default = "None", SyncToggleState = true, Mode = "Toggle", Text = "Aimbot", NoUI = false })
local AimSettings = AimBox:AddDependencyBox()
AimSettings:AddSlider("AimbotFOV", { Text = "Aimbot FOV", Default = cfg.AimbotFOV, Min = 1, Max = 360, Rounding = 0, Callback = function(Value) cfg.AimbotFOV = Value end })
AimSettings:AddSlider("AimbotSmooth", { Text = "Smoothness", Default = cfg.AimbotSmooth, Min = 1, Max = 20, Rounding = 0, Callback = function(Value) cfg.AimbotSmooth = Value end })
AimSettings:SetupDependencies({ { Toggles.Aimbot, true } })

local TriggerBox = Tabs.Combat:AddLeftGroupbox("Triggerbot", "mouse-pointer-click")
TriggerBox:AddToggle("Triggerbot", { Text = "Triggerbot", Default = cfg.Triggerbot, Callback = function(Value) cfg.Triggerbot = Value end }):AddKeyPicker("TriggerbotKey", { Default = "None", SyncToggleState = true, Mode = "Toggle", Text = "Triggerbot", NoUI = false })
local TriggerSettings = TriggerBox:AddDependencyBox()
TriggerSettings:AddToggle("TriggerTeamCheck", { Text = "Team Check", Default = cfg.TriggerTeamCheck, Callback = function(Value) cfg.TriggerTeamCheck = Value end })

TriggerSettings:AddSlider("TriggerFOV", { Text = "Trigger FOV", Default = cfg.TriggerFOV, Min = 1, Max = 60, Rounding = 0, Callback = function(Value) cfg.TriggerFOV = Value end })
TriggerSettings:SetupDependencies({ { Toggles.Triggerbot, true } })

local VisualFake = Tabs.Visual:AddLeftGroupbox("Fake Stats", "user")
VisualFake:AddToggle("FakeLevelEnabled", { Text = "Fake Level", Default = cfg.FakeLevelEnabled, Callback = function(Value) cfg.FakeLevelEnabled = Value if Value then saveRealStats() applyFakeLevel() else restoreRealStats() end end })
VisualFake:AddInput("FakeLevel", { Text = "Level", Default = tostring(cfg.FakeLevel), Numeric = true, Finished = true, Callback = function(Value) cfg.FakeLevel = math.floor(tonumber(Value) or cfg.FakeLevel or 1) if cfg.FakeLevelEnabled then applyFakeLevel() end end })
VisualFake:AddToggle("FakeGoldEnabled", { Text = "Fake Gold", Default = cfg.FakeGoldEnabled, Callback = function(Value) cfg.FakeGoldEnabled = Value if Value then saveRealStats() applyFakeGold() else restoreRealStats() end end })
VisualFake:AddInput("FakeGold", { Text = "Gold", Default = tostring(cfg.FakeGold), Numeric = true, Finished = true, Callback = function(Value) cfg.FakeGold = math.floor(tonumber(Value) or cfg.FakeGold or 0) if cfg.FakeGoldEnabled then applyFakeGold() end end })

local EspBox = Tabs.Visual:AddRightGroupbox("ESP", "eye")
EspBox:AddToggle("ESPEnabled", { Text = "Enabled", Default = cfg.ESPEnabled, Callback = function(Value) cfg.ESPEnabled = Value end })
local EspSettings = EspBox:AddDependencyBox()
EspSettings:AddToggle("ESPTeamCheck", { Text = "Team Check", Default = cfg.ESPTeamCheck, Callback = function(Value) cfg.ESPTeamCheck = Value end })
EspSettings:AddToggle("ESPShowTeam", { Text = "Show Team", Default = cfg.ESPShowTeam, Callback = function(Value) cfg.ESPShowTeam = Value end })
EspSettings:AddSlider("ESPMaxDistance", { Text = "Max Distance", Default = cfg.ESPMaxDistance, Min = 100, Max = 5000, Rounding = 0, Callback = function(Value) cfg.ESPMaxDistance = Value end })
EspSettings:AddToggle("ESPBox", { Text = "Box", Default = cfg.ESPBox, Callback = function(Value) cfg.ESPBox = Value end })
EspSettings:AddDropdown("ESPBoxStyle", { Text = "Box Style", Values = {"Corner","Full"}, Default = cfg.ESPBoxStyle, Callback = function(Value) cfg.ESPBoxStyle = Value end })
EspSettings:AddLabel("Box Color"):AddColorPicker("ESPBoxColor", { Default = cfg.ESPBoxColor, Title = "Box Color", Callback = function(Value) cfg.ESPBoxColor = Value end })
EspSettings:AddToggle("ESPName", { Text = "Name", Default = cfg.ESPName, Callback = function(Value) cfg.ESPName = Value end })
EspSettings:AddLabel("Name Color"):AddColorPicker("ESPNameColor", { Default = cfg.ESPNameColor, Title = "Name Color", Callback = function(Value) cfg.ESPNameColor = Value end })
EspSettings:AddToggle("ESPHealth", { Text = "Health Bar", Default = cfg.ESPHealth, Callback = function(Value) cfg.ESPHealth = Value end })
EspSettings:AddToggle("ESPDistance", { Text = "Distance", Default = cfg.ESPDistance, Callback = function(Value) cfg.ESPDistance = Value end })
EspSettings:AddLabel("Distance Color"):AddColorPicker("ESPDistanceColor", { Default = cfg.ESPDistanceColor, Title = "Distance Color", Callback = function(Value) cfg.ESPDistanceColor = Value end })
EspSettings:AddToggle("ESPTracer", { Text = "Tracer", Default = cfg.ESPTracer, Callback = function(Value) cfg.ESPTracer = Value end })
EspSettings:AddDropdown("ESPTracerOrigin", { Text = "Tracer Origin", Values = {"Bottom","Top","Mouse","Center"}, Default = cfg.ESPTracerOrigin, Callback = function(Value) cfg.ESPTracerOrigin = Value end })
EspSettings:AddLabel("Tracer Color"):AddColorPicker("ESPTracerColor", { Default = cfg.ESPTracerColor, Title = "Tracer Color", Callback = function(Value) cfg.ESPTracerColor = Value end })
EspSettings:AddToggle("ESPSkeleton", { Text = "Skeleton", Default = cfg.ESPSkeleton, Callback = function(Value) cfg.ESPSkeleton = Value end })
EspSettings:AddLabel("Skeleton Color"):AddColorPicker("ESPSkeletonColor", { Default = cfg.ESPSkeletonColor, Title = "Skeleton Color", Callback = function(Value) cfg.ESPSkeletonColor = Value end })
EspSettings:AddToggle("ESPChams", { Text = "Chams", Default = cfg.ESPChams, Callback = function(Value) cfg.ESPChams = Value end })
EspSettings:AddLabel("Chams Fill"):AddColorPicker("ESPChamsFill", { Default = cfg.ESPChamsFill, Title = "Chams Fill", Callback = function(Value) cfg.ESPChamsFill = Value end })
EspSettings:AddLabel("Chams Outline"):AddColorPicker("ESPChamsOutline", { Default = cfg.ESPChamsOutline, Title = "Chams Outline", Callback = function(Value) cfg.ESPChamsOutline = Value end })
EspSettings:AddSlider("ESPChamsFillTransparency", { Text = "Chams Fill Transparency", Default = cfg.ESPChamsFillTransparency, Min = 0, Max = 1, Rounding = 2, Callback = function(Value) cfg.ESPChamsFillTransparency = Value end })
EspSettings:AddSlider("ESPChamsOutlineTransparency", { Text = "Chams Outline Transparency", Default = cfg.ESPChamsOutlineTransparency, Min = 0, Max = 1, Rounding = 2, Callback = function(Value) cfg.ESPChamsOutlineTransparency = Value end })
EspSettings:SetupDependencies({ { Toggles.ESPEnabled, true } })

local MoveBox = Tabs.Movement:AddLeftGroupbox("Movement", "zap")
MoveBox:AddToggle("SpeedEnabled", { Text = "Speed", Default = cfg.SpeedEnabled, Callback = function(Value) cfg.SpeedEnabled = Value end })
MoveBox:AddSlider("SpeedMult", { Text = "Speed Mult", Default = cfg.SpeedMult, Min = 1, Max = 10, Rounding = 1, Callback = function(Value) cfg.SpeedMult = Value end })
MoveBox:AddToggle("AutoSprint", { Text = "Auto Sprint", Default = cfg.AutoSprint, Callback = function(Value) cfg.AutoSprint = Value end })
MoveBox:AddToggle("Spinbot", { Text = "Spinbot", Default = cfg.Spinbot, Callback = function(Value) cfg.Spinbot = Value end })
MoveBox:AddSlider("SpinSpeed", { Text = "Spin Speed", Default = cfg.SpinSpeed, Min = 1, Max = 100, Rounding = 0, Callback = function(Value) cfg.SpinSpeed = Value end })
MoveBox:AddToggle("JumpEnabled", { Text = "Jump Boost", Default = cfg.JumpEnabled, Callback = function(Value) cfg.JumpEnabled = Value end })
MoveBox:AddSlider("JumpPower", { Text = "Jump Power", Default = cfg.JumpPower, Min = 1, Max = 200, Rounding = 0, Callback = function(Value) cfg.JumpPower = Value end })
MoveBox:AddToggle("BunnyHop", { Text = "Bunny Hop", Default = cfg.BunnyHop, Callback = function(Value) cfg.BunnyHop = Value end })
MoveBox:AddToggle("Fly", { Text = "Fly", Default = cfg.Fly, Callback = function(Value) cfg.Fly = Value if not Value then stopFly() local char=lplr.Character local hum=char and char:FindFirstChildOfClass("Humanoid") if hum then hum.PlatformStand=false end end end })
MoveBox:AddSlider("FlySpeed", { Text = "Fly Speed", Default = cfg.FlySpeed, Min = 10, Max = 300, Rounding = 0, Callback = function(Value) cfg.FlySpeed = Value end })

local WorldBox = Tabs.World:AddLeftGroupbox("World", "globe")
WorldBox:AddToggle("AmbienceEnabled", { Text = "Ambience", Default = cfg.AmbienceEnabled, Callback = function(Value) cfg.AmbienceEnabled = Value applyAmbience() end })
WorldBox:AddLabel("Ambience Color"):AddColorPicker("AmbienceColor", { Default = cfg.AmbienceColor, Title = "Ambience Color", Callback = function(Value) cfg.AmbienceColor = Value if cfg.AmbienceEnabled then applyAmbience() end end })
WorldBox:AddToggle("SkyEnabled", { Text = "Custom Sky", Default = cfg.SkyEnabled, Callback = function(Value) cfg.SkyEnabled = Value applySky() end })
WorldBox:AddDropdown("SkyPreset", { Text = "Sky Preset", Values = {"None","Pink","Space","Sunset","Night","Ocean"}, Default = "None", Callback = function(Value)
	local ids = {
		None = "",
		Pink = "rbxassetid://271042516",
		Space = "rbxassetid://159454299",
		Sunset = "rbxassetid://600830446",
		Night = "rbxassetid://48020371",
		Ocean = "rbxassetid://1012890",
	}
	cfg.SkyboxId = ids[Value] or ""
	if Options.SkyboxId then Options.SkyboxId:SetValue(cfg.SkyboxId) end
	if cfg.SkyEnabled then applySky() end
end })
WorldBox:AddInput("SkyboxId", { Text = "Skybox Asset ID", Default = tostring(cfg.SkyboxId), Numeric = false, Finished = true, Placeholder = "rbxassetid://...", Callback = function(Value) cfg.SkyboxId = Value if cfg.SkyEnabled then applySky() end end })
WorldBox:AddToggle("FogEnabled", { Text = "Fog", Default = cfg.FogEnabled, Callback = function(Value) cfg.FogEnabled = Value if not Value then lighting.FogEnd = oldLighting.FogEnd end end })
WorldBox:AddSlider("FogEnd", { Text = "Fog End", Default = cfg.FogEnd, Min = 50, Max = 100000, Rounding = 0, Callback = function(Value) cfg.FogEnd = Value end })
WorldBox:AddLabel("Fog Color"):AddColorPicker("FogColor", { Default = cfg.FogColor, Title = "Fog Color", Callback = function(Value) cfg.FogColor = Value end })
WorldBox:AddToggle("ClockTimeEnabled", { Text = "Clock Time", Default = cfg.ClockTimeEnabled, Callback = function(Value) cfg.ClockTimeEnabled = Value if not Value then lighting.ClockTime = oldLighting.ClockTime end end })
WorldBox:AddSlider("ClockTime", { Text = "Time", Default = cfg.ClockTime, Min = 0, Max = 24, Rounding = 1, Callback = function(Value) cfg.ClockTime = Value end })
WorldBox:AddToggle("BrightnessEnabled", { Text = "Brightness", Default = cfg.BrightnessEnabled, Callback = function(Value) cfg.BrightnessEnabled = Value if not Value then lighting.Brightness = oldLighting.Brightness end end })
WorldBox:AddSlider("Brightness", { Text = "Brightness Value", Default = cfg.Brightness, Min = 0, Max = 10, Rounding = 1, Callback = function(Value) cfg.Brightness = Value end })

local MiscAuto = Tabs.Misc:AddRightGroupbox("Auto", "gift")
MiscAuto:AddToggle("AutoClaimQuests", { Text = "Auto Claim Quests", Default = cfg.AutoClaimQuests, Callback = function(Value) cfg.AutoClaimQuests = Value end })
MiscAuto:AddToggle("AutoClaimGroupReward", { Text = "Auto Claim Group Reward", Default = cfg.AutoClaimGroupReward, Callback = function(Value) cfg.AutoClaimGroupReward = Value end })
MiscAuto:AddToggle("HitSound", { Text = "Hit Sound", Default = cfg.HitSound, Callback = function(Value) cfg.HitSound = Value end })
MiscAuto:AddInput("HitSoundId", { Text = "Hit Sound ID", Default = tostring(cfg.HitSoundId), Numeric = false, Finished = true, Placeholder = "rbxassetid://...", Callback = function(Value) cfg.HitSoundId = Value end })

local MiscBox = Tabs.Misc:AddLeftGroupbox("Cosmetics", "shirt")
MiscBox:AddDropdown("HelmetSelect", { Text = "Hat / Skin", Values = namesFor("helmet"), Default = idToName("helmet", lplr:GetAttribute("CosHelmet")), Callback = function(Value) equipCosmetic("helmet", nameToId("helmet", Value)) end })
MiscBox:AddDropdown("CloakSelect", { Text = "Cape", Values = namesFor("cloak"), Default = idToName("cloak", lplr:GetAttribute("CosCloak")), Callback = function(Value) equipCosmetic("cloak", nameToId("cloak", Value)) end })
MiscBox:AddDropdown("WingsSelect", { Text = "Wings", Values = namesFor("wings"), Default = idToName("wings", lplr:GetAttribute("CosWings")), Callback = function(Value) equipCosmetic("wings", nameToId("wings", Value)) end })
MiscBox:AddButton({ Text = "Unequip All", Func = function() equipCosmetic("helmet", nil) equipCosmetic("cloak", nil) equipCosmetic("wings", nil) end })
MiscBox:AddButton({ Text = "Unlock All Cosmetics", Func = function() unlockAllCosmetics() end })

local CommunityGroup = Tabs.Settings:AddLeftGroupbox("Community Configs", "users")
local communityConfigs = {
	["[RAGE] Dragon"] = {
		objects = {
			{idx="UIBlur",type="Toggle",value=true},
			{idx="FakeGoldEnabled",type="Toggle",value=false},
			{idx="TriggerTeamCheck",type="Toggle",value=false},
			{idx="Criticals",type="Toggle",value=true},
			{idx="Triggerbot",type="Toggle",value=false},
			{idx="ESPHealth",type="Toggle",value=false},
			{idx="AutoClaimQuests",type="Toggle",value=false},
			{idx="ESPTeamCheck",type="Toggle",value=false},
			{idx="ESPChams",type="Toggle",value=false},
			{idx="FogEnabled",type="Toggle",value=false},
			{idx="AutoClaimGroupReward",type="Toggle",value=false},
			{idx="FakeLevelEnabled",type="Toggle",value=false},
			{idx="ESPEnabled",type="Toggle",value=false},
			{idx="AmbienceEnabled",type="Toggle",value=true},
			{idx="ESPShowTeam",type="Toggle",value=false},
			{idx="AutoSprint",type="Toggle",value=true},
			{idx="ESPTracer",type="Toggle",value=false},
			{idx="FriendCheck",type="Toggle",value=true},
			{idx="JumpEnabled",type="Toggle",value=false},
			{idx="BunnyHop",type="Toggle",value=true},
			{idx="Spinbot",type="Toggle",value=true},
			{idx="SpeedEnabled",type="Toggle",value=true},
			{idx="ESPName",type="Toggle",value=false},
			{idx="Aimbot",type="Toggle",value=false},
			{idx="ClockTimeEnabled",type="Toggle",value=true},
			{idx="ESPSkeleton",type="Toggle",value=false},
			{idx="KillAura",type="Toggle",value=true},
			{idx="ESPDistance",type="Toggle",value=false},
			{idx="TeamCheck",type="Toggle",value=true},
			{idx="ESPBox",type="Toggle",value=false},
			{idx="SkyEnabled",type="Toggle",value=true},
			{idx="BrightnessEnabled",type="Toggle",value=false},
			{idx="ESPChamsOutlineTransparency",type="Slider",value="0"},
			{idx="ESPTracerOrigin",type="Dropdown",value="Bottom"},
			{idx="MaxTargets",type="Slider",value="5"},
			{idx="AttackCooldown",type="Slider",value="0.48"},
			{idx="AimbotFOV",type="Slider",value="360"},
			{idx="ESPChamsFillTransparency",type="Slider",value="0.5"},
			{idx="CloakSelect",type="Dropdown",value="Inferno Cloak"},
			{idx="FakeGold",type="Input",text="0"},
			{idx="ForceStrength",type="Slider",value="1"},
			{idx="ClockTime",type="Slider",value="24"},
			{idx="TriggerFOV",type="Slider",value="15"},
			{idx="FogEnd",type="Slider",value="1000"},
			{idx="WingsSelect",type="Dropdown",value="Dragon Wings"},
			{idx="AttackFOV",type="Slider",value="360"},
			{idx="SkyboxId",type="Input",text=""},
			{idx="ESPBoxStyle",type="Dropdown",value="Corner"},
			{idx="SpeedMult",type="Slider",value="2.6"},
			{idx="AimbotSmooth",type="Slider",value="5"},
			{idx="HelmetSelect",type="Dropdown",value="None"},
			{idx="Brightness",type="Slider",value="2"},
			{idx="SpinSpeed",type="Slider",value="100"},
			{idx="ESPMaxDistance",type="Slider",value="1000"},
			{idx="JumpPower",type="Slider",value="50"},
			{idx="Range",type="Slider",value="10"},
			{idx="FakeLevel",type="Input",text="1"},
		}
	}
}

local function applyCommunityConfig(name)
	local cfgData = communityConfigs[name]
	if not cfgData or not cfgData.objects then return end
	for _, obj in ipairs(cfgData.objects) do
		if obj.type == "Toggle" then
			local tgl = Toggles[obj.idx]
			if tgl and tgl.SetValue then
				tgl:SetValue(obj.value)
			end
		elseif obj.type == "Slider" then
			local opt = Options[obj.idx]
			if opt and opt.SetValue then
				opt:SetValue(tonumber(obj.value) or obj.value)
			end
		elseif obj.type == "Dropdown" then
			local opt = Options[obj.idx]
			if opt and opt.SetValue then
				opt:SetValue(obj.value)
			end
		elseif obj.type == "Input" then
			local opt = Options[obj.idx]
			if opt and opt.SetValue then
				opt:SetValue(obj.text or obj.value or "")
			end
		end
	end
end

communityConfigs["[LEGIT] Dragon"] = {
	objects = {
		{idx="ESPSkeleton",type="Toggle",value=false},
		{idx="ESPDistance",type="Toggle",value=false},
		{idx="WallCheck",type="Toggle",value=false},
		{idx="AutoClaimGroupReward",type="Toggle",value=true},
		{idx="HitSound",type="Toggle",value=false},
		{idx="JumpEnabled",type="Toggle",value=false},
		{idx="ESPName",type="Toggle",value=false},
		{idx="TeamCheck",type="Toggle",value=true},
		{idx="ESPBox",type="Toggle",value=false},
		{idx="SkyEnabled",type="Toggle",value=false},
		{idx="FakeGoldEnabled",type="Toggle",value=false},
		{idx="Criticals",type="Toggle",value=false},
		{idx="Triggerbot",type="Toggle",value=false},
		{idx="AutoClaimQuests",type="Toggle",value=true},
		{idx="FogEnabled",type="Toggle",value=false},
		{idx="FakeLevelEnabled",type="Toggle",value=false},
		{idx="Fly",type="Toggle",value=false},
		{idx="ESPShowTeam",type="Toggle",value=false},
		{idx="UIBlur",type="Toggle",value=true},
		{idx="ESPTracer",type="Toggle",value=false},
		{idx="FriendCheck",type="Toggle",value=true},
		{idx="ESPChams",type="Toggle",value=false},
		{idx="BunnyHop",type="Toggle",value=false},
		{idx="Spinbot",type="Toggle",value=false},
		{idx="TriggerTeamCheck",type="Toggle",value=false},
		{idx="ESPTeamCheck",type="Toggle",value=false},
		{idx="Aimbot",type="Toggle",value=false},
		{idx="ClockTimeEnabled",type="Toggle",value=false},
		{idx="ESPHealth",type="Toggle",value=false},
		{idx="KillAura",type="Toggle",value=true},
		{idx="AmbienceEnabled",type="Toggle",value=false},
		{idx="ESPEnabled",type="Toggle",value=false},
		{idx="AutoSprint",type="Toggle",value=true},
		{idx="SpeedEnabled",type="Toggle",value=false},
		{idx="BrightnessEnabled",type="Toggle",value=false},
		{idx="ESPChamsOutlineTransparency",type="Slider",value="0"},
		{idx="ESPTracerOrigin",type="Dropdown",value="Bottom"},
		{idx="MaxTargets",type="Slider",value="2"},
		{idx="AttackCooldown",type="Slider",value="0.48"},
		{idx="FlySpeed",type="Slider",value="60"},
		{idx="AimbotFOV",type="Slider",value="360"},
		{idx="ESPChamsFillTransparency",type="Slider",value="0.5"},
		{idx="CloakSelect",type="Dropdown",value="Inferno Cloak"},
		{idx="FakeGold",type="Input",text="0"},
		{idx="ForceStrength",type="Slider",value="1"},
		{idx="ClockTime",type="Slider",value="24"},
		{idx="TriggerFOV",type="Slider",value="15"},
		{idx="SpinSpeed",type="Slider",value="100"},
		{idx="ESPMaxDistance",type="Slider",value="1000"},
		{idx="WingsSelect",type="Dropdown",value="Dragon Wings"},
		{idx="KillAuraType",type="Dropdown",value="Normal"},
		{idx="AttackFOV",type="Slider",value="95"},
		{idx="SkyboxId",type="Input",text=""},
		{idx="ESPBoxStyle",type="Dropdown",value="Corner"},
		{idx="SpeedMult",type="Slider",value="2.6"},
		{idx="AimbotSmooth",type="Slider",value="5"},
		{idx="HelmetSelect",type="Dropdown",value="None"},
		{idx="HitSoundId",type="Input",text="rbxassetid://9119561046"},
		{idx="Brightness",type="Slider",value="2"},
		{idx="FogEnd",type="Slider",value="1000"},
		{idx="Range",type="Slider",value="4.7"},
		{idx="JumpPower",type="Slider",value="50"},
		{idx="SkyPreset",type="Dropdown",value="None"},
		{idx="FakeLevel",type="Input",text="1"},
		{idx="OrbitRadius",type="Slider",value="6"},
	}
}

CommunityGroup:AddDropdown("CommunityConfig", { Text = "Config", Values = {"[RAGE] Dragon","[LEGIT] Dragon"}, Default = "[RAGE] Dragon", Callback = function() end })
CommunityGroup:AddButton({ Text = "Load Config", Func = function()
	local name = Options.CommunityConfig and Options.CommunityConfig.Value or "[RAGE] Dragon"
	applyCommunityConfig(name)
end })

local MenuGroup = Tabs.Settings:AddLeftGroupbox("Menu", "settings")
MenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })
MenuGroup:AddToggle("UIBlur", { Text = "Blur On Open", Default = true, Callback = function(Value) cfg.UIBlur = Value end })
MenuGroup:AddButton({ Text = "Unload", Func = function() Library:Unload() end })

Library.ToggleKeybind = Options.MenuKeybind

local uiBlur = Instance.new("BlurEffect")
uiBlur.Name = "kiyorii_blur"
uiBlur.Size = 0
uiBlur.Parent = lighting

task.spawn(function()
	while getgenv().__ksLoopToken == LoopToken do
		local on = Library.Toggled and (Toggles.UIBlur and Toggles.UIBlur.Value)
		uiBlur.Size = on and 18 or 0
		if Library.Toggled then
			pcall(function()
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				UserInputService.MouseIconEnabled = true
			end)
		end
		task.wait(0.1)
	end
	uiBlur.Size = 0
	pcall(function() uiBlur:Destroy() end)
end)

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
ThemeManager:SetFolder("kiyorii")
SaveManager:SetFolder("kiyorii/configs")
SaveManager:BuildConfigSection(Tabs.Settings)
ThemeManager:ApplyToTab(Tabs.Settings)

Library.Scheme.MainColor = Color3.fromRGB(17, 17, 17)
Library.Scheme.OutlineColor = Color3.fromRGB(19, 19, 19)
Library.Scheme.BackgroundColor = Color3.fromRGB(17, 17, 17)
Library.Scheme.AccentColor = Color3.fromRGB(152, 67, 67)
Library.Scheme.FontColor = Color3.fromRGB(255, 255, 255)
pcall(function() Library.Scheme.Font = Font.new("rbxasset://fonts/families/BuilderSans.json") end)
pcall(function() Library:UpdateColorsUsingRegistry() end)
pcall(function() Library:SetDPIScale(86) end)

Library:OnUnload(function()
	if getgenv().__ksLoopToken == LoopToken then
		getgenv().__ksLoopToken = nil
	end
	pcall(function() uiBlur:Destroy() end)
	pcall(function() stopFly() end)
	for _, conn in ipairs(esp.connections) do
		pcall(function() conn:Disconnect() end)
	end
	clearAllEsp()
	for _, name in ipairs({"__ksConn", "__ksRenderConn", "__ksEspConn"}) do
		local conn = getgenv()[name]
		if conn then
			pcall(function() conn:Disconnect() end)
			getgenv()[name] = nil
		end
	end
	if movement and getgenv().__ksOldSpeedMult then
		movement.speedMult = getgenv().__ksOldSpeedMult
	end
	if not cfg.FakeLevelEnabled and realStats.Level ~= nil then
		pcall(function() lplr:SetAttribute("Level", realStats.Level) end)
	end
	if not cfg.FakeGoldEnabled and realStats.Gold ~= nil then
		pcall(function() lplr:SetAttribute("Gold", realStats.Gold) end)
	end
	pcall(function()
		lighting.Brightness = oldLighting.Brightness
		lighting.ClockTime = oldLighting.ClockTime
		lighting.FogEnd = oldLighting.FogEnd
		lighting.GlobalShadows = oldLighting.GlobalShadows
		lighting.Ambient = oldLighting.Ambient
		lighting.OutdoorAmbient = oldLighting.OutdoorAmbient
		lighting.ColorShift_Top = oldLighting.ColorShift_Top
	end)
	pcall(function()
		if skyObj then skyObj.Parent = nil end
		if oldSky and oldSky.Parent ~= lighting then oldSky.Parent = lighting end
	end)
	if workspace.CurrentCamera and oldFov then
		workspace.CurrentCamera.FieldOfView = oldFov
	end
end)

SaveManager:LoadAutoloadConfig()
