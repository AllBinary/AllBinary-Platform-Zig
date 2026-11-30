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
// package admin.taghelpers

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const AbTagData = @import("admin/tags/AbTagData.zig").AbTagData;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const ItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/ItemInterface.zig").ItemInterface;
const TableMappingInterface = @import("org/allbinary/data/tables/TableMappingInterface.zig").TableMappingInterface;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const HelperTag = @import("tags/HelperTag.zig").HelperTag;
const InventoryItemView = @import("views/admin/inventory/InventoryItemView.zig").InventoryItemView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const InventoryItemViewParentTagHelper = @import("admin/taghelpers/InventoryItemViewParentTagHelper.zig").InventoryItemViewParentTagHelper;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InventoryRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.InventoryRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    itemInterface: ?*ItemInterface = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
    }
    

    pub fn create2(propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(propertiesHashMap, pageContext);
        return this;
    }

    pub fn jinit2(this: *Self, propertiesHashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        _ = pageContext;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        const inventoryTag: ?*HelperTag = Inheritance.upcast(?*HelperTag, Inheritance.cast(?*HelperTag, Inheritance.call(propertiesHashMap.?, "get", .{ (jclinit_N66241: { Inheritance.clinit(AbTagData); break :jclinit_N66241 Inheritance.Declaring(AbTagData, "PARENT").PARENT; }) })));
        const itemView: ?*InventoryItemView = Inheritance.upcast(?*InventoryItemView, Inheritance.call(InventoryItemViewParentTagHelper.getInstance().?, "getInventoryItemView", .{ inventoryTag }));
        this.itemInterface = Inheritance.upcast(@TypeOf(this.itemInterface), Inheritance.receiver(itemView.?, "getItemInterface").getItemInterface());
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn insert(self: *Self) ?*String {
        { // try
            const dataMappingInterface: ?*TableMappingInterface = Inheritance.upcast(?*TableMappingInterface, Inheritance.cast(?*TableMappingInterface, self.getItemInterface()));
            const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, dataMappingInterface.?.toVector());
            _ = Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "insert", .{ values });
            const success: ?*String = String.literal("Successfully Added Product");
            if (Inheritance.call((jclinit_N66645: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66645 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("insert()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to add item to Inventory"); _ = @"error";
//             if (Inheritance.call((jclinit_N66803: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66803 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("insert()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            const dataMappingInterface: ?*TableMappingInterface = Inheritance.upcast(?*TableMappingInterface, Inheritance.cast(?*TableMappingInterface, self.getItemInterface()));
            const id: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, dataMappingInterface.?.getKey()));
            _ = Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "deleteWhere", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").*, id });
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Successfully Removed the item with ") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").* });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("=") });
            _ = Inheritance.call(stringBuffer.?, "append", .{ id });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" from to the Inventory table") });
            const success: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
            if (Inheritance.call((jclinit_N67409: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67409 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").* });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to remove item with from Inventory"); _ = @"error";
//             if (Inheritance.call((jclinit_N67579: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67579 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "tagStrings").*.?, "DO_START_TAG").*, e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            _ = self.delete();
            _ = self.insert();
            const success: ?*String = String.literal("Item Successfully Updated");
            if (Inheritance.call((jclinit_N67854: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67854 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed To Update Item"); _ = @"error";
//             if (Inheritance.call((jclinit_N68012: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68012 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn getItemInterface(self: *Self) ?*ItemInterface {
        return Inheritance.upcast(?*ItemInterface, self.itemInterface);
    }
};

