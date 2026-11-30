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
// package org.allbinary.business.category.store.theme

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const CategoryFactoryInterface = @import("org/allbinary/business/category/CategoryFactoryInterface.zig").CategoryFactoryInterface;
const CategoryInterface = @import("org/allbinary/business/category/CategoryInterface.zig").CategoryInterface;
const CategoryUtil = @import("org/allbinary/business/category/CategoryUtil.zig").CategoryUtil;
const CategoryPropertiesFactory = @import("org/allbinary/business/category/properties/CategoryPropertiesFactory.zig").CategoryPropertiesFactory;
const CategoryPropertiesFactoryInterface = @import("org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface.zig").CategoryPropertiesFactoryInterface;
const RootStoreThemeCategoryPropertiesFactory = @import("org/allbinary/business/category/properties/root/store/theme/RootStoreThemeCategoryPropertiesFactory.zig").RootStoreThemeCategoryPropertiesFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const AbPath = @import("org/allbinary/logic/io/path/AbPath.zig").AbPath;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const Node = @import("org/w3c/dom/Node.zig").Node;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const StoreThemeCategory = @import("org/allbinary/business/category/store/theme/StoreThemeCategory.zig").StoreThemeCategory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreThemeCategoryFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory";
    logUtil: ?*LogUtil = null,
    commonStrings: ?*CommonStrings = null,
    transformInfoInterface: ?*TransformInfoInterface = null,
    // Implements CategoryFactoryInterface

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.commonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance());
        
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
        if (Inheritance.call((jclinit_N66262: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66262 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "CATEGORY").* })) {
            _ = Inheritance.call(this.logUtil.?, "putF", .{ Inheritance.fieldPointer(this.commonStrings.?, "START").*, this, String.literal("StoreCategoryFactory(TransformInfoInterface transformInfoInterface)") });
        }
        this.transformInfoInterface = transformInfoInterface;
    }
    

    pub fn getRootInstance(self: *Self) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(RootStoreThemeCategoryPropertiesFactory, "create1", .{ self.transformInfoInterface })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create3", .{ self.transformInfoInterface, categoryPropertiesFactoryInterface, 0 }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66585: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66585 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getRootInstance()"), e });
//             }
//             return null;
    }
    

    pub fn getRootInstance1(self: *Self, categoryAbPath: ?*AbPath) ?*CategoryInterface {
        { // try
            const level: i32 = Inheritance.callStatic(CategoryUtil, "getPathLevel", .{ categoryAbPath });
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(RootStoreThemeCategoryPropertiesFactory, "create2", .{ self.transformInfoInterface, categoryAbPath })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create3", .{ self.transformInfoInterface, categoryPropertiesFactoryInterface, level }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66971: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66971 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getRootInstance(String)"), e });
//             }
//             return null;
    }
    

    pub fn getRootInstanceFromNode(self: *Self, node: ?*Node) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(RootStoreThemeCategoryPropertiesFactory, "create2", .{ self.transformInfoInterface, node })));
            const categoryPath: ?*AbPath = Inheritance.callStatic(AbPath, "create2", .{ Inheritance.callStatic(CategoryUtil, "getNameFromNode", .{ node }), Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
            const level: i32 = Inheritance.callStatic(CategoryUtil, "getPathLevel", .{ categoryPath });
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create4", .{ self.transformInfoInterface, node, categoryPropertiesFactoryInterface, level }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67478: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67478 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getRootInstance(node)"), e });
//             }
//             return null;
    }
    

    pub fn getInstance__String_int(self: *Self, categoryPath: ?*String, level: i32) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ categoryPath })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create3", .{ self.transformInfoInterface, categoryPropertiesFactoryInterface, level }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67819: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67819 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(String, int)"), e });
//             }
//             return null;
    }
    

    pub fn getInstance3__CategoryInterface_CategoryInterface_String(self: *Self, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPath: ?*String) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ categoryPath })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create4", .{ self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68185: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68185 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(CategoryInterface, CategoryInterface , String, int)"), e });
//             }
//             return null;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance__Node_int(self: *Self, node: ?*Node, level: i32) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ node })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create3", .{ self.transformInfoInterface, categoryPropertiesFactoryInterface, level }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68561: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68561 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(Node, int)"), e });
//             }
//             return null;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance3__CategoryInterface_CategoryInterface_Node(self: *Self, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, node: ?*Node) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ node })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create4", .{ self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68923: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68923 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(CategoryInterface, CategoryInterface, Node, int)"), e });
//             }
//             return null;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance__HashMap_int(self: *Self, categoryPropertiesHashMap: ?*HashMap, level: i32) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ categoryPropertiesHashMap })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create3", .{ self.transformInfoInterface, categoryPropertiesFactoryInterface, level }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69295: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69295 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(HashMap)"), e });
//             }
//             return null;
    }
    

    // Java overloaded method with the same parameter count: Zig needs a different name
    pub fn getInstance3__CategoryInterface_CategoryInterface_HashMap(self: *Self, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPropertiesHashMap: ?*HashMap) ?*CategoryInterface {
        { // try
            const categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface = Inheritance.upcast(?*CategoryPropertiesFactoryInterface, Inheritance.cast(?*CategoryPropertiesFactoryInterface, Inheritance.callStatic(CategoryPropertiesFactory, "create1", .{ categoryPropertiesHashMap })));
            return Inheritance.upcast(?*CategoryInterface, Inheritance.upcast(?*CategoryInterface, Inheritance.cast(?*CategoryInterface, Inheritance.callStatic(StoreThemeCategory, "create4", .{ self.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface }))));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N69661: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69661 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "ENTITYFACTORYERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(self.commonStrings.?, "EXCEPTION").*, self, String.literal("getInstance(CategoryInterface, CategoryInterface, HashMap)"), e });
//             }
//             return null;
    }
};

