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
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFrontData = @import("org/allbinary/business/context/modules/storefront/StoreFrontData.zig").StoreFrontData;
const StoreFrontFactory = @import("org/allbinary/business/context/modules/storefront/StoreFrontFactory.zig").StoreFrontFactory;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const BasketInterface = @import("org/allbinary/business/user/commerce/inventory/basket/BasketInterface.zig").BasketInterface;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const TagHelper = @import("admin/taghelpers/TagHelper.zig").TagHelper;
const Boolean = @import("java/lang/Boolean.zig").Boolean;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const BasketHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.BasketHelper";
    base: TagHelper = undefined,
    logUtil: ?*LogUtil = null,
    weblisketSession: ?*WeblisketSession = null,
    storeFrontInterface: ?*StoreFrontInterface = null,
    propertiesHashMap: ?*HashMap = null,
    pageContext: ?*PageContext = null,
    MAX: i32 = 0,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        this.storeFrontInterface = null;
        
        
        this.MAX = 200;
    }
    

    pub fn create2(hashMap: ?*HashMap, pageContext: ?*PageContext) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(hashMap, pageContext);
        return this;
    }

    pub fn jinit2(this: *Self, hashMap: ?*HashMap, pageContext: ?*PageContext) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        this.propertiesHashMap = hashMap;
        this.pageContext = pageContext;
        const storeName: ?*String = Inheritance.upcast(?*String, Inheritance.cast(?*String, Inheritance.call(this.propertiesHashMap.?, "get", .{ Inheritance.fieldPointer(StoreFrontData.getInstance().?, "NAME").* })));
        if (!Object.isNull(storeName)) {
            this.storeFrontInterface = Inheritance.upcast(@TypeOf(this.storeFrontInterface), Inheritance.callStatic(StoreFrontFactory, "getInstance", .{ storeName }));
        }
        this.weblisketSession = Inheritance.callStatic(WeblisketSession, "create2", .{ hashMap, pageContext });
        Inheritance.bindOverrides(this);
    }
    

    pub fn isBasketEmpty(self: *Self) ?*Boolean {
        { // try
            const basket: ?*BasketInterface = Inheritance.upcast(?*BasketInterface, Inheritance.receiverOf(self.weblisketSession.?.getOrder().?, "getBasket").getBasket());
            if (Inheritance.arithmetic(.less_equal, Inheritance.receiverOf(basket.?.getNumberOfItems().?, "intValue").intValue(), 0)) {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66634: { Inheritance.clinit(Boolean); break :jclinit_N66634 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
            } else {
                return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66607: { Inheritance.clinit(Boolean); break :jclinit_N66607 Inheritance.Declaring(Boolean, "FALSE").FALSE; })));
            }
        }
        // catch (Exception e):
//             if (Inheritance.call((jclinit_N66676: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66676 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("isBasketEmpty()"), e });
//             }
//             return Inheritance.upcast(?*Boolean, Inheritance.upcast(?*Boolean, (jclinit_N66791: { Inheritance.clinit(Boolean); break :jclinit_N66791 Inheritance.Declaring(Boolean, "TRUE").TRUE; })));
    }
};

