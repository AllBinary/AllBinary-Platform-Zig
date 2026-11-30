// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
// Generated Code Do Not Modify
// package org.allbinary.game.layer.building

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Font = @import("javax/microedition/lcdui/Font.zig").Font;
const Graphics = @import("javax/microedition/lcdui/Graphics.zig").Graphics;
const NumberStringHud = @import("org/allbinary/game/ag/layer/hud/basic/NumberStringHud.zig").NumberStringHud;
const NumberStringHudFactory = @import("org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory.zig").NumberStringHudFactory;
const SelectionHudPaintable = @import("org/allbinary/game/layer/SelectionHudPaintable.zig").SelectionHudPaintable;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const BasicHudFactory = @import("org/allbinary/game/graphics/hud/BasicHudFactory.zig").BasicHudFactory;
const NullPathFindingLayer = @import("org/allbinary/game/layer/NullPathFindingLayer.zig").NullPathFindingLayer;
const PathFindingLayerInterface = @import("org/allbinary/game/layer/PathFindingLayerInterface.zig").PathFindingLayerInterface;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const MyFontProcessor = @import("org/allbinary/graphics/font/MyFontProcessor.zig").MyFontProcessor;
const MathUtil = @import("org/allbinary/logic/math/MathUtil.zig").MathUtil;
const BuildingLayer = @import("org/allbinary/game/layer/building/BuildingLayer.zig").BuildingLayer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BuildingInfoHudPaintable = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.game.layer.building.BuildingInfoHudPaintable";
    base: SelectionHudPaintable = undefined,
    logUtil: ?*LogUtil = null,
    HEALTH: ?*String = null,
    productivityHud: ?*NumberStringHud = null,
    efficiencyHud: ?*NumberStringHud = null,
    healthHud: ?*NumberStringHud = null,
    maxHealthHud: ?*NumberStringHud = null,
    rtsLayer: ?*PathFindingLayerInterface = null,
    currentHealth: i32 = 0,
    var instance: ?*BuildingInfoHudPaintable = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = BuildingInfoHudPaintable.create();
    }

    var jclinit_done: bool = false;
    pub fn jclinit() void {
        if (jclinit_done) return;
        jclinit_done = true;
        Inheritance.clinit(SelectionHudPaintable);
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.HEALTH = String.literal("Health:");
        
        
        
        
        this.rtsLayer = Inheritance.upcast(?*PathFindingLayerInterface, (jclinit_N66365: { Inheritance.clinit(NullPathFindingLayer); break :jclinit_N66365 Inheritance.Declaring(NullPathFindingLayer, "NULL_PATH_FINDING_LAYER").NULL_PATH_FINDING_LAYER; }));
        this.currentHealth = 0;
    }
    

    pub fn getInstance() ?*BuildingInfoHudPaintable {
        Self.jclinit();
        return Inheritance.upcast(?*BuildingInfoHudPaintable, Inheritance.upcast(?*BuildingInfoHudPaintable, BuildingInfoHudPaintable.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        const numberStringHudFactory: ?*NumberStringHudFactory = Inheritance.upcast(?*NumberStringHudFactory, NumberStringHudFactory.getInstance());
        var productivityHud: ?*NumberStringHud = Inheritance.upcast(?*NumberStringHud, Inheritance.fieldPointer(numberStringHudFactory.?, "NULL_NUMBER_STRING_HUD").*);
        var efficiencyHud: ?*NumberStringHud = Inheritance.upcast(?*NumberStringHud, Inheritance.fieldPointer(numberStringHudFactory.?, "NULL_NUMBER_STRING_HUD").*);
        var healthHud: ?*NumberStringHud = Inheritance.upcast(?*NumberStringHud, Inheritance.fieldPointer(numberStringHudFactory.?, "NULL_NUMBER_STRING_HUD").*);
        var maxHealthHud: ?*NumberStringHud = Inheritance.upcast(?*NumberStringHud, Inheritance.fieldPointer(numberStringHudFactory.?, "NULL_NUMBER_STRING_HUD").*);
        { // try
            const basicHudFactory: ?*BasicHudFactory = Inheritance.upcast(?*BasicHudFactory, BasicHudFactory.getInstance());
            const basicColor: ?*BasicColor = Inheritance.upcast(?*BasicColor, Inheritance.receiver(this, "getBasicColorP").getBasicColorP());
            const textX: i32 = Inheritance.fieldPointer(this, "textX").*;
            const y: i32 = Inheritance.fieldPointer(this, "y").*;
            productivityHud = Inheritance.upcast(@TypeOf(productivityHud), Inheritance.callStatic(BuildingNumberHud, "create9", .{ String.literal("Productivity:"), 999, basicHudFactory, basicColor, textX, y, 1, 0, true }));
            efficiencyHud = Inheritance.upcast(@TypeOf(efficiencyHud), Inheritance.callStatic(BuildingNumberHud, "create9", .{ String.literal("Efficiency:"), 999, basicHudFactory, basicColor, textX, y, 2, 0, false }));
            healthHud = Inheritance.upcast(@TypeOf(healthHud), Inheritance.callStatic(BuildingNumberHud, "create9", .{ this.HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, true }));
            maxHealthHud = Inheritance.upcast(@TypeOf(maxHealthHud), Inheritance.callStatic(BuildingNumberHud, "create9", .{ String.literal("/ "), 99999, basicHudFactory, basicColor, textX, y, 3, this.HEALTH.?.length() + 1, false }));
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").*, e });
        this.productivityHud = productivityHud;
        this.efficiencyHud = efficiencyHud;
        this.healthHud = healthHud;
        this.maxHealthHud = maxHealthHud;
        Inheritance.bindOverrides(this);
    }
    

    pub fn updateMeasurement(self: *Self, graphics: ?*Graphics) void {
        const font: ?*Font = Inheritance.upcast(?*Font, graphics.?.getFont());
        const totalLength: i32 = self.HEALTH.?.length() + Inheritance.call(MathUtil.getInstance().?, "getTotalDigits", .{ self.currentHealth });
        _ = Inheritance.call(self.maxHealthHud.?, "setX", .{ Inheritance.plus(Inheritance.fieldPointer(self, "textX").*, Inheritance.callStatic(MyFontProcessor, "defaultStringWidth", .{ font, totalLength })) });
        Inheritance.fieldPointer(self, "myFontProcessor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "myFontProcessor").*), MyFontProcessor.getInstance());
    }
    

    pub fn setBasicColorP(self: *Self, basicColor: ?*BasicColor) void {
        _ = Inheritance.callSuper(&self.base, "setBasicColorP", .{ basicColor });
        _ = Inheritance.call(self.productivityHud.?, "setBasicColorP", .{ basicColor });
        _ = Inheritance.call(self.efficiencyHud.?, "setBasicColorP", .{ basicColor });
        _ = Inheritance.call(self.healthHud.?, "setBasicColorP", .{ basicColor });
        _ = Inheritance.call(self.maxHealthHud.?, "setBasicColorP", .{ basicColor });
    }
    

    pub fn paint(self: *Self, graphics: ?*Graphics) void {
        _ = Inheritance.callSuper(&self.base, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.fieldPointer(self, "myFontProcessor").*.?, "process", .{ graphics });
        _ = Inheritance.call(self.productivityHud.?, "paint", .{ graphics });
        _ = Inheritance.call(self.efficiencyHud.?, "paint", .{ graphics });
        _ = Inheritance.call(self.healthHud.?, "paint", .{ graphics });
        _ = Inheritance.call(self.maxHealthHud.?, "paint", .{ graphics });
        _ = Inheritance.call(Inheritance.receiver(self, "getAnimationInterface").getAnimationInterface().?, "paintXY", .{ graphics, Inheritance.fieldPointer(self, "imageX").*, Inheritance.fieldPointer(self, "y").* });
    }
    

    pub fn updateSelectionInfo(self: *Self) void {
        const buildingLayer: ?*BuildingLayer = Inheritance.upcast(?*BuildingLayer, Inheritance.cast(?*BuildingLayer, self.rtsLayer));
        _ = Inheritance.call(self, "setName", .{ Inheritance.receiver(buildingLayer.?, "getName").getName() });
        _ = Inheritance.call(self, "setAnimationInterface", .{ Inheritance.receiver(buildingLayer.?, "getVerticleBuildAnimationInterface").getVerticleBuildAnimationInterface() });
        _ = Inheritance.call(self.productivityHud.?, "set", .{ Inheritance.receiver(buildingLayer.?, "getProductivity").getProductivity() });
        _ = Inheritance.call(self.efficiencyHud.?, "set", .{ Inheritance.divide(Inheritance.receiver(buildingLayer.?, "getEfficiency").getEfficiency(), 100) });
        self.currentHealth = Inheritance.receiverOf(Inheritance.receiver(buildingLayer.?, "getHealthInterface").getHealthInterface().?, "getHealth").getHealth();
        _ = Inheritance.call(self.healthHud.?, "set", .{ self.currentHealth });
        Inheritance.fieldPointer(self, "myFontProcessor").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "myFontProcessor").*), Inheritance.fieldPointer(self, "updateMyFontProcessor").*);
        _ = Inheritance.call(self.maxHealthHud.?, "set", .{ Inheritance.receiverOf(Inheritance.receiver(buildingLayer.?, "getHealthInterface").getHealthInterface().?, "getMaxHealth").getMaxHealth() });
    }
    

    pub fn setRtsLayer(self: *Self, rtsLayer: ?*PathFindingLayerInterface) void {
        self.rtsLayer = rtsLayer;
    }
    pub const BuildingNumberHud = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.game.layer.building.BuildingNumberHud";
        base: NumberStringHud = undefined,
        baseTextX: i32 = 0,
        baseY: i32 = 0,
        row: i32 = 0,
        prefixLength: i32 = 0,
        positionBeforeMeasurement: bool = false,

    fn initFields(this: *Self1) void {
        _ = this;
            
            
            
            
            
    }
        

        pub fn create9(label: ?*String, maximum: i32, basicHudFactory: ?*BasicHudFactory, basicColor: ?*BasicColor, baseTextX: i32, baseY: i32, row: i32, prefixLength: i32, positionBeforeMeasurement: bool) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            Inheritance.setDynamic(this);
            this.jinit9(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement);
            return this;
        }

        pub fn jinit9(this: *Self1, label: ?*String, maximum: i32, basicHudFactory: ?*BasicHudFactory, basicColor: ?*BasicColor, baseTextX: i32, baseY: i32, row: i32, prefixLength: i32, positionBeforeMeasurement: bool) void {
            _ = &this;
            Inheritance.construct(&this.base, "create6", .{ label, maximum, Inheritance.fieldPointer(basicHudFactory.?, "ABSOLUTE").*, Inheritance.fieldPointer(basicHudFactory.?, "HORIZONTAL").*, 0, basicColor });
            this.initFields();
            this.baseTextX = baseTextX;
            this.baseY = baseY;
            this.row = row;
            this.prefixLength = prefixLength;
            this.positionBeforeMeasurement = positionBeforeMeasurement;
            Inheritance.bindOverrides(this);
        }
        

        pub fn updateMeasurement(self: *Self1, graphics: ?*Graphics) void {
            if (!self.positionBeforeMeasurement) {
                _ = Inheritance.callSuper(&self.base, "updateMeasurement", .{ graphics });
            }
            const font: ?*Font = Inheritance.upcast(?*Font, graphics.?.getFont());
            Inheritance.fieldPointer(self, "updateMaxWidth").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "updateMaxWidth").*), self.baseTextX + Inheritance.arithmetic(.multiply, self.prefixLength, font.?.getHeight()));
            Inheritance.fieldPointer(self, "updateMaxHeight").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "updateMaxHeight").*), self.baseY + Inheritance.arithmetic(.multiply, self.row, font.?.getHeight()));
            if (self.positionBeforeMeasurement) {
                _ = Inheritance.callSuper(&self.base, "updateMeasurement", .{ graphics });
            }
        }
    };
};

