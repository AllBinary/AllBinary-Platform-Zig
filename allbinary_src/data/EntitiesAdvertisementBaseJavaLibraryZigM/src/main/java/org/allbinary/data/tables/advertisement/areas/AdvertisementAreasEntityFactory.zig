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
// package org.allbinary.data.tables.advertisement.areas

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const AdvertisementAreasEntity = @import("org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntity.zig").AdvertisementAreasEntity;
const AdvertisementAreasEntityInterface = @import("org/allbinary/data/tables/advertisement/areas/AdvertisementAreasEntityInterface.zig").AdvertisementAreasEntityInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AdvertisementAreasEntityFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory";
    const CLASSNAME: ?*String = String.literal("org.allbinary.data.tables.AdvertisementEntity");
    

    pub fn create() *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
    }
    

    pub fn getInstance() ?*AdvertisementAreasEntityInterface {
        const logUtil: ?*LogUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance()); _ = logUtil;
        { // try
            return Inheritance.upcast(?*AdvertisementAreasEntityInterface, Inheritance.upcast(?*AdvertisementAreasEntityInterface, Inheritance.cast(?*AdvertisementAreasEntityInterface, AdvertisementAreasEntity.create())));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N65923: { Inheritance.clinit(LogConfigTypes); break :jclinit_N65923 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//                 _ = Inheritance.call(logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, String.literal("AdvertisementAreasEntityFactory"), Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return null;
    }
};

