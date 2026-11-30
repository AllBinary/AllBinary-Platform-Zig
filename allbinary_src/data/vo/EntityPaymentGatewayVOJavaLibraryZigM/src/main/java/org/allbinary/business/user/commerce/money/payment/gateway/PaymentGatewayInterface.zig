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
// package org.allbinary.business.user.commerce.money.payment.gateway

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const HashMap = @import("java/util/HashMap.zig").HashMap;
const BasicArrayList = @import("org/allbinary/util/BasicArrayList.zig").BasicArrayList;
const BasicArrayListD = @import("org/allbinary/util/BasicArrayListD.zig").BasicArrayListD;
const TableMappingInterface = @import("org/allbinary/data/tables/TableMappingInterface.zig").TableMappingInterface;
const Exception = @import("java/lang/Exception.zig").Exception;

// Java interface: an implementation is a pointer and a table of functions
pub const PaymentGatewayInterface = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface";
    pointer: *anyopaque,
    object: Object,
    base: TableMappingInterface,
    toStringFn: *const fn (pointer: *anyopaque) ?*String,
    getEnableFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getStoreNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPaymentMethodFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getModeFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestProtocolFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestServerFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestPortFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTestPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getServerProtocolFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getServerFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getServerPortFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getServerPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getPasswordFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyProtocolFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyServerFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyPathFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyPortFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyUserNameFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyPasswordFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTimeoutFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getProxyTimeoutFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial1Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial2Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial3Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial4Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial5Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial6Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial7Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial8Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getSpecial9Fn: *const fn (interface_pointer: *anyopaque) ?*String,
    getLastModifiedFn: *const fn (interface_pointer: *anyopaque) ?*String,
    getTimeEnteredFn: *const fn (interface_pointer: *anyopaque) ?*String,
    setEnableFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setStoreNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setPaymentMethodFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setModeFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTestProtocolFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTestServerFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTestPortFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTestPathFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setServerProtocolFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setServerFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setServerPortFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setServerPathFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setUserNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setPasswordFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyProtocolFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyServerFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyPathFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyPortFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyUserNameFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyPasswordFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTimeoutFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setProxyTimeoutFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial1Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial2Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial3Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial4Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial5Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial6Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial7Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial8Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setSpecial9Fn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setLastModifiedFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    setTimeEnteredFn: *const fn (interface_pointer: *anyopaque, value: ?*String) void,
    toHashMapFn: *const fn (interface_pointer: *anyopaque, isEncrypted: bool) ?*HashMap,
    toVectorFn: *const fn (interface_pointer: *anyopaque, isEncrypted: bool) ?*BasicArrayList,

    pub fn getEnable(self: *Self) ?*String {
        return self.getEnableFn(self.pointer);
    }

    pub fn getStoreName(self: *Self) ?*String {
        return self.getStoreNameFn(self.pointer);
    }

    pub fn getName(self: *Self) ?*String {
        return self.getNameFn(self.pointer);
    }

    pub fn getPaymentMethod(self: *Self) ?*String {
        return self.getPaymentMethodFn(self.pointer);
    }

    pub fn getMode(self: *Self) ?*String {
        return self.getModeFn(self.pointer);
    }

    pub fn getTestProtocol(self: *Self) ?*String {
        return self.getTestProtocolFn(self.pointer);
    }

    pub fn getTestServer(self: *Self) ?*String {
        return self.getTestServerFn(self.pointer);
    }

    pub fn getTestPort(self: *Self) ?*String {
        return self.getTestPortFn(self.pointer);
    }

    pub fn getTestPath(self: *Self) ?*String {
        return self.getTestPathFn(self.pointer);
    }

    pub fn getServerProtocol(self: *Self) ?*String {
        return self.getServerProtocolFn(self.pointer);
    }

    pub fn getServer(self: *Self) ?*String {
        return self.getServerFn(self.pointer);
    }

    pub fn getServerPort(self: *Self) ?*String {
        return self.getServerPortFn(self.pointer);
    }

    pub fn getServerPath(self: *Self) ?*String {
        return self.getServerPathFn(self.pointer);
    }

    pub fn getUserName(self: *Self) ?*String {
        return self.getUserNameFn(self.pointer);
    }

    pub fn getPassword(self: *Self) ?*String {
        return self.getPasswordFn(self.pointer);
    }

    pub fn getProxyProtocol(self: *Self) ?*String {
        return self.getProxyProtocolFn(self.pointer);
    }

    pub fn getProxyServer(self: *Self) ?*String {
        return self.getProxyServerFn(self.pointer);
    }

    pub fn getProxyPath(self: *Self) ?*String {
        return self.getProxyPathFn(self.pointer);
    }

    pub fn getProxyPort(self: *Self) ?*String {
        return self.getProxyPortFn(self.pointer);
    }

    pub fn getProxyUserName(self: *Self) ?*String {
        return self.getProxyUserNameFn(self.pointer);
    }

    pub fn getProxyPassword(self: *Self) ?*String {
        return self.getProxyPasswordFn(self.pointer);
    }

    pub fn getTimeout(self: *Self) ?*String {
        return self.getTimeoutFn(self.pointer);
    }

    pub fn getProxyTimeout(self: *Self) ?*String {
        return self.getProxyTimeoutFn(self.pointer);
    }

    pub fn getSpecial1(self: *Self) ?*String {
        return self.getSpecial1Fn(self.pointer);
    }

    pub fn getSpecial2(self: *Self) ?*String {
        return self.getSpecial2Fn(self.pointer);
    }

    pub fn getSpecial3(self: *Self) ?*String {
        return self.getSpecial3Fn(self.pointer);
    }

    pub fn getSpecial4(self: *Self) ?*String {
        return self.getSpecial4Fn(self.pointer);
    }

    pub fn getSpecial5(self: *Self) ?*String {
        return self.getSpecial5Fn(self.pointer);
    }

    pub fn getSpecial6(self: *Self) ?*String {
        return self.getSpecial6Fn(self.pointer);
    }

    pub fn getSpecial7(self: *Self) ?*String {
        return self.getSpecial7Fn(self.pointer);
    }

    pub fn getSpecial8(self: *Self) ?*String {
        return self.getSpecial8Fn(self.pointer);
    }

    pub fn getSpecial9(self: *Self) ?*String {
        return self.getSpecial9Fn(self.pointer);
    }

    pub fn getLastModified(self: *Self) ?*String {
        return self.getLastModifiedFn(self.pointer);
    }

    pub fn getTimeEntered(self: *Self) ?*String {
        return self.getTimeEnteredFn(self.pointer);
    }

    pub fn setEnable(self: *Self, value: ?*String) void {
        return self.setEnableFn(self.pointer, value);
    }

    pub fn setStoreName(self: *Self, value: ?*String) void {
        return self.setStoreNameFn(self.pointer, value);
    }

    pub fn setName(self: *Self, value: ?*String) void {
        return self.setNameFn(self.pointer, value);
    }

    pub fn setPaymentMethod(self: *Self, value: ?*String) void {
        return self.setPaymentMethodFn(self.pointer, value);
    }

    pub fn setMode(self: *Self, value: ?*String) void {
        return self.setModeFn(self.pointer, value);
    }

    pub fn setTestProtocol(self: *Self, value: ?*String) void {
        return self.setTestProtocolFn(self.pointer, value);
    }

    pub fn setTestServer(self: *Self, value: ?*String) void {
        return self.setTestServerFn(self.pointer, value);
    }

    pub fn setTestPort(self: *Self, value: ?*String) void {
        return self.setTestPortFn(self.pointer, value);
    }

    pub fn setTestPath(self: *Self, value: ?*String) void {
        return self.setTestPathFn(self.pointer, value);
    }

    pub fn setServerProtocol(self: *Self, value: ?*String) void {
        return self.setServerProtocolFn(self.pointer, value);
    }

    pub fn setServer(self: *Self, value: ?*String) void {
        return self.setServerFn(self.pointer, value);
    }

    pub fn setServerPort(self: *Self, value: ?*String) void {
        return self.setServerPortFn(self.pointer, value);
    }

    pub fn setServerPath(self: *Self, value: ?*String) void {
        return self.setServerPathFn(self.pointer, value);
    }

    pub fn setUserName(self: *Self, value: ?*String) void {
        return self.setUserNameFn(self.pointer, value);
    }

    pub fn setPassword(self: *Self, value: ?*String) void {
        return self.setPasswordFn(self.pointer, value);
    }

    pub fn setProxyProtocol(self: *Self, value: ?*String) void {
        return self.setProxyProtocolFn(self.pointer, value);
    }

    pub fn setProxyServer(self: *Self, value: ?*String) void {
        return self.setProxyServerFn(self.pointer, value);
    }

    pub fn setProxyPath(self: *Self, value: ?*String) void {
        return self.setProxyPathFn(self.pointer, value);
    }

    pub fn setProxyPort(self: *Self, value: ?*String) void {
        return self.setProxyPortFn(self.pointer, value);
    }

    pub fn setProxyUserName(self: *Self, value: ?*String) void {
        return self.setProxyUserNameFn(self.pointer, value);
    }

    pub fn setProxyPassword(self: *Self, value: ?*String) void {
        return self.setProxyPasswordFn(self.pointer, value);
    }

    pub fn setTimeout(self: *Self, value: ?*String) void {
        return self.setTimeoutFn(self.pointer, value);
    }

    pub fn setProxyTimeout(self: *Self, value: ?*String) void {
        return self.setProxyTimeoutFn(self.pointer, value);
    }

    pub fn setSpecial1(self: *Self, value: ?*String) void {
        return self.setSpecial1Fn(self.pointer, value);
    }

    pub fn setSpecial2(self: *Self, value: ?*String) void {
        return self.setSpecial2Fn(self.pointer, value);
    }

    pub fn setSpecial3(self: *Self, value: ?*String) void {
        return self.setSpecial3Fn(self.pointer, value);
    }

    pub fn setSpecial4(self: *Self, value: ?*String) void {
        return self.setSpecial4Fn(self.pointer, value);
    }

    pub fn setSpecial5(self: *Self, value: ?*String) void {
        return self.setSpecial5Fn(self.pointer, value);
    }

    pub fn setSpecial6(self: *Self, value: ?*String) void {
        return self.setSpecial6Fn(self.pointer, value);
    }

    pub fn setSpecial7(self: *Self, value: ?*String) void {
        return self.setSpecial7Fn(self.pointer, value);
    }

    pub fn setSpecial8(self: *Self, value: ?*String) void {
        return self.setSpecial8Fn(self.pointer, value);
    }

    pub fn setSpecial9(self: *Self, value: ?*String) void {
        return self.setSpecial9Fn(self.pointer, value);
    }

    pub fn setLastModified(self: *Self, value: ?*String) void {
        return self.setLastModifiedFn(self.pointer, value);
    }

    pub fn setTimeEntered(self: *Self, value: ?*String) void {
        return self.setTimeEnteredFn(self.pointer, value);
    }

    pub fn toHashMap(self: *Self, isEncrypted: bool) ?*HashMap {
        return self.toHashMapFn(self.pointer, isEncrypted);
    }

    pub fn toVector(self: *Self, isEncrypted: bool) ?*BasicArrayList {
        return self.toVectorFn(self.pointer, isEncrypted);
    }

    pub fn toString(self: *Self) ?*String {
        return self.toStringFn(self.pointer);
    }

    // The interface value of an object with the methods. Like a Java class a method can be declared by the object or a superclass.
    pub fn of(object: anytype) ?*Self {
        const ImplementationType = @TypeOf(object);
        if (comptime Inheritance.extendsInterface(ImplementationType, Self)) return Inheritance.interfaceBaseOf(Self, object);
        const Methods = struct {
            fn toString(pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(pointer));
                return String.valueOf(implementation);
            }
            fn getEnable(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getEnable").getEnable());
            }
            fn getStoreName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getStoreName").getStoreName());
            }
            fn getName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getName").getName());
            }
            fn getPaymentMethod(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPaymentMethod").getPaymentMethod());
            }
            fn getMode(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getMode").getMode());
            }
            fn getTestProtocol(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestProtocol").getTestProtocol());
            }
            fn getTestServer(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestServer").getTestServer());
            }
            fn getTestPort(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestPort").getTestPort());
            }
            fn getTestPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTestPath").getTestPath());
            }
            fn getServerProtocol(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getServerProtocol").getServerProtocol());
            }
            fn getServer(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getServer").getServer());
            }
            fn getServerPort(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getServerPort").getServerPort());
            }
            fn getServerPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getServerPath").getServerPath());
            }
            fn getUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getUserName").getUserName());
            }
            fn getPassword(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getPassword").getPassword());
            }
            fn getProxyProtocol(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyProtocol").getProxyProtocol());
            }
            fn getProxyServer(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyServer").getProxyServer());
            }
            fn getProxyPath(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyPath").getProxyPath());
            }
            fn getProxyPort(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyPort").getProxyPort());
            }
            fn getProxyUserName(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyUserName").getProxyUserName());
            }
            fn getProxyPassword(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyPassword").getProxyPassword());
            }
            fn getTimeout(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTimeout").getTimeout());
            }
            fn getProxyTimeout(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getProxyTimeout").getProxyTimeout());
            }
            fn getSpecial1(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial1").getSpecial1());
            }
            fn getSpecial2(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial2").getSpecial2());
            }
            fn getSpecial3(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial3").getSpecial3());
            }
            fn getSpecial4(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial4").getSpecial4());
            }
            fn getSpecial5(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial5").getSpecial5());
            }
            fn getSpecial6(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial6").getSpecial6());
            }
            fn getSpecial7(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial7").getSpecial7());
            }
            fn getSpecial8(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial8").getSpecial8());
            }
            fn getSpecial9(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getSpecial9").getSpecial9());
            }
            fn getLastModified(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getLastModified").getLastModified());
            }
            fn getTimeEntered(interface_pointer: *anyopaque) ?*String {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*String, Inheritance.receiver(implementation, "getTimeEntered").getTimeEntered());
            }
            fn setEnable(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setEnable", .{ value });
            }
            fn setStoreName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setStoreName", .{ value });
            }
            fn setName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setName", .{ value });
            }
            fn setPaymentMethod(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPaymentMethod", .{ value });
            }
            fn setMode(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setMode", .{ value });
            }
            fn setTestProtocol(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTestProtocol", .{ value });
            }
            fn setTestServer(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTestServer", .{ value });
            }
            fn setTestPort(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTestPort", .{ value });
            }
            fn setTestPath(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTestPath", .{ value });
            }
            fn setServerProtocol(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setServerProtocol", .{ value });
            }
            fn setServer(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setServer", .{ value });
            }
            fn setServerPort(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setServerPort", .{ value });
            }
            fn setServerPath(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setServerPath", .{ value });
            }
            fn setUserName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setUserName", .{ value });
            }
            fn setPassword(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setPassword", .{ value });
            }
            fn setProxyProtocol(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyProtocol", .{ value });
            }
            fn setProxyServer(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyServer", .{ value });
            }
            fn setProxyPath(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyPath", .{ value });
            }
            fn setProxyPort(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyPort", .{ value });
            }
            fn setProxyUserName(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyUserName", .{ value });
            }
            fn setProxyPassword(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyPassword", .{ value });
            }
            fn setTimeout(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTimeout", .{ value });
            }
            fn setProxyTimeout(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setProxyTimeout", .{ value });
            }
            fn setSpecial1(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial1", .{ value });
            }
            fn setSpecial2(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial2", .{ value });
            }
            fn setSpecial3(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial3", .{ value });
            }
            fn setSpecial4(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial4", .{ value });
            }
            fn setSpecial5(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial5", .{ value });
            }
            fn setSpecial6(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial6", .{ value });
            }
            fn setSpecial7(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial7", .{ value });
            }
            fn setSpecial8(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial8", .{ value });
            }
            fn setSpecial9(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setSpecial9", .{ value });
            }
            fn setLastModified(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setLastModified", .{ value });
            }
            fn setTimeEntered(interface_pointer: *anyopaque, value: ?*String) void {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.call(implementation, "setTimeEntered", .{ value });
            }
            fn toHashMap(interface_pointer: *anyopaque, isEncrypted: bool) ?*HashMap {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*HashMap, Inheritance.call(implementation, "toHashMap", .{ isEncrypted }));
            }
            fn toVector(interface_pointer: *anyopaque, isEncrypted: bool) ?*BasicArrayList {
                const implementation: ImplementationType = @ptrCast(@alignCast(interface_pointer));
                return Inheritance.upcast(?*BasicArrayList, Inheritance.call(implementation, "toVector", .{ isEncrypted }));
            }
        };
        const this = allocator.create(Self) catch unreachable;
        this.* = .{ .pointer = object, .object = Object.of(object).?, .base = TableMappingInterface.of(object).?.*, .toStringFn = Methods.toString, .getEnableFn = Methods.getEnable, .getStoreNameFn = Methods.getStoreName, .getNameFn = Methods.getName, .getPaymentMethodFn = Methods.getPaymentMethod, .getModeFn = Methods.getMode, .getTestProtocolFn = Methods.getTestProtocol, .getTestServerFn = Methods.getTestServer, .getTestPortFn = Methods.getTestPort, .getTestPathFn = Methods.getTestPath, .getServerProtocolFn = Methods.getServerProtocol, .getServerFn = Methods.getServer, .getServerPortFn = Methods.getServerPort, .getServerPathFn = Methods.getServerPath, .getUserNameFn = Methods.getUserName, .getPasswordFn = Methods.getPassword, .getProxyProtocolFn = Methods.getProxyProtocol, .getProxyServerFn = Methods.getProxyServer, .getProxyPathFn = Methods.getProxyPath, .getProxyPortFn = Methods.getProxyPort, .getProxyUserNameFn = Methods.getProxyUserName, .getProxyPasswordFn = Methods.getProxyPassword, .getTimeoutFn = Methods.getTimeout, .getProxyTimeoutFn = Methods.getProxyTimeout, .getSpecial1Fn = Methods.getSpecial1, .getSpecial2Fn = Methods.getSpecial2, .getSpecial3Fn = Methods.getSpecial3, .getSpecial4Fn = Methods.getSpecial4, .getSpecial5Fn = Methods.getSpecial5, .getSpecial6Fn = Methods.getSpecial6, .getSpecial7Fn = Methods.getSpecial7, .getSpecial8Fn = Methods.getSpecial8, .getSpecial9Fn = Methods.getSpecial9, .getLastModifiedFn = Methods.getLastModified, .getTimeEnteredFn = Methods.getTimeEntered, .setEnableFn = Methods.setEnable, .setStoreNameFn = Methods.setStoreName, .setNameFn = Methods.setName, .setPaymentMethodFn = Methods.setPaymentMethod, .setModeFn = Methods.setMode, .setTestProtocolFn = Methods.setTestProtocol, .setTestServerFn = Methods.setTestServer, .setTestPortFn = Methods.setTestPort, .setTestPathFn = Methods.setTestPath, .setServerProtocolFn = Methods.setServerProtocol, .setServerFn = Methods.setServer, .setServerPortFn = Methods.setServerPort, .setServerPathFn = Methods.setServerPath, .setUserNameFn = Methods.setUserName, .setPasswordFn = Methods.setPassword, .setProxyProtocolFn = Methods.setProxyProtocol, .setProxyServerFn = Methods.setProxyServer, .setProxyPathFn = Methods.setProxyPath, .setProxyPortFn = Methods.setProxyPort, .setProxyUserNameFn = Methods.setProxyUserName, .setProxyPasswordFn = Methods.setProxyPassword, .setTimeoutFn = Methods.setTimeout, .setProxyTimeoutFn = Methods.setProxyTimeout, .setSpecial1Fn = Methods.setSpecial1, .setSpecial2Fn = Methods.setSpecial2, .setSpecial3Fn = Methods.setSpecial3, .setSpecial4Fn = Methods.setSpecial4, .setSpecial5Fn = Methods.setSpecial5, .setSpecial6Fn = Methods.setSpecial6, .setSpecial7Fn = Methods.setSpecial7, .setSpecial8Fn = Methods.setSpecial8, .setSpecial9Fn = Methods.setSpecial9, .setLastModifiedFn = Methods.setLastModified, .setTimeEnteredFn = Methods.setTimeEntered, .toHashMapFn = Methods.toHashMap, .toVectorFn = Methods.toVector };
        return this;
    }
};

