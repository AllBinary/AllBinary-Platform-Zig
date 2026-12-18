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
// package org.allbinary.media.audio

const std = @import("std");
const allocator = std.heap.page_allocator;
const String = @import("java/lang/String.zig").String;
const Object = @import("java/lang/Object.zig").Object;
const Inheritance = @import("zig/Inheritance.zig");
const ARunnable = @import("org/allbinary/thread/ARunnable.zig").ARunnable;
const ByteArrayInputStream = @import("java/io/ByteArrayInputStream.zig").ByteArrayInputStream;
const InputStream = @import("java/io/InputStream.zig").InputStream;
const Control = @import("javax/microedition/media/Control.zig").Control;
const MediaException = @import("javax/microedition/media/MediaException.zig").MediaException;
const PlayerListener = @import("javax/microedition/media/PlayerListener.zig").PlayerListener;
const AudioInputStream = @import("javax/sound/sampled/AudioInputStream.zig").AudioInputStream;
const AudioSystem = @import("javax/sound/sampled/AudioSystem.zig").AudioSystem;
const Clip = @import("javax/sound/sampled/Clip.zig").Clip;
const FloatControl = @import("javax/sound/sampled/FloatControl.zig").FloatControl;
const LineEvent = @import("javax/sound/sampled/LineEvent.zig").LineEvent;
const LineListener = @import("javax/sound/sampled/LineListener.zig").LineListener;
const NullUtil = @import("org/allbinary/logic/NullUtil.zig").NullUtil;
const LogUtil = @import("org/allbinary/logic/communication/log/LogUtil.zig").LogUtil;
const PreLogUtil = @import("org/allbinary/logic/communication/log/PreLogUtil.zig").PreLogUtil;
const StringUtil = @import("org/allbinary/logic/string/StringUtil.zig").StringUtil;
const MusicThreadPool = @import("org/allbinary/thread/MusicThreadPool.zig").MusicThreadPool;
const BasicPlayer = @import("org/allbinary/media/audio/BasicPlayer.zig").BasicPlayer;
const NullAudioFormat = @import("org/allbinary/media/audio/NullAudioFormat.zig").NullAudioFormat;
const NullClip = @import("org/allbinary/media/audio/NullClip.zig").NullClip;
const NullControl = @import("org/allbinary/media/audio/NullControl.zig").NullControl;
const Exception = @import("java/lang/Exception.zig").Exception;
const RuntimeException = @import("java/lang/RuntimeException.zig").RuntimeException;

