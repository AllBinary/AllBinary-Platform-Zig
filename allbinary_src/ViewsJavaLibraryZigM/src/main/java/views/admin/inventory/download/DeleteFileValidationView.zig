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
// package views.admin.inventory.download

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const DownloadItemData = @import("org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData.zig").DownloadItemData;
const InventoryEntity = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity.zig").InventoryEntity;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const DownloadItemsEntity = @import("org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntity.zig").DownloadItemsEntity;
const DownloadItemsEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory.zig").DownloadItemsEntityFactory;
const RequestParams = @import("org/allbinary/logic/communication/http/request/RequestParams.zig").RequestParams;
const ValidationComponentInterface = @import("org/allbinary/logic/control/validate/ValidationComponentInterface.zig").ValidationComponentInterface;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const StringValidationUtil = @import("org/allbinary/logic/string/StringValidationUtil.zig").StringValidationUtil;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const DownloadableInventoryItemView = @import("views/admin/inventory/download/DownloadableInventoryItemView.zig").DownloadableInventoryItemView;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const DeleteFileValidationView = struct {
    const Self = @This();
    pub const java_name = "views.admin.inventory.download.DeleteFileValidationView";
    base: DownloadableInventoryItemView = undefined,
    downloadItemId: ?*String = null,
    // Implements ValidationComponentInterface

    fn initFields(this: *Self) void {
        this.downloadItemId = null;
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
        Inheritance.construct(&this.base, "create2", .{ transformInfoInterface, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").* });
        this.initFields();
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFormData(self: *Self) void {
        const hashMap: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.callStatic(RequestParams, "create1", .{ Inheritance.fieldPointer(self, "request").* }).toHashMap());
        if (Object.isNull(hashMap)) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.literal("No Request Params Found") }; break :exception error.Exception; }});
        }
        Inheritance.fieldPointer(self, "id").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "id").*), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "basicItemData").*.?, "ID").* })));
        self.downloadItemId = Inheritance.upcast(@TypeOf(self.downloadItemId), Inheritance.cast(?*String, Inheritance.call(hashMap.?, "get", .{ (jclinit_N66594: { Inheritance.clinit(DownloadItemData); break :jclinit_N66594 Inheritance.Declaring(DownloadItemData, "ID").ID; }) })));
    }
    

    pub fn isValid(self: *Self) ?*Boolean {
        { // try
            if (Object.isNull(Inheritance.fieldPointer(self, "id").*) or !Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ Inheritance.fieldPointer(self, "id").* })) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66742: { Inheritance.clinit(Boolean); break :jclinit_N66742 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const inventoryEntity: ?*InventoryEntity = Inheritance.upcast(?*InventoryEntity, Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance());
            Inheritance.fieldPointer(self, "itemInterface").* = Inheritance.upcast(@TypeOf(Inheritance.fieldPointer(self, "itemInterface").*), Inheritance.call(inventoryEntity.?, "getItem", .{ Inheritance.fieldPointer(self, "id").* }));
            if (Object.isNull(Inheritance.fieldPointer(self, "itemInterface").*)) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66893: { Inheritance.clinit(Boolean); break :jclinit_N66893 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            const downloadItemsEntity: ?*DownloadItemsEntity = Inheritance.upcast(?*DownloadItemsEntity, Inheritance.receiverOf(DownloadItemsEntityFactory.getInstance().?, "getDownloadItemsEntityInstance").getDownloadItemsEntityInstance());
            const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(downloadItemsEntity.?, "getForItem", .{ Inheritance.fieldPointer(self, "id").*, self.downloadItemId }));
            if (vector.?.size() != 1) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67068: { Inheritance.clinit(Boolean); break :jclinit_N67068 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67091: { Inheritance.clinit(Boolean); break :jclinit_N67091 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67123: { Inheritance.clinit(Boolean); break :jclinit_N67123 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn toValidationInfoDoc(self: *Self) ?*Document {
        _ = &self;
        return null;
    }
    

    pub fn toValidationInfoNode(self: *Self, document: ?*Document) ?*Node {
        _ = document;
        _ = &self;
        return null;
    }
    

    pub fn validationInfo(self: *Self) ?*String {
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            if (Object.isNull(Inheritance.fieldPointer(self, "id").*) or !Inheritance.call(StringValidationUtil.getInstance().?, "isNumber", .{ Inheritance.fieldPointer(self, "id").* })) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Id is not valid.<br />") });
            }
            if (Object.isNull(Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "getItem", .{ Inheritance.fieldPointer(self, "id").* }))) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Item does not exist.<br />") });
            }
            const downloadItemsEntity: ?*DownloadItemsEntity = Inheritance.upcast(?*DownloadItemsEntity, Inheritance.receiverOf(DownloadItemsEntityFactory.getInstance().?, "getDownloadItemsEntityInstance").getDownloadItemsEntityInstance());
            const vector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(downloadItemsEntity.?, "getForItem", .{ Inheritance.fieldPointer(self, "id").*, self.downloadItemId }));
            if (vector.?.size() == 0) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("DownloadItem does not exist.<br />") });
            }
            if (vector.?.size() > 1) {
                _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("To Many DownloadItems exist.<br />") });
            }
            return Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        }
        // catch (Exception e):
//             return String.literal("Unkown Validation Error.<br />");
    }
    

    // throws Exception
    pub fn getTransformInfoInterface(self: *Self) ?*TransformInfoInterface {
        return Inheritance.upcast(?*TransformInfoInterface, Inheritance.receiver(&self.base, "getTransformInfoInterface").getTransformInfoInterface());
    }
};

