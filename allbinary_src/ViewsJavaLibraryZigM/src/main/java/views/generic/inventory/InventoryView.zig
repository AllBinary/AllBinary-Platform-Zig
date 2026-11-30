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
// package views.generic.inventory

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const StoreFrontFactory = @import("org/allbinary/business/context/modules/storefront/StoreFrontFactory.zig").StoreFrontFactory;
const InventoryData = @import("org/allbinary/business/user/commerce/inventory/InventoryData.zig").InventoryData;
const BasicItemView = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemView.zig").BasicItemView;
const ItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/ItemInterface.zig").ItemInterface;
const InventoryEntity = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity.zig").InventoryEntity;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const DomNodeInterface = @import("org/allbinary/data/tree/dom/DomNodeInterface.zig").DomNodeInterface;
const ModDomHelper = @import("org/allbinary/data/tree/dom/ModDomHelper.zig").ModDomHelper;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const SearchData = @import("org/allbinary/logic/control/search/SearchData.zig").SearchData;
const TransformInfoInterface = @import("org/allbinary/logic/visual/transform/info/TransformInfoInterface.zig").TransformInfoInterface;
const Document = @import("org/w3c/dom/Document.zig").Document;
const Node = @import("org/w3c/dom/Node.zig").Node;
const HttpStoreComponentView = @import("views/business/context/modules/storefront/HttpStoreComponentView.zig").HttpStoreComponentView;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const Integer = @import("java/lang/Integer.zig").Integer;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const InventoryView = struct {
    const Self = @This();
    pub const java_name = "views.generic.inventory.InventoryView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    // Implements DomNodeInterface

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
        Inheritance.construct(&this.base, "create1", .{ transformInfoInterface });
        this.initFields();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            if (Inheritance.call((jclinit_N66420: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66420 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEW").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Starting"), self, String.literal("toXmlNode") });
            }
            const inventoryEntityInterface: ?*InventoryEntity = Inheritance.upcast(?*InventoryEntity, Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance());
            const inventoryNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66588: { Inheritance.clinit(InventoryData); break :jclinit_N66588 Inheritance.Declaring(InventoryData, "INVENTORY").INVENTORY; }) }));
            const itemVector: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.call(inventoryEntityInterface.?, "getItems", .{ Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ Inheritance.receiverOf(Inheritance.receiver(self, "getTransformInfoInterface").getTransformInfoInterface().?, "getStoreName").getStoreName() }) }));
            _ = Inheritance.call(inventoryNode.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N66751: { Inheritance.clinit(SearchData); break :jclinit_N66751 Inheritance.Declaring(SearchData, "TOTAL_NUMBER_ITEMS_ON_THIS_PAGE").TOTAL_NUMBER_ITEMS_ON_THIS_PAGE; }), String.valueOf(Inheritance.callStatic(Integer, "create1", .{ itemVector.?.size() })) }) });
            const size: i32 = itemVector.?.size();
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const itemInterface: ?*ItemInterface = Inheritance.upcast(?*ItemInterface, Inheritance.cast(?*ItemInterface, Inheritance.call(itemVector.?, "get", .{ index })));
                if (!Object.isNull(itemInterface)) {
                    const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(Inheritance.callStatic(BasicItemView, "create2", .{ itemInterface, BasicArrayListD.create() }), "toXmlNode", .{ document }));
                    _ = Inheritance.call(inventoryNode.?, "appendChild", .{ node });
                } else {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Inventory"), self, String.literal("toXmlNode") });
                }
                }
            }
            return Inheritance.upcast(?*Node, inventoryNode);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67218: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67218 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "VIEWERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn addDomNodeInterfaces(self: *Self) void {
        _ = Inheritance.call(self, "addDomNodeInterface", .{ Inheritance.cast(?*DomNodeInterface, self) });
    }
    

    pub fn view(self: *Self) ?*String {
        { // try
            _ = self.addDomNodeInterfaces();
            return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "view").view());
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to view Inventory"); _ = @"error";
//             if (Inheritance.call((jclinit_N67574: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67574 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

