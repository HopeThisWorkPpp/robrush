-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-12T20:46:10Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local module = {}
module.__index = module

module.G_CAR = 60
module.KMH = 0.992

local TUNE = {
    ACCEL_K = 1.9,
    DRIVE_MU = 1.9,
    BOOST_ACCEL = 0.45,
    BOOST_TOP = 0.12,
    REAR_GRIP = 0.9,
    BOOST_REAR = 0.2,
    BETA_K = 1.6,
    BETA_BOOST = 1.3,
    RMAX_K = 1.15,
    RMAX_BOOST = 0.3,
    LIM_K = 1.2,
    LIM_BOOST = 0.4,
    WANT_BOOST = 0.3,
    BLEED = 1.7,
    BLEED_BOOST = 0.9,
    COAST = 6,
    COAST_V = 0.07
}

module.TUNE = TUNE

workspace:GetAttributeChangedSignal("RRCarTune"):Connect(function()
    local RRCarTune = workspace:GetAttribute("RRCarTune")
    if type(RRCarTune) ~= "string" then
        return
    end

    for value, value2 in RRCarTune:gmatch("([%u_]+)=([%-%d%.]+)") do
        if type(TUNE[value]) == "number" then
            TUNE[value] = tonumber(value2)
        end
    end
end)

local function tireCurve(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    local num1 = math.abs(arg1)
    local var1 = num1 <= 1 and num1 * 1.5 - num1 * 0.5 * num1 * num1 or 1 - math.min(1, (num1 - 1) / 1.5) * 0.05
    return var1 * math.sign(arg1)
end

function module.derive(arg1, arg2)
    local Stats = arg1.Stats
    local result = {}

    local function up(arg3) -- Luacid: unused: defined but never referenced
        return arg2 and arg2:GetAttribute("RRUp_" .. arg3) or 0
    end

    local var1 = 1 + 0.04 * (arg2 and arg2:GetAttribute("RRUp_ecu") or 0) + 0.02 * (arg2 and arg2:GetAttribute("RRUp_cooling") or 0)
    local var2 = 1 + 0.08 * (arg2 and arg2:GetAttribute("RRUp_turbo") or 0) + 0.03 * (arg2 and arg2:GetAttribute("RRUp_cooling") or 0)
    local var3 = 1 + 0.06 * (arg2 and arg2:GetAttribute("RRUp_suspension") or 0)
    local var4 = 1 + 0.15 * (arg2 and arg2:GetAttribute("RRUp_steering") or 0)
    local var5 = (110 + 160 * Stats.Speed) * 0.992 * var1

    result.vTop = if Stats.Vmax then Stats.Vmax * 3.6 * 0.992 * var1 or var5 else var5
    result.t100 = (9.6 - 6 * Stats.Accel) / var2
    result.grip = (1.25 + 0.6 * Stats.Handling) * 35 * var3
    result.mu = result.grip / 60
    result.alphaPeak = math.rad(math.clamp(Stats.Slip * 0.25, 3.5, 6))
    result.freq = 1.5 + 1 * Stats.Handling
    result.zeta = 0.45
    result.steerRate = (3.6 + 2.4 * Stats.Handling) * var4
    result.lock = math.rad(34)
    result.drive = Stats.Drive
    result.gears = if Stats.Speed > 0.7 then 6 else 5

    local num1 = 0
    for i = 0, 399 do
        num1 += 0.248 / math.max(0.05, 1 - ((i + 0.5) / 400 * 99.2 / var5) ^ 2.2)
    end
    result.a0 = num1 / result.t100 * 1.06
    return result
end

function module.geometry(arg1, arg2, arg3)
    local ModelOrigin = arg1:GetAttribute("ModelOrigin") or Vector3.new(0, 0, 0)
    local var1 = module.derive(arg2, arg1)
    local tbl2 = ({})
    local huge = math.huge
    local huge2 = -math.huge
    local num1 = 0
    for name, Wheel in arg2.Wheels do
        local front = name:sub(1, 1) == "F"
        local pivot = Wheel.Pos + ModelOrigin
        local y = math.clamp(Wheel.Radius * 0.42, 0.45, 0.85)
        local var3 = math.pi * 2 * var1.freq * (if front then 1 else 1.08)
        local mC = (arg3 or 50) / 4
        local k = mC * var3 * var3
        local L0 = y + 60 / (var3 * var3)
        local drive = var1.drive
        local tbl3 = {
            name = name,
            front = front,
            left = name:sub(2, 2) == "L",
            driven = drive == "AWD" or drive == "FWD" and front or drive == "RWD" and not front,
            radius = Wheel.Radius,
            pivot = pivot,
            mount = pivot + Vector3.new(0, y, 0),
            sUp = y,
            travel = math.max(y + 0.55, L0 + 0.1),
            k = k,
            c = 2 * var1.zeta * math.sqrt(k * mC),
            L0 = L0,
            x = y,
            spin = 0,
            omega = 0,
            contact = false,
            Fz = 0,
            vL = 0,
            u = 0,
            mC = mC,
            me = mC * 0.6,
            fMax = mC * 60 * 8
        }
        tbl2[name] = tbl3
        if front then
            huge = math.min(huge, pivot.Z)
        else
            huge2 = math.max(huge2, pivot.Z)
        end

        num1 = math.max(num1, math.abs(pivot.X) * 2)
    end
    return tbl2, math.abs(huge2 - huge), num1, var1
end

local function cornerMasses(arg1, arg2, arg3)
    local num1 = 0
    local vec3 = Vector3.new(0, 0, 0)
    local tbl2 = {}
    for _, descendant in arg1:GetDescendants() do
        if not descendant:IsA("BasePart") or descendant.Massless then
            continue
        end

        local m = descendant:GetMass()
        if not (m > 0) then
            continue
        end

        local cf = arg2.CFrame:ToObjectSpace(descendant.CFrame)
        table.insert(tbl2, { m = m, cf = cf, size = descendant.Size })
        num1 += m
        vec3 += cf.Position * m
    end

    if num1 <= 0 then
        return
    end

    local var1 = vec3 / num1
    local num2 = 0
    local num3 = 0
    for _, value in tbl2 do
        local size = value.size
        local m = value.m
        local var2 = m * (size.Y * size.Y + size.Z * size.Z) / 12
        local var3 = m * (size.X * size.X + size.Z * size.Z) / 12
        local var4 = m * (size.X * size.X + size.Y * size.Y) / 12
        local RightVector = value.cf.RightVector
        local UpVector = value.cf.UpVector
        local var5 = -value.cf.LookVector
        local var6 = value.cf.Position - var1
        num2 += var2 * RightVector.X * RightVector.X + var3 * UpVector.X * UpVector.X + var4 * var5.X * var5.X + m * (var6.Y * var6.Y + var6.Z * var6.Z)
        num3 += var2 * RightVector.Z * RightVector.Z + var3 * UpVector.Z * UpVector.Z + var4 * var5.Z * var5.Z + m * (var6.X * var6.X + var6.Y * var6.Y)
    end
    for _, value in arg3 do
        local var2 = value.mount - var1
        value.me = 1 / (1 / num1 + var2.Z * var2.Z / math.max(num2, 0.001) + var2.X * var2.X / math.max(num3, 0.001))
    end
end

function module.new(model, arg2)
    local self = setmetatable({}, module)
    self.model = model
    self.data = arg2
    self.chassis = model:WaitForChild("Chassis")
    self.seat = model:WaitForChild("DriverSeat")
    self.vforce = self.chassis:WaitForChild("Force")
    self.torque = self.chassis:WaitForChild("Torque")
    self.mass = model:GetAttribute("CarMass") or self.chassis.AssemblyMass
    local wheels, wheelbase, track, p = module.geometry(model, arg2, self.mass)
    self.wheels = wheels
    self.wheelbase = wheelbase
    self.track = track
    self.p = p
    pcall(cornerMasses, model, self.chassis, wheels)
    model.AttributeChanged:Connect(function(attribute: string)
        if attribute:sub(1, 5) ~= "RRUp_" then
            return
        end

        for value, value2 in module.derive(arg2, model) do
            p[value] = value2
        end
    end)
    self.list = {
        wheels.FL,
        wheels.FR,
        wheels.BL,
        wheels.BR
    }
    self.axles = {
        {
            wheels.FL,
            wheels.FR,
            kar = wheels.FL.k * 0.45
        },
        {
            wheels.BL,
            wheels.BR,
            kar = wheels.BL.k * 0.3
        }
    }
    local var5 = arg2.BodyMax - arg2.BodyMin
    self.inertia = self.mass * (var5.X * var5.X + var5.Z * var5.Z) / 12 * 0.8
    self.rollFactor = math.clamp(0.25 + (var5.Y - 5) * 0.07, 0.15, 0.45)
    local raycastParams: RaycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = { model }
    raycastParams.RespectCanCollide = true
    raycastParams.IgnoreWater = true
    pcall(function()
        raycastParams.CollisionGroup = "RRWheelRay"
    end)

    self.params = raycastParams
    self.steer = 0
    self.delta = 0
    self.gear = 1
    self.rpm = 900
    self.shiftT = 0
    self.shiftCut = 1
    self.speed = 0
    self.vLong = 0
    self.grounded = 0
    self.slipping = false
    return self
end

function module:reset()
    self.steer = 0
    self.delta = 0
    self.gear = 1
    self.shiftT = 0
end

function module:step(arg1, arg2)
    if arg1 <= 0 then
        return
    end

    local num1 = math.clamp(arg1, 1 / 240, 1 / 15)
    arg1 = math.min(arg1, 0.05)
    local num2 = math.max(num1, 1 / 60)
    local chassis = self.chassis
    local p = self.p
    local chassisCFrame = chassis.CFrame
    local UpVector = chassisCFrame.UpVector
    local LookVector = chassisCFrame.LookVector
    local RightVector = chassisCFrame.RightVector
    local AssemblyMass = chassis.AssemblyMass
    local AssemblyCenterOfMass = chassis.AssemblyCenterOfMass
    local AssemblyLinearVelocity = chassis.AssemblyLinearVelocity
    local AssemblyAngularVelocity = chassis.AssemblyAngularVelocity
    local vLong = AssemblyLinearVelocity:Dot(LookVector)
    local num3 = math.abs(vLong)
    local bool1 = arg2.parked == true
    local var2 = if bool1 then 0 else arg2.throttle or 0
    local bool2 = bool1 or arg2.handbrake == true
    local num4 = if bool1 then 0 elseif arg2.boost ~= true then 0 elseif var2 > 0.05 then 1 else 0
    self.nitro = (self.nitro or 0) + (num4 - (self.nitro or 0)) * math.min(1, arg1 * 4)
    local nitro = self.nitro

    local num5 = (math.max(0, num3 - 20) / 100) ^ 1.25 * 0.8 + 1
    local var3 = p.grip * num5

    local var4 = if bool1 then 0 else arg2.steer or 0
    local var5 = (math.abs(var4) < 0.01 or var4 * self.steer < 0) and p.steerRate * 1.6 or p.steerRate
    self.steer += math.clamp(var4 - self.steer, -var5 * arg1, var5 * arg1)
    local num6 = math.min(p.lock, math.atan(self.wheelbase * var3 * 2.3 / math.max(num3 * num3, 1)))
    local num7 = math.atan2(AssemblyLinearVelocity:Dot(RightVector), math.max(num3, 1))
    if math.abs(num7) > math.rad(6) and num3 > 5 then
        num6 = math.max(num6, math.min(p.lock, math.abs(num7) + math.rad(8)))
    end
    local delta = self.steer * num6
    self.delta = delta

    local num8 = 0
    local num9 = 0
    if var2 > 0.05 then
        if vLong < -1.5 then
            num9 = var2
        else
            num8 = var2
        end
    elseif var2 < -0.05 then
        if vLong > 1.5 then
            num9 = -var2
        else
            num8 = var2
        end
    end

    local gears = p.gears
    local function gearTop(gear) -- Luacid: Inlined by compiler; 3 call sites recovered
        return p.vTop * (gear / gears) ^ 0.75
    end

    if num8 < 0 then
        self.gear = -1
    else
        if self.gear < 1 then
            self.gear = 1
        end

        if self.gear < gears and gearTop(self.gear) * 0.96 < vLong and num8 > 0 then
            self.gear += 1
            self.shiftT = 0.16
        end

        if self.gear > 1 and vLong < gearTop(self.gear - 1) * 0.6 then
            self.gear -= 1
        end
    end

    self.shiftT = math.max(0, self.shiftT - arg1)
    self.shiftCut = if self.shiftT > 0 then 0.2 else 1
    local var7 = self.gear > 0 and gearTop(self.gear) or 32
    local num10 = math.clamp(math.abs(vLong) / var7, 0, 1) * 6150 + 850
    if math.abs(num8) > 0 and self.slipping then
        num10 = math.min(7000, num10 + 1500)
    end

    self.rpm += (num10 - self.rpm) * math.min(1, 10 * arg1)

    local var8 = 0.00011 * AssemblyLinearVelocity.Magnitude ^ 2
    local num11 = 0
    if num8 > 0 then
        num11 = AssemblyMass * (p.a0 * TUNE.ACCEL_K * (1 + TUNE.BOOST_ACCEL * nitro) * math.max(0, 1 - (math.max(vLong, 0) / (p.vTop * (1 + TUNE.BOOST_TOP * nitro))) ^ 2.2) + var8 + 0.5) * num8 * (self.shiftCut + (1 - self.shiftCut) * 0.6)
    elseif num8 < 0 then
        num11 = AssemblyMass * (math.max(0, 1 - (math.max(-vLong, 0) / 32) ^ 2) * 13 + 0.5) * num8
    end

    local num12 = math.max(UpVector.Y, 0) * 60
    local vec3 = Vector3.new(0, 0, 0)
    local vec3_2 = Vector3.new(0, 0, 0)
    local num13 = 0
    local num14 = 0
    local num15 = 0
    for _, value in self.list do
        local mountW = chassisCFrame:PointToWorldSpace(value.mount)
        value.mountW = mountW
        local raycastResult = workspace:Raycast(mountW, -UpVector * (value.travel + value.radius), self.params)
        if raycastResult then
            local num16 = math.max(raycastResult.Distance - value.radius, 0)
            local u = -(AssemblyLinearVelocity + AssemblyAngularVelocity:Cross(mountW - AssemblyCenterOfMass)):Dot(UpVector)
            local var10 = value.k * (value.L0 - num16)
            local k = value.k
            local c = value.c
            if num16 < 0.06 then
                var10 += value.k * 5 * (0.06 - num16)
                k += value.k * 5
                if u > 0 then
                    c += value.c * 2
                end
            end

            local var11 = c + k * num1
            local var12 = (var10 + var11 * (u + value.mC * num12 / value.me * num1)) / (1 + var11 * num1 / value.me)
            value.u = u
            local fMax = value.fMax
            value.Fz = math.clamp(var12, 0, fMax)
            local travel = value.travel
            value.x = math.min(num16, travel)
            value.contact = true
            value.hit = raycastResult
            num13 += value.Fz
            num14 += 1
            if value.driven then
                num15 += 1
            end
        else
            value.contact = false
            value.Fz = 0
            value.hit = nil
            value.u = 0
            local x = value.x
            local var9 = value.travel - value.x
            local num16 = 12 * arg1
            value.x = x + var9 * math.min(1, num16)
        end
    end
    for _, value in self.axles do
        local var9 = value[1]
        local var10 = value[2]
        if var9.contact and var10.contact then
            local var11 = (var9.x - var9.u * num1 - (var10.x - var10.u * num1)) * value.kar / (1 + 2 * value.kar * num1 * num1 / math.min(var9.me, var10.me))
            var9.Fz = math.max(0, var9.Fz - var11)
            var10.Fz = math.max(0, var10.Fz + var11)
        end
    end
    for _, value in self.list do
        if value.contact then
            local var9 = UpVector * value.Fz
            vec3 += var9
            vec3_2 += (value.mountW - AssemblyCenterOfMass):Cross(var9)
        end
    end

    local var9 = num15 > 0 and num11 / num15 or 0
    local var10 = AssemblyMass * p.grip * 1.1 * num9
    local bool3 = false
    for _, value in self.list do
        value.slipping = false
        if not value.contact then
            continue
        end

        local Normal = value.hit.Normal
        local hitPosition = value.hit.Position
        local var11, var12

        if value.front and delta ~= 0 then
            local num16 = math.cos(delta)
            local num17 = math.sin(delta)
            var11 = LookVector * num16 + RightVector * num17
            var12 = RightVector * num16 - LookVector * num17
        else
            var12 = RightVector
            var11 = LookVector
        end
        local var13 = var11 - Normal * var11:Dot(Normal)
        local var14 = var12 - Normal * var12:Dot(Normal)
        if not (var13.Magnitude > 0.001 and var14.Magnitude > 0.001) then
            continue
        end

        local Unit = var13.Unit
        local Unit2 = var14.Unit
        local var15 = AssemblyLinearVelocity + AssemblyAngularVelocity:Cross(hitPosition - AssemblyCenterOfMass)
        local vL = var15:Dot(Unit)
        local var17 = var15:Dot(Unit2)
        value.vL = vL
        local var18 = AssemblyMass * (value.Fz / math.max(num13, 0.001))
        local bool4 = bool2 and not value.front
        local var19 = p.mu * value.Fz
        local var20 = (if bool4 and not bool1 then var19 * 0.55 or var19 else var19) * num5
        if not (value.front or bool1) then
            var20 *= TUNE.REAR_GRIP - TUNE.BOOST_REAR * nitro
        end

        local var21

        if math.abs(var17) < 1.2 and math.abs(vL) < 4 then
            var21 = math.clamp(-var18 * (var17 / num2 + (Vector3.new(0, -60, 0)):Dot(Unit2)) * 0.9, -var20, var20)
        else
            local var22 = -var20
            var21 = var22 * tireCurve(math.atan2(var17, math.abs(vL) + 3) / p.alphaPeak)

            local var23 = var18 * math.abs(var17) / num2
            if var23 < math.abs(var21) then
                var21 = -math.sign(var17) * var23
            end
        end
        local num16 = 0
        local var22 = value.driven and not bool4 and var9 ~= 0
        if var22 then
            num16 += var9
        end

        if num9 > 0 then
            num16 -= math.sign(vL) * math.min(var10 * (if value.front then 0.32 else 0.18), var18 * math.abs(vL) / num2)
        end
        if bool1 or bool4 and math.abs(vL) < 2 then
            num16 = math.clamp(-var18 * (vL / num2 + (Vector3.new(0, -60, 0)):Dot(Unit)) * 0.9, -var19, var19)
        elseif bool4 then
            num16 -= math.sign(vL) * math.min(0.8 * var19, var18 * math.abs(vL) / num2)
        end

        if not bool4 and not bool1 and num16 ~= 0 then
            local num17 = math.min(1, math.abs(var21) / math.max(var20, 0.001))
            local var23 = var19 * math.max(0.15, math.sqrt(1 - num17 * num17))
            if var22 and num16 * vL >= 0 then
                var23 *= TUNE.DRIVE_MU
            end

            if var23 < math.abs(num16) then
                if var22 then
                    value.slipping = true
                    bool3 = true
                end

                num16 = math.sign(num16) * var23
            end
        end

        if var22 and num16 * vL >= 0 then
            var19 = var19 * TUNE.DRIVE_MU or var19
        end

        local var23 = (num16 / math.max(var19, 0.001)) ^ 2 + (var21 / math.max(var20, 0.001)) ^ 2
        if var23 > 1 then
            local num17 = 1 / math.sqrt(var23)
            if var22 and num17 < 0.8 then
                value.slipping = true
                bool3 = true
            end

            num16 *= num17
            var21 *= num17
        end
        if math.abs(var17) > 6 and num3 > 8 then
            value.slipping = true
            bool3 = true
        end

        local var24 = Unit * num16
        local var25 = Unit2 * var21
        local var26 = (AssemblyCenterOfMass - hitPosition):Dot(UpVector)
        local var27 = hitPosition + UpVector * (var26 * self.rollFactor)

        local var28 = hitPosition + UpVector * (var26 * (1 - (1 - self.rollFactor) / (num5 * (math.max(0, num3 - 30) / 30 + 1))))

        local var29 = var27 - RightVector * (var27 - AssemblyCenterOfMass):Dot(RightVector)
        vec3 += var24 + var25
        vec3_2 += (var29 - AssemblyCenterOfMass):Cross(var24) + (var28 - AssemblyCenterOfMass):Cross(var25)
    end

    self.slipping = bool3

    local Magnitude = AssemblyLinearVelocity.Magnitude
    if Magnitude > 0.05 then
        vec3 -= AssemblyLinearVelocity.Unit * AssemblyMass * math.min(var8, Magnitude / num2 * 0.5)
    end

    if num14 > 0 and not bool1 then
        local num16 = 0.5 + (if num8 ~= 0 or num9 ~= 0 then 0 else TUNE.COAST + TUNE.COAST_V * num3 or 0)
        vec3 -= LookVector * math.sign(vLong) * AssemblyMass * math.min(num16, math.abs(vLong) / num2 * 0.5)
    end

    local var11 = vec3 + Vector3.new(0, 1, 0) * AssemblyMass * (workspace.Gravity - 60)

    if UpVector.Y < 0.45 and math.abs(var4) > 0.2 and Magnitude < 30 then
        vec3_2 += LookVector * (var4 * self.inertia * 14)
        var11 += Vector3.new(0, 1, 0) * (AssemblyMass * 10)
    end

    local var12 = AssemblyAngularVelocity:Dot(UpVector)
    if num14 >= 3 and math.abs(var4) < 0.05 and not bool2 and math.abs(num7) < math.rad(6) and num3 > 8 then
        vec3_2 -= UpVector * (var12 * self.inertia * 1.5)
    end

    if num14 >= 3 and not bool2 and num3 > 6 then
        local var13 = (var3 * 1.35 / num3 + 0.15) * (TUNE.RMAX_K + TUNE.RMAX_BOOST * nitro)
        if var13 < math.abs(var12) then
            vec3_2 -= UpVector * ((var12 - math.sign(var12) * var13) * self.inertia * 6)
        end
        local var14 = math.rad(math.clamp((self.data.Stats.Slip or 18) * 0.3, 5, 8)) * (TUNE.BETA_K + TUNE.BETA_BOOST * nitro)
        local var15 = math.abs(num7) - var14
        if var15 > 0 then
            vec3_2 -= UpVector * (math.sign(num7) * math.min(var15, math.rad(25)) * self.inertia * 14)

            if var12 * math.sign(num7) > 0 then
                vec3_2 -= UpVector * (var12 * self.inertia * 3)
            end
        end
    end

    if num14 >= 3 and not bool2 and num3 > 3 then
        local var13 = -vLong * math.tan(delta) / self.wheelbase
        local var14 = (var3 * 1.15 / math.max(num3, 1) + 0.15) * (TUNE.LIM_K + TUNE.LIM_BOOST * nitro)
        vec3_2 += UpVector * ((math.clamp(var13 * (1 + TUNE.WANT_BOOST * nitro), -var14, var14) - var12) * self.inertia * 3.5)
        local var15 = AssemblyLinearVelocity:Dot(RightVector)
        local var16 = TUNE.BLEED - TUNE.BLEED_BOOST * nitro
        var11 -= RightVector * AssemblyMass * math.clamp(var15 * var16, -math.abs(var15) / num2 * 0.5, math.abs(var15) / num2 * 0.5)
    end

    if num14 == 0 then
        vec3_2 -= AssemblyAngularVelocity * self.inertia * 1.4
    elseif num14 < 3 then
        vec3_2 -= AssemblyAngularVelocity * self.inertia * 0.25
    end

    self.vforce.Force = var11
    self.torque.Torque = vec3_2

    for _, value in self.list do
        local var13

        if value.contact then
            var13 = value.vL / value.radius
            if value.slipping and value.driven and num8 ~= 0 then
                var13 += math.sign(num8) * 30 / value.radius
            end

            if bool2 and not (value.front or bool1) then
                var13 = if num3 > 2 then 0 else var13
            end
        else
            var13 = value.omega * (1 - math.min(1, arg1 * 0.7))
            if value.driven and num8 ~= 0 then
                var13 += (math.sign(num8) * 40 / value.radius - var13) * math.min(1, arg1 * 2)
            end
        end

        value.omega = var13
        value.spin = (value.spin - var13 * arg1) % (math.pi * 2)
    end
    self.speed = Magnitude
    self.vLong = vLong
    self.grounded = num14
end

return module