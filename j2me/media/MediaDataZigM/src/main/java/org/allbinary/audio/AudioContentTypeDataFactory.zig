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
// package org.allbinary.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const AudioContentTypeData = @import("org/allbinary/audio/AudioContentTypeData.zig").AudioContentTypeData;

pub const AudioContentTypeDataFactory = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.audio.AudioContentTypeDataFactory";
    pub const java_virtual = true;
    jdynamic: ?Object = null,
    MIME_AUDIO_TONE: ?*AudioContentTypeData = null,
    MIME_AUDIO_AMR: ?*AudioContentTypeData = null,
    MIME_AUDIO_AMR_WB: ?*AudioContentTypeData = null,
    MIME_AUDIO_WAV: ?*AudioContentTypeData = null,
    MIME_AUDIO_MIDI: ?*AudioContentTypeData = null,
    MIME_AUDIO_SP_MIDI: ?*AudioContentTypeData = null,
    var instance: ?*AudioContentTypeDataFactory = null;

    // Static fields with runtime initializers: call staticInit once at startup
    pub fn staticInit() void {
        instance = AudioContentTypeDataFactory.create();
    }

    var jclinit_state: u8 = 0;
    pub fn jclinit() void {
        if (@atomicLoad(u8, &jclinit_state, .acquire) == 2) return;
        Inheritance.classInitEnter();
        if (jclinit_state != 0) {
            Inheritance.classInitExit();
            return;
        }
        jclinit_state = 1;
        defer {
            @atomicStore(u8, &jclinit_state, 2, .release);
            Inheritance.classInitExit();
        }
        staticInit();
    }

    fn initFields(this: *Self) void {
        this.MIME_AUDIO_TONE = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/x-tone-seq") });
        this.MIME_AUDIO_AMR = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/amr") });
        this.MIME_AUDIO_AMR_WB = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/amr-wb") });
        this.MIME_AUDIO_WAV = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/x-wav") });
        this.MIME_AUDIO_MIDI = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/midi") });
        this.MIME_AUDIO_SP_MIDI = Inheritance.callStatic(AudioContentTypeData, "create1", .{ String.literal("audio/sp-midi") });
    }
    

    pub fn getInstance() ?*AudioContentTypeDataFactory {
        Self.jclinit();
        return Inheritance.upcast(?*AudioContentTypeDataFactory, Inheritance.upcast(?*AudioContentTypeDataFactory, AudioContentTypeDataFactory.instance));
    }
    

    pub fn create() *Self {
        Self.jclinit();
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit();
        return this;
    }

    pub fn jinit(this: *Self) void {
        _ = &this;
        this.initFields();
    }
};

