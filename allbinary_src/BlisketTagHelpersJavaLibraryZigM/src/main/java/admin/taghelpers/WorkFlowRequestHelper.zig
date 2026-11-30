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
const WorkFlowEntityFactory = @import("org/allbinary/data/tables/workflow/WorkFlowEntityFactory.zig").WorkFlowEntityFactory;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const NewWorkFlowFactory = @import("org/allbinary/logic/control/workflow/NewWorkFlowFactory.zig").NewWorkFlowFactory;
const WorkFlowData = @import("org/allbinary/logic/control/workflow/WorkFlowData.zig").WorkFlowData;
const WorkFlowInterface = @import("org/allbinary/logic/control/workflow/WorkFlowInterface.zig").WorkFlowInterface;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const AbeClientInformationInterface = @import("org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.zig").AbeClientInformationInterface;
const ServiceClientInformationInterfaceFactory = @import("org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.zig").ServiceClientInformationInterfaceFactory;
const LogConfigTypeFactory = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.zig").LogConfigTypeFactory;
const LogConfigTypes = @import("org/allbinary/logic/communication/log/config/type/LogConfigTypes.zig").LogConfigTypes;
const ModifyTable = @import("admin/taghelpers/ModifyTable.zig").ModifyTable;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const WorkFlowRequestHelper = struct {
    const Self = @This();
    pub const java_name = "admin.taghelpers.WorkFlowRequestHelper";
    base: ModifyTable = undefined,
    logUtil: ?*LogUtil = null,
    abeClientInformation: ?*AbeClientInformationInterface = null,
    workFlowInterface: ?*WorkFlowInterface = null,

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        this.abeClientInformation = Inheritance.upcast(?*AbeClientInformationInterface, ServiceClientInformationInterfaceFactory.getInstance());
        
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
        this.workFlowInterface = Inheritance.upcast(@TypeOf(this.workFlowInterface), Inheritance.call(NewWorkFlowFactory.getInstance().?, "getInstance", .{ this.abeClientInformation, hashMap, pageContext }));
        Inheritance.bindOverrides(this);
    }
    

    // throws Exception
    pub fn delete(self: *Self) ?*String {
        { // try
            const stringUtil: ?*StringUtil = Inheritance.upcast(?*StringUtil, StringUtil.getInstance());
            _ = Inheritance.call(Inheritance.receiverOf(WorkFlowEntityFactory.getInstance().?, "create2").create2().?, "delete", .{ self.workFlowInterface.?.getName(), Inheritance.fieldPointer(stringUtil.?, "EMPTY_STRING").* });
            const success: ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(String.literal("Successfully Removed the workflow with "), Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").*), String.literal("= ")), self.workFlowInterface.?.getName()), String.literal(" from ")));
            if (Inheritance.call((jclinit_N66534: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66534 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("delete()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             { // try
//                 const @"error": ?*String = Inheritance.upcast(?*String, String.plus(String.plus(String.plus(String.plus(String.literal("Failed to remove workflow with "), Inheritance.fieldPointer(WorkFlowData.getInstance().?, "NAME").*), String.literal("= ")), self.workFlowInterface.?.getName()), String.literal(" from "))); _ = @"error";
//                 if (Inheritance.call((jclinit_N66775: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66775 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                     _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e });
//                 }
//                 std.debug.panic("{any}", .{exception: { _ = .{ e }; break :exception error.Exception; }});
//             }
//             // catch (Exception e2):
// //                 const @"error": ?*String = String.literal("Failed to get data from workflowinterface to set error string"); _ = @"error";
// //                 if (Inheritance.call((jclinit_N66971: { Inheritance.clinit(LogConfigTypes); break :jclinit_N66971 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
// //                     _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("delete()"), e2 });
// //                 }
// //                 return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn insert(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("New User Successfully added to the Users Table");
            if (Inheritance.call((jclinit_N67233: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67233 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("add()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to add User"); _ = @"error";
//             if (Inheritance.call((jclinit_N67391: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67391 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("add()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
    

    pub fn update(self: *Self) ?*String {
        { // try
            const success: ?*String = String.literal("Updated WorkFlow Successfully");
            if (Inheritance.call((jclinit_N67620: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67620 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGS").* })) {
                _ = Inheritance.call(self.logUtil.?, "putF", .{ success, self, String.literal("update()") });
            }
            return Inheritance.upcast(?*String, success);
        }
        // catch (Exception e):
//             const @"error": ?*String = String.literal("Failed to update WorkFlow"); _ = @"error";
//             if (Inheritance.call((jclinit_N67778: { Inheritance.clinit(LogConfigTypes); break :jclinit_N67778 Inheritance.Declaring(LogConfigTypes, "LOGGING").LOGGING; }).?, "contains", .{ Inheritance.fieldPointer(LogConfigTypeFactory.getInstance().?, "SQLTAGSERROR").* })) {
//                 _ = Inheritance.call(self.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, String.literal("update()"), e });
//             }
//             return Inheritance.upcast(?*String, @"error");
    }
};

