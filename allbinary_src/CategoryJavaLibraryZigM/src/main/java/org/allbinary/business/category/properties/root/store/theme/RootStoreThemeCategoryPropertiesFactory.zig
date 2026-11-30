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
// package org.allbinary.business.category.properties.root.store.theme

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const CategoryPropertiesFactoryInterface = @import("org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface.zig").CategoryPropertiesFactoryInterface;
const CategoryPropertiesInterface = @import("org/allbinary/business/category/properties/CategoryPropertiesInterface.zig").CategoryPropertiesInterface;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const RootStoreThemeCategoryProperties = @import("org/allbinary/business/category/properties/root/store/theme/RootStoreThemeCategoryProperties.zig").RootStoreThemeCategoryProperties;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const RootStoreThemeCategoryPropertiesFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory";
    logUtil: ?*LogUtil = null,
    categoryPropertiesInterface: ?*CategoryPropertiesInterface = null,
    // Implements CategoryPropertiesFactoryInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
    }
    

    pub fn create1(transformInfoInterface: ?*TransformInfoInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(transformInfoInterface);
        return this;
    }

    pub fn jinit1(this: *Self, transformInfoInterface: ?*TransformInfoInterface) void {
        _ = &this;
        this.initFields();
        this.categoryPropertiesInterface = Inheritance.upcast(@TypeOf(this.categoryPropertiesInterface), Inheritance.cast(?*CategoryPropertiesInterface, Inheritance.callStatic(RootStoreThemeCategoryProperties, "create1", .{ transformInfoInterface })));
    }
    

    pub fn create2__TransformInfoInterface_AbPath(transformInfoInterface: ?*TransformInfoInterface, abPath: ?*AbPath) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__TransformInfoInterface_AbPath(transformInfoInterface, abPath);
        return this;
    }

    pub fn jinit2__TransformInfoInterface_AbPath(this: *Self, transformInfoInterface: ?*TransformInfoInterface, abPath: ?*AbPath) void {
        _ = &this;
        this.initFields();
        this.categoryPropertiesInterface = Inheritance.upcast(@TypeOf(this.categoryPropertiesInterface), Inheritance.cast(?*CategoryPropertiesInterface, Inheritance.callStatic(RootStoreThemeCategoryProperties, "create2", .{ transformInfoInterface, abPath })));
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create2__TransformInfoInterface_Node(transformInfoInterface: ?*TransformInfoInterface, node: ?*Node) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__TransformInfoInterface_Node(transformInfoInterface, node);
        return this;
    }

    pub fn jinit2__TransformInfoInterface_Node(this: *Self, transformInfoInterface: ?*TransformInfoInterface, node: ?*Node) void {
        _ = &this;
        this.initFields();
        this.categoryPropertiesInterface = Inheritance.upcast(@TypeOf(this.categoryPropertiesInterface), Inheritance.cast(?*CategoryPropertiesInterface, Inheritance.callStatic(RootStoreThemeCategoryProperties, "create2", .{ transformInfoInterface, node })));
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create2__TransformInfoInterface_HashMap(transformInfoInterface: ?*TransformInfoInterface, categoryPropertiesHashMap: ?*HashMap) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2__TransformInfoInterface_HashMap(transformInfoInterface, categoryPropertiesHashMap);
        return this;
    }

    pub fn jinit2__TransformInfoInterface_HashMap(this: *Self, transformInfoInterface: ?*TransformInfoInterface, categoryPropertiesHashMap: ?*HashMap) void {
        _ = &this;
        this.initFields();
        this.categoryPropertiesInterface = Inheritance.upcast(@TypeOf(this.categoryPropertiesInterface), Inheritance.cast(?*CategoryPropertiesInterface, Inheritance.callStatic(RootStoreThemeCategoryProperties, "create2", .{ transformInfoInterface, categoryPropertiesHashMap })));
    }
    

    pub fn getInstance(self: *Self) ?*CategoryPropertiesInterface {
        { // try
            return Inheritance.upcast(?*CategoryPropertiesInterface, Inheritance.upcast(?*CategoryPropertiesInterface, Inheritance.cast(?*CategoryPropertiesInterface, self.categoryPropertiesInterface)));
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             if (Inheritance.call((jclinit_N66656: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66656 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, self, Inheritance.fieldPointer(commonStrings.?, "GET_INSTANCE").*, e });
//             }
//             return null;
    }
};

