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
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const Category = @import("org/allbinary/business/category/Category.zig").Category;
const CategoryInterface = @import("org/allbinary/business/category/CategoryInterface.zig").CategoryInterface;
const CategoryPropertiesFactoryInterface = @import("org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface.zig").CategoryPropertiesFactoryInterface;
const DomSearchHelper = @import("org/allbinary/data/tree/dom/DomSearchHelper.zig").DomSearchHelper;
const StdUtil = @import("org/allbinary/logic/StdUtil.zig").StdUtil;
const ThemeData = @import("org/allbinary/logic/visual/theme/ThemeData.zig").ThemeData;
const ThemeValidation = @import("org/allbinary/logic/visual/theme/ThemeValidation.zig").ThemeValidation;
const ThemesData = @import("org/allbinary/logic/visual/theme/ThemesData.zig").ThemesData;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Node = @import("org/w3c/dom/Node.zig").Node;
const NodeList = @import("org/w3c/dom/NodeList.zig").NodeList;
const StoreThemeCategoryInterface = @import("org/allbinary/business/category/store/theme/StoreThemeCategoryInterface.zig").StoreThemeCategoryInterface;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreThemeCategory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.category.store.theme.StoreThemeCategory";
    pub const java_interfaces = .{ StoreThemeCategoryInterface };
    base: Category = undefined,
    transformInfoInterface: ?*TransformInfoInterface = null,
    themeVector: ?*BasicArrayList = null,
    // Implements StoreThemeCategoryInterface

    fn initFields(this: *Self) void {
        _ = this;
        
        
    }
    

    pub fn create3(transformInfoInterface: ?*TransformInfoInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface, level: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit3(transformInfoInterface, categoryPropertiesFactoryInterface, level);
        return this;
    }

    pub fn jinit3(this: *Self, transformInfoInterface: ?*TransformInfoInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface, level: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ categoryPropertiesFactoryInterface, level });
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = Inheritance.upcast(@TypeOf(this.themeVector), BasicArrayListD.create());
        Inheritance.bindOverrides(this);
    }
    

    pub fn create4__TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(transformInfoInterface: ?*TransformInfoInterface, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4__TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        return this;
    }

    pub fn jinit4__TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(this: *Self, transformInfoInterface: ?*TransformInfoInterface, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface });
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = Inheritance.upcast(@TypeOf(this.themeVector), BasicArrayListD.create());
        Inheritance.bindOverrides(this);
    }
    

    // Java overloaded constructor with the same parameter count: Zig needs a different name
    pub fn create4__TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(transformInfoInterface: ?*TransformInfoInterface, node: ?*Node, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface, level: i32) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit4__TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(transformInfoInterface, node, categoryPropertiesFactoryInterface, level);
        return this;
    }

    pub fn jinit4__TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(this: *Self, transformInfoInterface: ?*TransformInfoInterface, node: ?*Node, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface, level: i32) void {
        _ = &this;
        Inheritance.construct(&this.base, "create2", .{ categoryPropertiesFactoryInterface, level });
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = Inheritance.upcast(@TypeOf(this.themeVector), BasicArrayListD.create());
        _ = Inheritance.call(this, "addThemes", .{ node });
        Inheritance.bindOverrides(this);
    }
    

    pub fn create5(transformInfoInterface: ?*TransformInfoInterface, node: ?*Node, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit5(transformInfoInterface, node, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        return this;
    }

    pub fn jinit5(this: *Self, transformInfoInterface: ?*TransformInfoInterface, node: ?*Node, rootCategoryInterface: ?*CategoryInterface, parentCategoryInterface: ?*CategoryInterface, categoryPropertiesFactoryInterface: ?*CategoryPropertiesFactoryInterface) void {
        _ = &this;
        Inheritance.construct(&this.base, "create3", .{ rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface });
        this.initFields();
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = Inheritance.upcast(@TypeOf(this.themeVector), BasicArrayListD.create());
        _ = Inheritance.call(this, "addThemes", .{ node });
        Inheritance.bindOverrides(this);
    }
    

    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, self.transformInfoInterface);
    }
    

    // throws Exception
    pub fn addThemes(self: *Self, node: ?*Node) void {
        const themesNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.callStatic(DomSearchHelper, "getNode", .{ Inheritance.fieldPointer(ThemesData.getInstance().?, "NAME").*, node.?.getChildNodes() }));
        const nodeList: ?*NodeList = Inheritance.upcast(?*NodeList, themesNode.?.getChildNodes());
        {
            var index: i32 = 0;
            while (Inheritance.arithmetic(.less, index, nodeList.?.getLength())) : (index += 1) {
            const themeNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(nodeList.?, "item", .{ index }));
            if (Inheritance.call(themeNode.?.getNodeName().?, "compareTo", .{ Inheritance.fieldPointer(ThemeData.getInstance().?, "NAME").* }) == 0) {
                _ = Inheritance.call(self.themeVector.?, "add", .{ Inheritance.callStatic(ThemeValidation, "create2", .{ self, themeNode }) });
            }
            }
        }
    }
    

    pub fn addTheme(self: *Self, themeValidation: ?*ThemeValidation) void {
        _ = Inheritance.call(self.themeVector.?, "add", .{ themeValidation });
    }
    

    pub fn getThemes(self: *Self) ?*BasicArrayList {
        return Inheritance.upcast(?*BasicArrayList, self.themeVector);
    }
    

    // throws Exception
    pub fn isValid(self: *Self) ?*Boolean {
        if (!Inheritance.receiverOf(Inheritance.receiver(&self.base, "isValid").isValid().?, "booleanValue").booleanValue()) {
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67587: { Inheritance.clinit(Boolean); break :jclinit_N67587 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
        }
        return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67610: { Inheritance.clinit(Boolean); break :jclinit_N67610 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
    

    // throws Exception
    pub fn toHashMap(self: *Self) ?*HashMap {
        const categoryHashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiver(&self.base, "toHashMap").toHashMap());
        _ = Inheritance.call(categoryHashMap.?, "put", .{ Inheritance.fieldPointer(ThemesData.getInstance().?, "NAME").*, self.themeVector });
        return Inheritance.upcast(?*HashMap, categoryHashMap);
    }
    

    // throws Exception
    pub fn toVector(self: *Self) ?*BasicArrayList {
        const categoryVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(&self.base, "toVector").toVector());
        return Inheritance.upcast(?*BasicArrayList, categoryVector);
    }
};

