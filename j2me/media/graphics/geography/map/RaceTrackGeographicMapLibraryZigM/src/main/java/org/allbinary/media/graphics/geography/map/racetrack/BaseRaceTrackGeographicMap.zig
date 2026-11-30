//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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
// package org.allbinary.media.graphics.geography.map.racetrack

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AllBinaryTiledLayer = @import("org/allbinary/game/layer/AllBinaryTiledLayer.zig").AllBinaryTiledLayer;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const BasicGeographicMap = @import("org/allbinary/media/graphics/geography/map/BasicGeographicMap.zig").BasicGeographicMap;
const GeographicMapCellPositionBaseFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory.zig").GeographicMapCellPositionBaseFactory;
const GeographicMapCellPositionFactoryInterface = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface.zig").GeographicMapCellPositionFactoryInterface;
const GeographicMapCellTypeFactory = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory.zig").GeographicMapCellTypeFactory;
const BasicColor = @import("org/allbinary/graphics/color/BasicColor.zig").BasicColor;
const GeographicMapCellPosition = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.zig").GeographicMapCellPosition;
const GeographicMapCellType = @import("org/allbinary/media/graphics/geography/map/GeographicMapCellType.zig").GeographicMapCellType;
const RaceTrackData = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData.zig").RaceTrackData;
const RaceTrackGeographicMapInterface = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface.zig").RaceTrackGeographicMapInterface;
const RaceTrackInfo = @import("org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo.zig").RaceTrackInfo;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BaseRaceTrackGeographicMap = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap";
    pub const java_interfaces = .{ RaceTrackGeographicMapInterface };
    base: BasicGeographicMap = undefined,
    logUtil: ?*LogUtil = null,
    raceTrackInfo: ?*RaceTrackInfo = null,
    raceTrackData: ?*RaceTrackData = null,
    miniGeographicMap: ?*BasicGeographicMap = null,
    // Implements RaceTrackGeographicMapInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
        
    }
    

    pub fn create7(raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData, tiledLayer: ?*AllBinaryTiledLayer, miniGeographicMap: ?*BasicGeographicMap, geographicMapCellPositionFactoryInterface: ?*GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: ?*GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit7(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory);
        return this;
    }

    pub fn jinit7(this: *Self, raceTrackInfo: ?*RaceTrackInfo, raceTrackData: ?*RaceTrackData, tiledLayer: ?*AllBinaryTiledLayer, miniGeographicMap: ?*BasicGeographicMap, geographicMapCellPositionFactoryInterface: ?*GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: ?*GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: ?*GeographicMapCellTypeFactory) void {
        _ = &this;
        Inheritance.construct(&this.base, "create9", .{ raceTrackInfo.?.getId(), raceTrackInfo.?.getName(), raceTrackData.?.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.?.getForegroundBasicColor(), raceTrackInfo.?.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory });
        this.initFields();
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        const miniTiledLayer: ?*AllBinaryTiledLayer = Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.receiver(this.miniGeographicMap.?, "getAllBinaryTiledLayer").getAllBinaryTiledLayer());
        if (!Object.same(Inheritance.receiver(miniTiledLayer.?, "getColumns").getColumns(), Inheritance.receiverOf(Inheritance.receiver(this, "getGeographicMapCellPositionFactory").getGeographicMapCellPositionFactory().?, "getColumns").getColumns())) {
            const @"error": ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(Inheritance.call(Inheritance.call(Inheritance.call(StringMaker.create(), "append", .{ String.literal("RaceTrackMap has incorrect Mini Map columns: ") }).?, "appendint", .{ Inheritance.number(i32, Inheritance.receiver(miniTiledLayer.?, "getColumns").getColumns()) }).?, "append", .{ String.literal(" != ") }).?, "appendint", .{ Inheritance.number(i32, Inheritance.receiverOf(Inheritance.receiver(this, "getGeographicMapCellPositionFactory").getGeographicMapCellPositionFactory().?, "getColumns").getColumns()) }))));
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
            std.debug.panic("{any}", .{exception: { _ = .{ @"error" }; break :exception error.Exception; }});
        }
        if (!Object.same(Inheritance.receiver(miniTiledLayer.?, "getRows").getRows(), Inheritance.receiverOf(Inheritance.receiver(this, "getGeographicMapCellPositionFactory").getGeographicMapCellPositionFactory().?, "getRows").getRows())) {
            const @"error": ?*String = String.literal("RaceTrackMap has incorrect Mini Map rows");
            const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, Inheritance.fieldPointer(commonStrings.?, "CONSTRUCTOR").* });
            std.debug.panic("{any}", .{exception: { _ = .{ @"error" }; break :exception error.Exception; }});
        }
        Inheritance.bindOverrides(this);
    }
    

    pub fn getRaceTrackInfo(self: *Self) ?*RaceTrackInfo {
        return Inheritance.upcast(?*RaceTrackInfo, self.raceTrackInfo);
    }
    

    pub fn setRaceTrackInfo(self: *Self, aRaceTrackInfo: ?*RaceTrackInfo) void {
        self.raceTrackInfo = aRaceTrackInfo;
    }
    

    pub fn setMiniBasicGeographicMap(self: *Self, miniBasicGeographicMap: ?*BasicGeographicMap) void {
        self.miniGeographicMap = miniBasicGeographicMap;
    }
    

    pub fn getMiniBasicGeographicMap(self: *Self) ?*BasicGeographicMap {
        return Inheritance.upcast(?*BasicGeographicMap, self.miniGeographicMap);
    }
    

    pub fn getRaceTrackData(self: *Self) ?*RaceTrackData {
        return Inheritance.upcast(?*RaceTrackData, self.raceTrackData);
    }
    

    pub fn setRaceTrackData(self: *Self, raceTrackData: ?*RaceTrackData) void {
        self.raceTrackData = raceTrackData;
    }
    

    pub fn getId(self: *Self) ?*Integer {
        return Inheritance.upcast(?*Integer, Inheritance.receiver(&self.base, "getId").getId());
    }
    

    pub fn getName(self: *Self) ?*String {
        return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "getName").getName());
    }
    

    pub fn reset(self: *Self) void {
        _ = Inheritance.receiver(&self.base, "reset").reset();
    }
    

    pub fn getAllBinaryTiledLayer(self: *Self) ?*AllBinaryTiledLayer {
        return Inheritance.upcast(?*AllBinaryTiledLayer, Inheritance.receiver(&self.base, "getAllBinaryTiledLayer").getAllBinaryTiledLayer());
    }
    

    pub fn getCellTypeFromMapCellTypeInt(self: *Self, cellTypeId: i32) i32 {
        return Inheritance.callSuper(&self.base, "getCellTypeFromMapCellTypeInt", .{ cellTypeId });
    }
    

    // throws Exception
    pub fn getCellTypeAt(self: *Self, cellPosition: ?*GeographicMapCellPosition) ?*GeographicMapCellType {
        return Inheritance.upcast(?*GeographicMapCellType, Inheritance.callSuper(&self.base, "getCellTypeAt", .{ cellPosition }));
    }
    

    pub fn getForegroundBasicColor(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, Inheritance.receiver(&self.base, "getForegroundBasicColor").getForegroundBasicColor());
    }
    

    pub fn getBackgroundBasicColor(self: *Self) ?*BasicColor {
        return Inheritance.upcast(?*BasicColor, Inheritance.receiver(&self.base, "getBackgroundBasicColor").getBackgroundBasicColor());
    }
};

