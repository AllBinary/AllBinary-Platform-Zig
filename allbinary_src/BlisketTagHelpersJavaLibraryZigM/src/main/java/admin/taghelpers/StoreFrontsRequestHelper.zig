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
// const HttpServletRequest = @import("javax/servlet/http/HttpServletRequest.zig").HttpServletRequest;
// const PageContext = @import("javax/servlet/jsp/PageContext.zig").PageContext;
const StoreFront = @import("org/allbinary/business/context/modules/storefront/StoreFront.zig").StoreFront;
const StoreFrontInterface = @import("org/allbinary/business/context/modules/storefront/StoreFrontInterface.zig").StoreFrontInterface;
const Portion = @import("org/allbinary/business/installer/Portion.zig").Portion;
const StoreFrontsEntityFactory = @import("org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory.zig").StoreFrontsEntityFactory;
const WeblisketSession = @import("org/allbinary/logic/communication/http/request/session/WeblisketSession.zig").WeblisketSession;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const UserEmailEventNameData = @import("org/allbinary/logic/communication/smtp/event/UserEmailEventNameData.zig").UserEmailEventNameData;
const UserEmailEventHandler = @import("org/allbinary/logic/communication/smtp/event/handler/UserEmailEventHandler.zig").UserEmailEventHandler;
const AdminUserEmailEventHandlerSingletons = @import("org/allbinary/logic/communication/smtp/event/handler/factory/AdminUserEmailEventHandlerSingletons.zig").AdminUserEmailEventHandlerSingletons;
const StoreAdminUserEmailEventHandlerSingletons = @import("org/allbinary/logic/communication/smtp/event/handler/factory/StoreAdminUserEmailEventHandlerSingletons.zig").StoreAdminUserEmailEventHandlerSingletons;
const AdminEmailInfo = @import("org/allbinary/logic/communication/smtp/info/AdminEmailInfo.zig").AdminEmailInfo;
const BasicEmailInfo = @import("org/allbinary/logic/communication/smtp/info/BasicEmailInfo.zig").BasicEmailInfo;
const EmailInfo = @import("org/allbinary/logic/communication/smtp/info/EmailInfo.zig").EmailInfo;
const StoreEmailInfo = @import("org/allbinary/logic/communication/smtp/info/StoreEmailInfo.zig").StoreEmailInfo;
const StringMaker = @import("org/allbinary/logic/string/StringMaker.zig").StringMaker;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const ServiceClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.zig").ServiceClientInformationInterfaceFactory;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const StoreFrontsRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.StoreFrontsRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    pageContext: ?*PageContext = null,
    request: ?*HttpServletRequest = null,
    weblisketSession: ?*WeblisketSession = null,
    storeName: ?*String = null,
    modifyingStoreFrontInterface: ?*StoreFrontInterface = null,
    portion: ?*Portion = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, ServiceClientInformationInterfaceFactory.getInstance());
        
        
        
        this.storeName = null;
        this.modifyingStoreFrontInterface = null;
        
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
        this.pageContext = pageContext;
        this.request = Inheritance.upcast(@TypeOf(this.request), Inheritance.cast(?*HttpServletRequest, pageContext.?.getRequest()));
        this.weblisketSession = Inheritance.callStatic(WeblisketSession, "create2", .{ hashMap, pageContext });
        this.portion = Inheritance.callStatic(Portion, "create1", .{ hashMap });
        _ = this.getFormData();
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn getFormData(self: *Self) void {
        self.storeName = Inheritance.upcast(@TypeOf(self.storeName), self.weblisketSession.?.getStoreName());
        self.modifyingStoreFrontInterface = Inheritance.upcast(@TypeOf(self.modifyingStoreFrontInterface), Inheritance.cast(?*StoreFrontInterface, Inheritance.callStatic(StoreFront, "create1", .{ self.request })));
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Updated Successfully");
            const hashMapData: ?*HashMap = Inheritance.upcast(?*HashMap, Inheritance.receiver(self.modifyingStoreFrontInterface.?, "toHashMap").toHashMap());
            _ = Inheritance.call(Inheritance.receiverOf(StoreFrontsEntityFactory.getInstance().?, "getStoreFrontsEntityInstance").getStoreFrontsEntityInstance().?, "update", .{ hashMapData });
            if (Inheritance.call((jclinit_N67326: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67326 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to update storefronts table"); _ = @"error";
//             if (Inheritance.call((jclinit_N67484: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67484 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    // throws Exception
    pub fn sendStoreCreatedEmails(self: *Self) void {
        const storeManagerEmailSubject: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Store Manager Nofification For Store: "), Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getName").getName()));
        const adminEmailSubject: ?*String = Inheritance.upcast(?*String, String.plus(String.literal("Admin Notification For Store: "), Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getName").getName()));
        const stringBuffer: ?*StringMaker = StringMaker.create();
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Store Created: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getName").getName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\n\n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Click here for the Admin Interface:\n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getCurrentHomeHostName").getCurrentHomeHostName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("/admin/login.jsp\n\n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Goto Your Store:\n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getCurrentHomeHostName").getCurrentHomeHostName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ Inheritance.receiver(self.modifyingStoreFrontInterface.?, "getName").getName() });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("/index.jsp") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("\n\n") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("UserName: ") });
        _ = Inheritance.call(stringBuffer.?, "append", .{ self.weblisketSession.?.getUserName() });
        const adminEmailTextBody: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
        const adminBasicEmailInfo: ?*BasicEmailInfo = Inheritance.upcast(?*BasicEmailInfo, Inheritance.cast(?*BasicEmailInfo, Inheritance.callStatic(AdminEmailInfo, "create2", .{ adminEmailSubject, adminEmailTextBody })));
        const storeAdminBasicEmailInfo: ?*BasicEmailInfo = Inheritance.upcast(?*BasicEmailInfo, Inheritance.cast(?*BasicEmailInfo, Inheritance.callStatic(StoreEmailInfo, "create3", .{ self.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody })));
        const storeAdminEmailInfo: ?*EmailInfo = Inheritance.callStatic(EmailInfo, "create1", .{ storeAdminBasicEmailInfo });
        const adminEmailInfo: ?*EmailInfo = Inheritance.callStatic(EmailInfo, "create1", .{ adminBasicEmailInfo });
        const adminUserEmailEventHandler: ?*UserEmailEventHandler = Inheritance.upcast(?*UserEmailEventHandler, Inheritance.call(AdminUserEmailEventHandlerSingletons.getInstance().?, "getInstance", .{ self.abeClientInformation, (jclinit_N68576: { Inheritance.clinit(UserEmailEventNameData); break :jclinit_N68576 Inheritance.Declaring(UserEmailEventNameData, "STORECREATED").STORECREATED; }) }));
        const storeAdminUserEmailEventHandler: ?*UserEmailEventHandler = Inheritance.upcast(?*UserEmailEventHandler, Inheritance.call(StoreAdminUserEmailEventHandlerSingletons.getInstance().?, "getInstance", .{ (jclinit_N68650: { Inheritance.clinit(UserEmailEventNameData); break :jclinit_N68650 Inheritance.Declaring(UserEmailEventNameData, "STORECREATED").STORECREATED; }), self.abeClientInformation, self.modifyingStoreFrontInterface }));
        _ = Inheritance.call(storeAdminUserEmailEventHandler.?, "receiveEmailInfo", .{ (jclinit_N68726: { Inheritance.clinit(UserEmailEventNameData); break :jclinit_N68726 Inheritance.Declaring(UserEmailEventNameData, "STORECREATED").STORECREATED; }), storeAdminEmailInfo });
        _ = Inheritance.call(adminUserEmailEventHandler.?, "receiveEmailInfo", .{ (jclinit_N68773: { Inheritance.clinit(UserEmailEventNameData); break :jclinit_N68773 Inheritance.Declaring(UserEmailEventNameData, "STORECREATED").STORECREATED; }), adminEmailInfo });
    }
    

    pub fn install(self: *Self) ?*String {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const stringBuffer: ?*StringMaker = StringMaker.create();
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal("Intall StoreFront Successfully: ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.receiverOf(self.portion.?.getCurrent().?, "intValue").intValue()) });
            _ = Inheritance.call(stringBuffer.?, "append", .{ String.literal(" of ") });
            _ = Inheritance.call(stringBuffer.?, "appendint", .{ Inheritance.number(i32, Inheritance.receiverOf(self.portion.?.getTotal().?, "intValue").intValue()) });
            const success: ?*String = Inheritance.upcast(?*String, Object.toString(Object.of(stringBuffer)));
            _ = Inheritance.call(self.modifyingStoreFrontInterface.?, "install", .{ Inheritance.receiverOf(self.portion.?.getCurrent().?, "intValue").intValue(), Inheritance.receiverOf(self.portion.?.getTotal().?, "intValue").intValue() });
            if (Inheritance.call((jclinit_N69170: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69170 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("install()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to Install storefront"); _ = @"error";
//             if (Inheritance.call((jclinit_N69328: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69328 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("install()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn insert(self: *Self) ?*String {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        { // try
            const success: ?*String = String.literal("Added Successfully");
            const values: ?*BasicArrayList = Inheritance.upcast(?*BasicArrayList, Inheritance.receiver(self.modifyingStoreFrontInterface.?, "toVector").toVector());
            _ = Inheritance.call(Inheritance.receiverOf(StoreFrontsEntityFactory.getInstance().?, "getStoreFrontsEntityInstance").getStoreFrontsEntityInstance().?, "insert", .{ values });
            if (Inheritance.call((jclinit_N69650: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69650 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("insert()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to add storefront"); _ = @"error";
//             if (Inheritance.call((jclinit_N69808: { Inheritance.clinit(LogConfigTypes); break :jclinit_N69808 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("insert()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn delete(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Delete Successfully");
            _ = Inheritance.call(Inheritance.receiverOf(StoreFrontsEntityFactory.getInstance().?, "getStoreFrontsEntityInstance").getStoreFrontsEntityInstance().?, "delete", .{ self.storeName });
            if (Inheritance.call((jclinit_N70087: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70087 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to delete storefronts table"); _ = @"error";
//             if (Inheritance.call((jclinit_N70245: { Inheritance.clinit(LogConfigTypes); break :jclinit_N70245 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

