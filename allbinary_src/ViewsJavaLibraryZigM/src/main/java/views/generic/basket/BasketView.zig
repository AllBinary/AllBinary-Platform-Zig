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
// package views.generic.basket

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const Set = @import("java/util/Set.zig").Set;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
const BasketData = @import("org/allbinary/business/user/commerce/inventory/basket/BasketData.zig").BasketData;
const BasketInterface = @import("org/allbinary/business/user/commerce/inventory/basket/BasketInterface.zig").BasketInterface;
const BasicItemView = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemView.zig").BasicItemView;
const ItemInterface = @import("org/allbinary/business/user/commerce/inventory/item/ItemInterface.zig").ItemInterface;
const Money = @import("org/allbinary/business/user/commerce/money/Money.zig").Money;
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
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasketView = struct {
    const Self = @This();
    pub const java_name = "views.generic.basket.BasketView";
    base: HttpStoreComponentView = undefined,
    logUtil: ?*LogUtil = null,
    request: ?*HttpServletRequest = null,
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
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, Inheritance.receiverOf(Inheritance.receiver(this, "getPageContext").getPageContext().?, "getRequest").getRequest()));
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn toXmlNode(self: *Self, document: ?*Document) ?*Node {
        { // try
            const inventoryEntity: ?*InventoryEntity = Inheritance.upcast(?*InventoryEntity, Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance());
            const basketInterface: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, Inheritance.receiverOf(Inheritance.receiverOf(Inheritance.receiver(self, "getWeblisketSession").getWeblisketSession().?, "getOrder").getOrder().?, "getBasket").getBasket());
            const basketNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N66751: { Inheritance.clinit(BasketData); break :jclinit_N66751 Inheritance.Declaring(BasketData, "BASKET").BASKET; }) }));
            const itemsAndNumberInBasket: ?*HashMap = Inheritance.upcast(?*HashMap, basketInterface.?.getItems());
            var numberOfResults: i32 = 1;
            const items: ?*Set = Inheritance.upcast(?*Set, itemsAndNumberInBasket.?.keySet());
            const productArray: []?Object = items.?.toArray();
            const size: i32 = @as(i32, @intCast(productArray.len));
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const product: ?*String = Inheritance.callStatic(String, "create1", .{ Inheritance.cast(?*String, productArray[@intCast(index)]) });
                const itemInterface: ?*ItemInterface = Inheritance.upcast(?*ItemInterface, Inheritance.call(inventoryEntity.?, "getItem", .{ product }));
                if (!Object.isNull(itemInterface)) {
                    const basicItemView: ?*BasicItemView = Inheritance.callStatic(BasicItemView, "create2", .{ itemInterface, BasicArrayListD.create() });
                    const node: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(basicItemView.?, "toXmlNode", .{ document }));
                    const numberInBasket: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(Inheritance.call(basketInterface.?, "getNumberOf", .{ product }))));
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67439: { Inheritance.clinit(BasketData); break :jclinit_N67439 Inheritance.Declaring(BasketData, "ITEMTOTALINBASKET").ITEMTOTALINBASKET; }), numberInBasket }) });
                    const itemPrice: ?*Money = Inheritance.upcast(?*Money, Inheritance.receiver(itemInterface.?, "getPrice").getPrice());
                    const itemTotal: ?*Money = Inheritance.callStatic(Money, "create1", .{ itemPrice });
                    _ = Inheritance.call(itemTotal.?, "multiply", .{ Inheritance.receiverOf(Inheritance.call(basketInterface.?, "getNumberOf", .{ product }).?, "intValue").intValue() });
                    _ = Inheritance.call(node.?, "appendChild", .{ Inheritance.callStatic(ModDomHelper, "createNameValueNodes", .{ document, (jclinit_N67668: { Inheritance.clinit(BasketData); break :jclinit_N67668 Inheritance.Declaring(BasketData, "ITEMTOTAL").ITEMTOTAL; }), Object.toString(Object.of(itemTotal)) }) });
                    _ = Inheritance.call(basketNode.?, "appendChild", .{ node });
                } else {
                    _ = Inheritance.call(self.logUtil.?, "putF", .{ String.plus(String.literal("Product Failed: "), product), self, String.literal("toXmlNode") });
                }
                numberOfResults += 1;
                }
            }
            const totalNumberNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N67850: { Inheritance.clinit(SearchData); break :jclinit_N67850 Inheritance.Declaring(SearchData, "TOTAL_NUMBER_ITEMS").TOTAL_NUMBER_ITEMS; }) }));
            const totalNumberTextNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createTextNode", .{ Object.toString(Object.of(basketInterface.?.getNumberOfItems())) }));
            _ = Inheritance.call(totalNumberNode.?, "appendChild", .{ totalNumberTextNode });
            const totalWeightNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N68013: { Inheritance.clinit(BasketData); break :jclinit_N68013 Inheritance.Declaring(BasketData, "TOTALWEIGHT").TOTALWEIGHT; }) }));
            const totalWeightTextNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createTextNode", .{ Object.toString(Object.of(basketInterface.?.getTotalWeight())) }));
            _ = Inheritance.call(totalWeightNode.?, "appendChild", .{ totalWeightTextNode });
            const subTotalNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createElement", .{ (jclinit_N68176: { Inheritance.clinit(BasketData); break :jclinit_N68176 Inheritance.Declaring(BasketData, "SUBTOTAL").SUBTOTAL; }) }));
            const subTotalTextNode: ?*Node = Inheritance.upcast(?*Node, Inheritance.call(document.?, "createTextNode", .{ Object.toString(Object.of(basketInterface.?.getSubTotal())) }));
            _ = Inheritance.call(subTotalNode.?, "appendChild", .{ subTotalTextNode });
            _ = Inheritance.call(basketNode.?, "appendChild", .{ totalNumberNode });
            _ = Inheritance.call(basketNode.?, "appendChild", .{ totalWeightNode });
            _ = Inheritance.call(basketNode.?, "appendChild", .{ subTotalNode });
            return Inheritance.upcast(?*Node, basketNode);
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68438: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68438 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "XSLLOGGINGERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "FAILURE").*, self, String.literal("toXmlNode"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
    

    pub fn addDomNodeInterfaces(self: *Self) void {
        _ = Inheritance.call(self, "addDomNodeInterface", .{ Inheritance.cast(?*DomNodeInterface, self) });
    }
    

    // throws Exception
    pub fn view(self: *Self) ?*String {
        { // try
            _ = self.addDomNodeInterfaces();
            return Inheritance.upcast(?*String, Inheritance.receiver(&self.base, "view").view());
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68763: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68763 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "TAGHELPERERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("view()"), e });
//             }
//             std.debug.panic("{any}", .{e});
    }
};