pub const PCClipWavPlayer = struct {
    const Self = @This();
    pub const java_name = "org.allbinary.media.audio.PCClipWavPlayer";
    pub const java_numeric_methods = .{ .{ "close2", "close2" }, .{ "start2", "start2" }, .{ "stop2", "stop2" }, };
    pub const java_interfaces = .{ LineListener };
    base: BasicPlayer = undefined,
    logUtil: ?*LogUtil = null,
    audioInputStream: ?*AudioInputStream = null,
    clip: ?*Clip = null,
    // Implements LineListener

    fn initFields(this: *Self) void {
        this.logUtil = Inheritance.upcast(?*LogUtil, LogUtil.getInstance());
        
        
    }
    

    pub fn create1(inputStream: ?*InputStream) *Self {
        const this = allocator.create(Self) catch unreachable;
        this.* = .{};
        Inheritance.setDynamic(this);
        this.jinit1(inputStream);
        return this;
    }

    pub fn jinit1(this: *Self, inputStream: ?*InputStream) void {
        _ = &this;
        Inheritance.construct(&this.base, "create", .{});
        this.initFields();
        var audioInputStream: ?*AudioInputStream = Inheritance.callStatic(AudioInputStream, "create3", .{ Inheritance.callStatic(ByteArrayInputStream, "create1", .{ Inheritance.fieldPointer(NullUtil.getInstance().?, "NULL_BYTE_ARRAY").* }), (jclinit_N66234: { Inheritance.clinit(NullAudioFormat); break :jclinit_N66234 Inheritance.Declaring(NullAudioFormat, "NULL_AUDIO_FORMAT").NULL_AUDIO_FORMAT; }), 0 });
        var clip: ?*Clip = Inheritance.upcast(?*Clip, NullClip.create());
        { // try
            audioInputStream = Inheritance.upcast(@TypeOf(audioInputStream), Inheritance.callStatic(AudioSystem, "getAudioInputStream", .{ inputStream }));
            clip = Inheritance.upcast(@TypeOf(clip), Inheritance.call(this, "create_Method", .{ audioInputStream }));
            if (Object.isNull(clip)) {
                _ = Inheritance.call(this.logUtil.?, "put", .{ String.literal("Clip was null"), this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, error.Exception });
                std.debug.panic("{any}", .{error.RuntimeException});
            }
        }
        // catch (Exception e):
//             _ = Inheritance.call(this.logUtil.?, "put", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "EXCEPTION").*, this, Inheritance.fieldPointer(Inheritance.fieldPointer(this, "commonStrings").*.?, "CONSTRUCTOR").*, e });
        this.audioInputStream = audioInputStream;
        this.clip = clip;
        Inheritance.bindOverrides(this);
    }
    

    pub fn close(self: *Self) void {
        _ = Inheritance.call(MusicThreadPool.getInstance().?, "runTask", .{ Inheritance.upcast(?*ARunnable, Anonymous1.create(self)) });
    }
    

    // throws Exception
    pub fn close2(self: *Self) void {
        _ = Inheritance.call(self.clip.?, "drain", .{  });
        _ = Inheritance.call(self.clip.?, "flush", .{  });
        _ = Inheritance.call(self.clip.?, "close", .{  });
    }
    

    pub fn getContentType(self: *Self) ?*String {
        _ = &self;
        return Inheritance.upcast(?*String, Inheritance.upcast(?*String, Inheritance.fieldPointer(StringUtil.getInstance().?, "EMPTY_STRING").*));
    }
    

    // throws MediaException
    pub fn start(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(MusicThreadPool.getInstance().?, "runTask", .{ Inheritance.upcast(?*ARunnable, Anonymous2.create(self)) });
    }
    

    // throws Exception
    pub fn start2(self: *Self) void {
        _ = Inheritance.call(self.clip.?, "setFramePosition", .{ 0 });
        _ = Inheritance.call(self.clip.?, "loop", .{ Inheritance.call(self, "getLoopCount", .{  }) });
        _ = Inheritance.call(self.clip.?, "start", .{  });
        _ = Inheritance.callSuper(&self.base, "start", .{  });
    }
    

    // throws Exception
    pub fn create_Method(self: *Self, audioInputStream: ?*AudioInputStream) ?*Clip {
        const clip: ?*Clip = Inheritance.upcast(?*Clip, AudioSystem.getClip());
        _ = Inheritance.call(clip.?, "addLineListener", .{ self });
        _ = Inheritance.call(clip.?, "open", .{ audioInputStream });
        return Inheritance.upcast(?*Clip, clip);
    }
    

    // throws MediaException
    pub fn stop(self: *Self) void {
        // Java synchronized method
        const javaMonitor = Object.monitor(self).enter();
        defer javaMonitor.exit();
        _ = Inheritance.call(MusicThreadPool.getInstance().?, "runTask", .{ Inheritance.upcast(?*ARunnable, Anonymous3.create(self)) });
    }
    

    // throws Exception
    pub fn stop2(self: *Self) void {
        _ = Inheritance.call(self.clip.?, "stop", .{  });
        _ = Inheritance.callSuper(&self.base, "stop", .{  });
    }
    

    pub fn getControl(self: *Self, controlType: ?*String) ?*Control {
        _ = controlType;
        _ = &self;
        return Inheritance.upcast(?*Control, NullControl.create());
    }
    

    pub fn getControls(self: *Self) []?*Control {
        _ = &self;
        return array_N68125: { const array_N68125_array = Inheritance.allocateArray(?*Control, @intCast(0)) catch unreachable; @memset(array_N68125_array, null); break :array_N68125 array_N68125_array; };
    }
    

    pub fn setVolume(self: *Self, leftVolume: i32, rightVolume: i32) void {
        _ = rightVolume;
        _ = Inheritance.call(self, "setVolumeF", .{ (@as(f32, @floatFromInt(leftVolume))) / 100.0 });
    }
    

    pub fn getVolume(self: *Self) f32 {
        const masterGainFloatControl: ?*FloatControl = Inheritance.upcast(?*FloatControl, Inheritance.cast(?*FloatControl, Inheritance.call(self.clip.?, "getControl", .{ (jclinit_N68366: { Inheritance.clinit(FloatControl); break :jclinit_N68366 FloatControl.Type; }).MASTER_GAIN })));
        return Inheritance.number(f32, std.math.pow(f64, 10.0, Inheritance.divide(Inheritance.number(f32, Inheritance.call(masterGainFloatControl.?, "getValue", .{  })), 20.0)));
    }
    

    pub fn setVolumeF(self: *Self, volume: f32) void {
        if (volume < 0.0 or volume > 1.0) {
            std.debug.panic("{any}", .{exception: { _ = .{ String.plus(String.literal("Volume: "), volume) }; break :exception error.IllegalArgumentException; }});
        }
        const masterGainFloatControl: ?*FloatControl = Inheritance.upcast(?*FloatControl, Inheritance.cast(?*FloatControl, Inheritance.call(self.clip.?, "getControl", .{ (jclinit_N68630: { Inheritance.clinit(FloatControl); break :jclinit_N68630 FloatControl.Type; }).MASTER_GAIN })));
        _ = Inheritance.call(masterGainFloatControl.?, "setValue", .{ 20.0 * Inheritance.number(f32, @log10(volume)) });
    }
    

    pub fn getDuration(self: *Self) i64 {
        return Inheritance.divide(Inheritance.call(self.clip.?, "getMicrosecondLength", .{  }), 1000);
    }
    

    pub fn update(self: *Self, event: ?*LineEvent) void {
        if (Object.equals(Object.of(Inheritance.call(event.?, "getType", .{  })), (jclinit_N68893: { Inheritance.clinit(LineEvent); break :jclinit_N68893 LineEvent.Type; }).STOP)) {
            const size: i32 = Inheritance.call(Inheritance.fieldPointer(self, "listenersList").*.?, "size", .{  });
            {
                var index: i32 = 0;
                while (index < size) : (index += 1) {
                const listener: ?*PlayerListener = Inheritance.upcast(?*PlayerListener, Inheritance.cast(?*PlayerListener, Inheritance.call(Inheritance.fieldPointer(self, "listenersList").*.?, "get", .{ size })));
                _ = Inheritance.call(listener.?, "playerUpdate", .{ self, (jclinit_N69070: { Inheritance.clinit(PlayerListener); break :jclinit_N69070 Inheritance.Declaring(PlayerListener, "END_OF_MEDIA").END_OF_MEDIA; }), null });
                }
            }
        }
    }

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous1 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.PCClipWavPlayer$1";
        base: ARunnable = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                { // try
                    _ = Inheritance.call(self, "close2", .{  });
                }
                // catch (Exception e):
//                     _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
            }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous2 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.PCClipWavPlayer$2";
        base: ARunnable = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                { // try
                    _ = Inheritance.call(self, "start2", .{  });
                }
                // catch (Exception e):
//                     _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
            }
    };

    // Java anonymous class body: new ARunnable() { ... }
    pub const Anonymous3 = struct {
        const Self1 = @This();
        pub const java_name = "org.allbinary.media.audio.PCClipWavPlayer$3";
        base: ARunnable = undefined,
        jouter: ?*Self = null,

        pub fn create(jouter: ?*Self) *Self1 {
            const this = allocator.create(Self1) catch unreachable;
            this.* = .{};
            this.jouter = jouter;
            Inheritance.setDynamic(this);
            Inheritance.construct(&this.base, "create", .{ });
            Inheritance.bindOverrides(this);
            return this;
        }
            

            pub fn run(jself: *Self1) void {
                const self = jself.jouter.?;
                _ = &self;
                _ = &jself;
                { // try
                    _ = Inheritance.call(self, "stop2", .{  });
                }
                // catch (Exception e):
//                     _ = Inheritance.callStatic(PreLogUtil, "putOE", .{ Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "EXCEPTION").*, self, Inheritance.fieldPointer(Inheritance.fieldPointer(self, "commonStrings").*.?, "PROCESS").*, e });
            }
    };
};

