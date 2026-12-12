Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045703;
	b=hNSf75hsfY5IABxdK2tl1F40IKByCvdzcyxE4MvB565frdW91JAxcY016h5LgY+kwg7k
	 BEITDJ+rPyNmxjxxNuRo6LbWi/PnvAsOKB/X/iGU+0Qm+cbQQUKbdHAon7YjCNIp4PO42
	 /b5YhbaVbLwI7lvM/fkQmGOP4VufMIXwYXbVwg71rTZZarF3uxF3hbuAhDi2k/jhice2S
	 oRKouVn8nV3QxOL+Le8QNGmW198kDa6x/tTmLW7j52gKRLtEW0ZXhTemuP5MZvky0h24+
	 SKrWKCjq4Ihm+O5S+M6EESN3Ek2nsX7e+BALl2Qxl34AZjG6D0emCYc7+WM9xqiHIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045703;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=bF1pxBYWpk/dMoq+vvAPBPrXjQhGpaCH7pwr+TR7VBI=;
	b=edrkW/SFI4oD+nrXJaeXzQmzJLpMShDO6ekPeDGgFCqqNgXE2QUVomojgq/DtfukPWtu
	 eLeNMpqqHnvPu3d7X1wm2AFHD4oj6xc2etCr6ibBs8iewiCFRFBrDV5GshPThQ7Eg/+kX
	 841vkbiH+SxAiMhKlv65Cpgt9NK4PzLRJCjbgBZwTmeIYxdo2UvUcb0LZn5hURyEzQIOi
	 2IGhf4U2G+kAiNgA+Kjh7wLX9/5sMYh30uQk/OA+d1StcAS7yJLTohUY6tiOSFe/wUfqE
	 51P9JosRD3QMFE+Fh3Y70U9YupXBETR250FIVNIg8dDQC3E77apzDXiwlTIaHEDP6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2017606A327
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 03:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2017606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71c3a6df7e9so1218535eaf.0
        for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 19:21:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045702; x=1797650502;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bF1pxBYWpk/dMoq+vvAPBPrXjQhGpaCH7pwr+TR7VBI=;
        b=nnk3ULM+6S9Jo8SLaTSjcWWEUM2yho8kjFkoJdtJfI6yranvOXjbNyDhpLF9vDoBnG
         66O7UMHYFQVL+7v7HcsJduweXG7N2GCv4B559IEMLGVIe+MvlawjJ1GQgBgZZkWvq8ia
         YGUhFMOj2lRn14/8t9rcm0aJmboPAyWR4eKqdMYiYAyOt61Sf6SQjZoG6otep/i3rJVO
         FdeKGd4kAj8IQMTcm8mlbPmzxuj72xqODI9CtHYJ79BdIojYi3aATTy9ztr7Az/IuASf
         AWDq8bjGbfW6xNkq44oMUwD1XPza7XL2b7mqGlK8456w9Is4vm6UVR3Y3MB6sPgdaQ/X
         Xgcg==
X-Forwarded-Encrypted: i=1; AL+hErH+vfEiAaWrk5GdRZ9pOF4AC7lmABeStzj2tinpQe1G7KoHZlwIa5khqKQJnvStRe5rj+WxFfoA5tj9@vger.kernel.org
X-Gm-Message-State: APuU4Z/KKUFzOnP02UE+taQcizCIBTlLiUbDn/1XZXM01mcLri2mLZnq
	oIeiWiqEKLxDDERV30nHqXTomex1OLGNhOY6rNcOvkLHUkqGtkX2lYn4/tZ1CJHYaEe/EJ+Lr4q
	Bagg3DxgSUdpGYlSzzNJlF+70WIQWeb5HnXFWDfu4xIoW8DRbWZKfhNaUBBo=
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:821:b0:71b:7f8a:be6a with SMTP id
 006d021491bc7-71c5fbc1f13mr387019eaf.19.1797045701851; Fri, 11 Dec 2026
 19:21:41 -0800 (PST)
Date: Fri, 11 Dec 2026 19:21:41 -0800
In-Reply-To: <6aee13f5.02d3f859.2829d1.0014.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1cbdc5.52e61036.2cb50a.000a.GAE@google.com>
Subject: Re: [syzbot] [block?] WARNING in bd_unlink_disk_holder
From: syzbot <syzbot+0a8119ab801b078213ea@syzkaller.appspotmail.com>
To: akpm@osdl.org, axboe@kernel.dk, j-nomura@ce.jp.nec.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-raid@vger.kernel.org, magiclinan@didiglobal.com, 
	ngocthang2710.1999@gmail.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, torvalds@osdl.org, xiao@kernel.org, 
	yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=1530d489580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=0a8119ab801b078213ea
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13ef0083580000

The issue was bisected by AI to:

