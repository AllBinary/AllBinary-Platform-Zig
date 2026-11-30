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
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFront = @import("org/allbinary/business/context/modules/storefront/StoreFront.zig").StoreFront;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const StoreFrontFactory = @import("org/allbinary/business/context/modules/storefront/StoreFrontFactory.zig").StoreFrontFactory;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const BasketData = @import("org/allbinary/business/user/commerce/inventory/basket/BasketData.zig").BasketData;
const BasketInterface = @import("org/allbinary/business/user/commerce/inventory/basket/BasketInterface.zig").BasketInterface;
const BasicItemData = @import("org/allbinary/business/user/commerce/inventory/item/BasicItemData.zig").BasicItemData;
const InventoryEntityFactory = @import("org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory.zig").InventoryEntityFactory;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TagHelper = @import("admin/taghelpers/TagHelper.zig").TagHelper;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasketRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BasketRequestHelper";
    base: TagHelper = undefined,
    logUtil: ?*LogUtil = null,
    basicItemData: ?*BasicItemData = null,
    weblisketSession: ?*WeblisketSession = null,
    storeFrontInterface: ?*StoreFrontInterface = null,
    propertiesHashMap: ?*HashMap = null,
    pageContext: ?*PageContext = null,
    request: ?*HttpServletRequest = null,
    id: ?*String = null,
    num: ?*String = null,
    MAX: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.basicItemData = Inheritance.upcast(?*BasicItemData, BasicItemData.getInstance());
        
        this.storeFrontInterface = null;
        
        
        
        this.id = null;
        this.num = null;
        this.MAX = 200;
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
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        const storeName: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* })));
        if (!Object.isNull(storeName)) {
            this.storeFrontInterface = Inheritance.upcast(@TypeOf(this.storeFrontInterface), Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ storeName }));
        } else {
            this.storeFrontInterface = Inheritance.upcast(@TypeOf(this.storeFrontInterface), StoreFront.create());
        }
        this.weblisketSession = Inheritance.callStatic(WeblisketSession, "create2", .{ propertiesHashMap, pageContext });
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    pub fn getFormData(self: *Self) void {
        self.id = Inheritance.upcast(@TypeOf(self.id), Inheritance.call(self.request.?, "getParameter", .{ Inheritance.fieldPointer(self.basicItemData.?, "ID").* }));
        self.num = Inheritance.upcast(@TypeOf(self.num), Inheritance.call(self.request.?, "getParameter", .{ (jclinit_N67061: { Inheritance.clinit(BasketData); break :jclinit_N67061 Inheritance.Declaring(BasketData, "ITEMTOTALINBASKET").ITEMTOTALINBASKET; }) }));
    }
    

    pub fn addItemToBasket(self: *Self) ?*Boolean {
        { // try
            if (!Object.isNull(self.id) and !Object.isNull(self.num)) {
                const basket: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, Inheritance.receiverOf(self.weblisketSession.?.getOrder().?, "getBasket").getBasket());
                if (Object.isNull(Inheritance.call(Inheritance.receiverOf(InventoryEntityFactory.getInstance().?, "getInventoryEntityInstance").getInventoryEntityInstance().?, "getItem", .{ self.id }))) {
                    return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67284: { Inheritance.clinit(Boolean); break :jclinit_N67284 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
                }
                _ = Inheritance.call(basket.?, "addItem", .{ self.id, self.num });
            }
            if (Inheritance.call((jclinit_N67359: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67359 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Successfully added item to Basket"), self, String.literal("addItemToBasket()") });
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67451: { Inheritance.clinit(Boolean); break :jclinit_N67451 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67490: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67490 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("addItemToBasket()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67605: { Inheritance.clinit(Boolean); break :jclinit_N67605 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn removeItemFromBasket(self: *Self) ?*Boolean {
        { // try
            if (!Object.isNull(self.id)) {
                const basket: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, Inheritance.receiverOf(self.weblisketSession.?.getOrder().?, "getBasket").getBasket());
                _ = Inheritance.call(basket.?, "removeItem", .{ self.id });
            }
            if (Inheritance.call((jclinit_N67810: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67810 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Successfully removed item from Basket"), self, String.literal("removeItemFromBasket()") });
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N67902: { Inheritance.clinit(Boolean); break :jclinit_N67902 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N67941: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67941 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("removeItemFromBasket()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68056: { Inheritance.clinit(Boolean); break :jclinit_N68056 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
    

    pub fn adjustBasket(self: *Self) ?*Boolean {
        { // try
            const basket: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, Inheritance.receiverOf(self.weblisketSession.?.getOrder().?, "getBasket").getBasket());
            if (!Object.isNull(self.id) and !Object.isNull(self.num)) {
                _ = Inheritance.call(basket.?, "adjustItem", .{ self.id, self.num });
            }
            if (Inheritance.call((jclinit_N68293: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68293 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ String.literal("Successfull Adjusted Basket"), self, String.literal("adjustBasket()") });
            }
            return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68389: { Inheritance.clinit(Boolean); break :jclinit_N68389 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N68428: { Inheritance.clinit(LogConfigTypes); break :jclinit_N68428 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("adjustBasket()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N68543: { Inheritance.clinit(Boolean); break :jclinit_N68543 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
    }
};

