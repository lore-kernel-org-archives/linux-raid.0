Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023282;
	b=X5fPE3tZ/D13CFywzPlsYhFlZCdCTY3tkMl4gU26ua9Ijp3bivHO/zQ4yBjqwuerc2hz
	 gn8xxE+U9EBGq/9wOHTtMMp7DMmfor9vWemgtxR4r/rWjf9BxmEx+eN72r/3uxVgfszwM
	 LyhaqyDeeKwBzdMiFE+E/tfF57kNwSoyLfFubTSOmJQE8Ty8tXe7uDANgZRlId9OxHaaD
	 uGZsK3okedSH9hQROnU9vvYnwkWiQemoEK4uAVkD3y4KQ9NsUTMCZW6E/6Q876dae7vgh
	 cWa+8NK2TltWETiFGXNBVdxOFa6m1ZUT3MSpQtWH5iOdWf0FVmz6wDJAX2x+YkYwP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023282;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=Wt77crqXuy45m425NYInrgcJcR0E2wLkXeQNjvxlihI=;
	b=bvVmg/xVQJJJ+h8lie3bbThkfkTQwfQaPYZtU7dAmjD81ZSQMdk4ZOyzkis1mGg7rrct
	 7M1v0oIIyof7yNyvdmFtBpWEsFB7x8kAtvMXXBLqolAVIdZ4R5vuDvNtDvnDmKUkvOYTf
	 gRBvx+AX3IdUKWEozxuNfFJBOOFn5VCTymEZ5roosqn37jktYZ32TSX9S2W+PmRZfQ6i6
	 Ya851hVynRlY6HjjLidmwjbkyxVG+q2edoahCULVeB0l2ZZczH3d8zHRrgb5DDINbnkCG
	 nQW9uhI0WKWCcaCdWsTFpol9b4nS90Lelpw1YnCBgOdevcsOA7UApfHXGgW94kX3ZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF37606A337
	for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 10:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF37606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b39374fab5so755161b6e.1
        for <linux-raid@vger.kernel.org>; Wed, 23 Dec 2026 02:54:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023281; x=1798628081;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wt77crqXuy45m425NYInrgcJcR0E2wLkXeQNjvxlihI=;
        b=JHxR4uxCefLKMFBHLurKnr8cqPx5TRxsFxNaTF7ZhXViQnKL9C/MMF5EH2vlnNLnRq
         KvXdKLH7RbJEyvpBsgqfxTN5xLXF7s4MNPL/+hhW2ajVu2KU20oicF7dQUT1CgsjtiaS
         6wBQNdMVeIelFsCLp75wLIm6VVJZeRmSlrL+V9BfcHjyRiFYDjTz4VxT3hTv1ODghORA
         oPnQIDs36ZPgUnv30IRAUaGlSZD6ODsWH1sNFOT2YVD0ncMnx0+pmOlRvtlTfGstLZYr
         dnILMJhP/iB1m5F9oJdlDyOzAEtF3ZUQXPdHRIrABbhO1Lv4Yz05fX/LCScnEpwWBEt3
         pb0w==
X-Forwarded-Encrypted: i=1; AL+hErH7QQPNnTRs6+WeuoUpG15auHcbku7/u90jrIo8Dkh51EcqgSaOmEgQdhpl/5alr5xtgwZ4doO3fqC4@vger.kernel.org
X-Gm-Message-State: AB4q+uFpbm8vJiAX2b6z6KlQac9jn8WTndcIpJ0LOHvsZpj5u0Js6Qw/
	MZlHr5gcwqfgilzGSSN/R5ebWAQQ2U91EOSFWjHrwpt+HUDIbeNzd4FOLnrnkNU+rpmvz60yO12
	b4QKJ8sJ9HK3g3xbRF7kNeBR5y0rokdcpdXeC1WEU7O6KDzXjI8Dr1g1oS5g=
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:130a:b0:4f4:7dda:99bb with SMTP id
 5614622812f47-589a452cc76mr5433671b6e.33.1798023281120; Wed, 23 Dec 2026
 02:54:41 -0800 (PST)