commit 5463c7904c952aa6b6804dd902c72a5332fa5221
Author: Jun'ichi Nomura <j-nomura@ce.jp.nec.com>
Date:   Mon Mar 27 09:17:58 2006 +0000

    [PATCH] dm/md dependency tree in sysfs: md to use bd_claim_by_disk

reasoning:      https://syzkaller.appspot.com/ai_job?id=8e7ecb6e-2be4-4a7c-8761-f694199dc59e

AI-generated root cause summary:
In drivers/md/md.c:bind_rdev_to_array(), an rdev is added to mddev->disks and
bd_link_disk_holder() is called to create the holder/slave relationship without
checking its return value. If bd_link_disk_holder() fails (for example,
returning -EINVAL when an array's own block device or partition is imported into
itself, or on memory/sysfs failures), no bd_holder_disk entry is added to
disk->slave_bdevs, yet the device remains bound to the array. When the array is
subsequently stopped via do_md_stop() -> export_array() ->
md_kick_rdev_from_array(), bd_unlink_disk_holder() is called and
bd_find_holder_disk() returns NULL, triggering WARN_ON_ONCE(holder == NULL) at
block/holder.c:147.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=0a8119ab801b078213ea

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+0a8119ab801b078213ea@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 5463c7904c95 ("[PATCH] dm/md dependency tree in sysfs: md to use bd_claim_by_disk")

md: md0 stopped.
------------[ cut here ]------------
WARNING: block/holder.c:147 at bd_find_holder_disk block/holder.c:18 [inline], CPU#1: syz.0.21/5413
WARNING: block/holder.c:147 at bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146, CPU#1: syz.0.21/5413
Modules linked in:
CPU: 1 UID: 0 PID: 5413 Comm: syz.0.21 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
pstate: 83400005 (Nzcv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:18
lr : bd_find_holder_disk block/holder.c:18 [inline]
lr : bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146
sp : ffff800095e077e0
x29: ffff800095e077e0 x28: 1fffe0001a96d206 x27: ffff0000d7a413d0
x26: 1fffe000182a0196 x25: 1fffe0001af48279 x24: ffff0000d7a413c8
x23: dfff800000000000 x22: ffff0000c1500cb0 x21: ffff0000c1500b80
x20: ffff0000d7a41000 x19: ffff0000d7a413d0 x18: 1fffe000359cae30
x17: 0000000000000003 x16: ffff8000898f7000 x15: ffff8000899ab5c0
x14: 00000000005bcd0d x13: 0000000000000001 x12: 0000000000000003
x11: 0000000000000000 x10: 0000000000000001 x9 : 0000000000000000
x8 : 0000000000000000 x7 : ffff800081911608 x6 : 0000000000000000
x5 : 0000000000000000 x4 : 0000000000000001 x3 : ffff80008046ec0c
x2 : 0000000000000001 x1 : ffff0000c4e85880 x0 : 0000000000000000
Call trace:
 bd_find_holder_disk block/holder.c:18 [inline] (P)
 bd_unlink_disk_holder+0xd8/0x2d4 block/holder.c:146 (P)
 md_kick_rdev_from_array+0x8c/0x324 drivers/md/md.c:2683
 export_array drivers/md/md.c:2714 [inline]
 do_md_stop+0x708/0xe6c drivers/md/md.c:7252
 md_ioctl+0x14ec/0x23e4 drivers/md/md.c:8462
 blkdev_ioctl+0x574/0x904 block/ioctl.c:795
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __arm64_sys_ioctl+0x154/0x1cc fs/ioctl.c:584
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606
irq event stamp: 306
hardirqs last  enabled at (305): [<ffff8000804a6f44>] vprintk_store+0x924/0xb94 kernel/printk/printk.c:2385
hardirqs last disabled at (306): [<ffff80008698d5e0>] el1_brk64+0x20/0x54 arch/arm64/kernel/entry-common.c:484
softirqs last  enabled at (24): [<ffff8000801383b8>] local_bh_enable include/linux/bottom_half.h:33 [inline]
softirqs last  enabled at (24): [<ffff8000801383b8>] put_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:251 [inline]
softirqs last  enabled at (24): [<ffff8000801383b8>] do_sve_acc+0x3ac/0x56c arch/arm64/kernel/fpsimd.c:1332
softirqs last disabled at (22): [<ffff800080138110>] local_bh_disable include/linux/bottom_half.h:20 [inline]
softirqs last disabled at (22): [<ffff800080138110>] get_cpu_fpsimd_context arch/arm64/kernel/fpsimd.c:234 [inline]
softirqs last disabled at (22): [<ffff800080138110>] do_sve_acc+0x104/0x56c arch/arm64/kernel/fpsimd.c:1307
---[ end trace 0000000000000000 ]---
