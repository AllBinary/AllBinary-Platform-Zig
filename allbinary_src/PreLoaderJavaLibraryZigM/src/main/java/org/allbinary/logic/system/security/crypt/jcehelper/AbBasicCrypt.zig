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
// package org.allbinary.logic.system.security.crypt.jcehelper

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const Provider = @import("java/security/Provider.zig").Provider;
const Security = @import("java/security/Security.zig").Security;
const KeySpec = @import("java/security/spec/KeySpec.zig").KeySpec;
const Cipher = @import("javax/crypto/Cipher.zig").Cipher;
const SecretKey = @import("javax/crypto/SecretKey.zig").SecretKey;
const SecretKeyFactory = @import("javax/crypto/SecretKeyFactory.zig").SecretKeyFactory;
const CryptInterface = @import("org/allbinary/init/crypt/jcehelper/CryptInterface.zig").CryptInterface;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const CommonStrings = @import("org/allbinary/string/CommonStrings.zig").CommonStrings;
const SunJCE = @import("com/sun/crypto/provider/SunJCE.zig").SunJCE;
const KeySpecFactory = @import("org/allbinary/logic/system/security/crypt/jcehelper/KeySpecFactory.zig").KeySpecFactory;
const Exception = @import("java/lang/Exception.zig").Exception;

pub const AbBasicCrypt = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt";
    cipher: ?*Cipher = null,
    secretKey: ?*SecretKey = null,
    algorithm: ?*String = null,
    key: []i8 = &.{},
    // Implements CryptInterface

    fn initFields(this: *Self) void {
        this.cipher = null;
        this.secretKey = null;
        this.algorithm = null;
        this.key = &.{};
    }
    

    pub fn create2(algorithm: ?*String, key: ?*String) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit2(algorithm, key);
        return this;
    }

    pub fn jinit2(this: *Self, algorithm: ?*String, key: ?*String) void {
        _ = &this;
        this.initFields();
        { // try
            this.algorithm = algorithm;
            this.key = Inheritance.upcast(@TypeOf(this.key), key.?.getBytes());
            _ = this.init();
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(commonStrings.?, "EXCEPTION").*, this, String.literal("AbCrypt(alg,key)"), e });
    }
    

    pub fn init(self: *Self) void {
        { // try
            const sunJce: ?*Provider = Inheritance.upcast(?*Provider, SunJCE.create());
            _ = Inheritance.callStatic(Security, "addProvider", .{ sunJce });
            const keySpec: ?*KeySpec = Inheritance.upcast(?*KeySpec, Inheritance.call(KeySpecFactory.getInstance().?, "getInstance", .{ self.algorithm, self.key }));
            const keyFactory: ?*SecretKeyFactory = Inheritance.upcast(?*SecretKeyFactory, Inheritance.callStatic(SecretKeyFactory, "getInstance", .{ self.algorithm }));
            self.secretKey = Inheritance.upcast(@TypeOf(self.secretKey), Inheritance.call(keyFactory.?, "generateSecret", .{ keySpec }));
            self.cipher = Inheritance.upcast(@TypeOf(self.cipher), Inheritance.callStatic(Cipher, "getInstance", .{ self.algorithm }));
        }
        // catch (Exception e):
//             const commonStrings: ?*CommonStrings = Inheritance.upcast(?*CommonStrings, CommonStrings.getInstance()); _ = commonStrings;
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ String.literal("init Failed"), self, Inheritance.fieldPointer(commonStrings.?, "INIT").*, e });
    }
    

    pub fn encrypt(self: *Self, array: []i8) []i8 {
        { // try
            _ = Inheritance.call(self.cipher.?, "init", .{ (jclinit_N66786: { Inheritance.clinit(Cipher); break :jclinit_N66786 Inheritance.Declaring(Cipher, "ENCRYPT_MODE").ENCRYPT_MODE; }), self.secretKey });
            const ivArray: []i8 = self.secretKey.?.getEncoded();
            const encrypted: []i8 = Inheritance.call(self.cipher.?, "doFinal", .{ array });
            const result: []i8 = array_N66929: { const array_N66929_array = allocator.alloc(i8, @intCast(@as(i32, @intCast(ivArray.len)) + @as(i32, @intCast(encrypted.len)))) catch unreachable; @memset(array_N66929_array, 0); break :array_N66929 array_N66929_array; };
            _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.literal("ivArray Length: "), @as(i32, @intCast(ivArray.len))), self, String.literal("encrypt") });
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(ivArray.len))) : (index += 1) {
                result[@intCast(index)] = ivArray[@intCast(index)];
                }
            }
            {
                var index: i32 = 0;
                while (index < @as(i32, @intCast(encrypted.len))) : (index += 1) {
                result[@intCast(index + @as(i32, @intCast(ivArray.len)))] = encrypted[@intCast(index)];
                }
            }
            return result;
        }
        // catch (Exception e):
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ String.literal("Encrypt Failed"), self, String.literal("encrypt"), e });
//             return &.{};
    }
    

    pub fn decrypt(self: *Self, array: []i8) []i8 {
        { // try
            _ = Inheritance.call(self.cipher.?, "init", .{ (jclinit_N67530: { Inheritance.clinit(Cipher); break :jclinit_N67530 Inheritance.Declaring(Cipher, "DECRYPT_MODE").DECRYPT_MODE; }), self.secretKey });
            const ivArray: []i8 = array_N67568: { const array_N67568_array = allocator.alloc(i8, @intCast(8)) catch unreachable; @memset(array_N67568_array, 0); break :array_N67568 array_N67568_array; };
            {
                var index: i32 = 0;
                while (index < 8) : (index += 1) {
                ivArray[@intCast(index)] = array[@intCast(index)];
                }
            }
            _ = Inheritance.callStatic(PreLogUtil, "put", .{ String.plus(String.literal("ivArray Length: "), @as(i32, @intCast(ivArray.len))), self, String.literal("encrypt") });
            const result: []i8 = array_N67793: { const array_N67793_array = allocator.alloc(i8, @intCast(@as(i32, @intCast(array.len)) - @as(i32, @intCast(ivArray.len)))) catch unreachable; @memset(array_N67793_array, 0); break :array_N67793 array_N67793_array; };
            {
                var index: i32 = @as(i32, @intCast(ivArray.len));
                while (index < @as(i32, @intCast(array.len))) : (index += 1) {
                result[@intCast(index - @as(i32, @intCast(ivArray.len)))] = array[@intCast(index)];
                }
            }
            const decrypted: []i8 = Inheritance.call(self.cipher.?, "doFinal", .{ result }); _ = decrypted;
            return result;
        }
        // catch (Exception e):
//             _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ String.literal("decrypt Failed"), self, String.literal("decrypt"), e });
//             return &.{};
    }
};