Date: Wed, 23 Dec 2026 02:54:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2ba871.17e21be8.380889.04a2.GAE@google.com>
Subject: [syzbot] [raid?] KASAN: slab-use-after-free Read in raid1_end_read_request
From: syzbot <syzbot+416311018c932b08e583@syzkaller.appspotmail.com>
To: chengzhihao1@huawei.com, linux-kernel@vger.kernel.org, 
	linux-raid@vger.kernel.org, magiclinan@didiglobal.com, song@kernel.org, 
	syzkaller-bugs@googlegroups.com, xiao@kernel.org, yukuai3@huawei.com, 
	yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git for-kernelci
console output: https://syzkaller.appspot.com/x/log.txt?x=16cd8f7d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=416311018c932b08e583
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/e592b7e2107f/disk-9c9253b2.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/194ce61e5e54/vmlinux-9c9253b2.xz
kernel image: https://storage.googleapis.com/syzbot-assets/17c20f101264/Image-9c9253b2.gz.xz

The issue was bisected by AI to candidate commits (most relevant first):

commit bb2a9acefaf9ce5bbc1e70f407e34599233d0243
Author: Yu Kuai <yukuai3@huawei.com>
Date:   Wed Jun 21 16:51:06 2023 +0000

    md/raid1: switch to use md_account_bio() for io accounting

commit b39f35ebe86d88788d85f61e83c81c308cb76727
Author: Yu Kuai <yukuai3@huawei.com>
Date:   Wed Jun 28 01:29:30 2023 +0000

    md: don't quiesce in mddev_suspend()

commit 4c90b76e0198deb89376988daa8d96b48bea7fcf
Author: Zhihao Cheng <chengzhihao1@huawei.com>
Date:   Tue Sep 22 03:05:38 2026 +0000

    md: Fix the null-ptr-deref of 'mddev->private' while submitting IO

reasoning:      https://syzkaller.appspot.com/ai_job?id=47bcb47d-cd22-4a4c-8fe4-3109f62c9084

AI-generated root cause summary:
In drivers/md/raid1.c, raid1_end_read_request() calls raid_end_bio_io(r1_bio)
before rdev_dec_pending(rdev, conf->mddev). Inside raid_end_bio_io(),
call_bio_endio(r1_bio) completes r1_bio->master_bio via md_end_clone_io(), which
drops the final mddev->active_io reference with
percpu_ref_put(&mddev->active_io). A concurrent STOP_ARRAY ioctl waiting in
mddev_suspend() can immediately wake up and invoke __md_stop() -> raid1_free(),
freeing the struct r1conf (conf). Subsequent accesses to conf in
raid_end_bio_io() (free_r1bio() and allow_barrier()) and in
raid1_end_read_request() (reading conf->mddev at offset 0 for
rdev_dec_pending()) trigger a slab-use-after-free.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=416311018c932b08e583

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+416311018c932b08e583@syzkaller.appspotmail.com

==================================================================
BUG: KASAN: slab-use-after-free in raid1_end_read_request+0x2dc/0x544 drivers/md/raid1.c:422
Read of size 8 at addr ffff0000f34bd000 by task syz.5.219/5963

CPU: 1 UID: 0 PID: 5963 Comm: syz.5.219 Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/06/2026
Call trace:
 show_stack+0x2c/0x3c arch/arm64/kernel/stacktrace.c:499 (C)
 __dump_stack+0x30/0x40 lib/dump_stack.c:94
 dump_stack_lvl+0xd8/0x12c lib/dump_stack.c:120
 print_address_description+0xb0/0x238 mm/kasan/report.c:378
 print_report+0x68/0x84 mm/kasan/report.c:482
 kasan_report+0x8c/0xc4 mm/kasan/report.c:595
 __asan_report_load8_noabort+0x20/0x2c mm/kasan/report_generic.c:381
 raid1_end_read_request+0x2dc/0x544 drivers/md/raid1.c:422
 bio_endio+0x89c/0x9b4 block/bio.c:1908
 brd_submit_bio+0x15a4/0x16f8 include/linux/bio.h:-1
 __submit_bio+0x240/0x2dc block/blk-core.c:680
 __submit_bio_noacct block/blk-core.c:723 [inline]
 submit_bio_noacct_nocheck+0x448/0xa5c block/blk-core.c:791
 submit_bio_noacct+0xd80/0x16e8 block/blk-core.c:927
 submit_bio+0x2d0/0x410 block/blk-core.c:968
 blk_crypto_submit_bio include/linux/blk-crypto.h:212 [inline]
 __bh_submit+0x6a0/0x7bc fs/buffer.c:1148
 bh_submit fs/buffer.c:1162 [inline]
 __bh_read fs/buffer.c:2956 [inline]
 bh_read_nowait include/linux/buffer_head.h:504 [inline]
 __block_write_begin_int+0xec0/0x13dc fs/buffer.c:2072
 iomap_write_begin+0xc20/0xf80 fs/iomap/buffered-io.c:1105
 iomap_write_iter fs/iomap/buffered-io.c:1233 [inline]
 iomap_file_buffered_write+0x3a0/0x7d0 fs/iomap/buffered-io.c:1318
 blkdev_buffered_write+0xe8/0x160 block/fops.c:735
 blkdev_write_iter+0x460/0x69c block/fops.c:825
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x51c/0xa0c fs/read_write.c:667
 ksys_pwrite64+0x168/0x21c fs/read_write.c:774
 __do_sys_pwrite64 fs/read_write.c:782 [inline]
 __se_sys_pwrite64 fs/read_write.c:779 [inline]
 __arm64_sys_pwrite64+0xa8/0xc0 fs/read_write.c:779
 __invoke_syscall arch/arm64/kernel/syscall.c:35 [inline]
 invoke_syscall+0x98/0x244 arch/arm64/kernel/syscall.c:49
 el0_svc_common+0xec/0x23c arch/arm64/kernel/syscall.c:121
 do_el0_svc+0x4c/0x5c arch/arm64/kernel/syscall.c:140
 el0_svc+0x60/0x1d8 arch/arm64/kernel/entry-common.c:797
 el0t_64_sync_handler+0x44/0x104 arch/arm64/kernel/entry-common.c:816
 el0t_64_sync+0x198/0x19c arch/arm64/kernel/entry.S:606

Allocated by task 5963:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x40/0x84 mm/kasan/common.c:79
 kasan_save_alloc_info+0x40/0x50 mm/kasan/generic.c:585
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x9c/0xb4 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:267 [inline]
 __kmalloc_cache_noprof+0x2f4/0x5fc mm/slub.c:5680
 _kmalloc_noprof include/linux/slab.h:991 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 setup_conf+0x68/0xba0 drivers/md/raid1.c:3024
 raid1_run+0x120/0x8b8 drivers/md/raid1.c:3178
 md_run+0xb10/0x19e8 drivers/md/md.c:6808
 do_md_run+0x4c/0x4e4 drivers/md/md.c:6909
 md_ioctl+0x1c08/0x23e4 drivers/md/md.c:8541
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

Freed by task 5975:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x40/0x84 mm/kasan/common.c:79
 kasan_save_free_info+0x54/0x6c mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x90/0xc0 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kfree+0x18c/0x65c mm/slub.c:6930
 raid1_free+0x214/0x2a0 drivers/md/raid1.c:3249
 __md_stop+0xc0/0x154 drivers/md/md.c:7123
 do_md_stop+0x284/0xe6c drivers/md/md.c:7222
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

The buggy address belongs to the object at ffff0000f34bd000
 which belongs to the cache kmalloc-2k of size 2048
The buggy address is located 0 bytes inside of
 freed 2048-byte region [ffff0000f34bd000, ffff0000f34bd800)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x1334b8
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x5ffc00000000040(head|node=0|zone=2|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 05ffc00000000040 ffff0000c0002000 dead000000000100 dead000000000122
raw: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
head: 05ffc00000000040 ffff0000c0002000 dead000000000100 dead000000000122
head: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
head: 05ffc00000000003 fffffdffc3cd2e01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected

Memory state around the buggy address:
 ffff0000f34bcf00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff0000f34bcf80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff0000f34bd000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff0000f34bd080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff0000f34bd100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
