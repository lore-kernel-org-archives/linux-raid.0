Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472794;
	b=JRN5DXKdGM0mTdlqOkLVqFUy7/zl0XLGzhXSlgM3i4CvmEDujrE53+wfFvNMMgNY4KpA
	 xvvAs/iRSWVsMn4l9QbzknHfKQiUpnB5P5EArwDNj3buIGH31o56K3GWRO7vtG2zqJJYh
	 BK7+ARz2y7FA/zleMwVbTIsqv+oV369etjqxZRbNCkvmVOFnePBBv/r4dOC2xf8fV7Xcq
	 dbTaxlHiluu7sEkpS81rdRwr6b+82uz9JaXjvWGdWMhOecnN9z+LfmHYf0ej4Ng2zOXos
	 NLfmZECLxlO8+NlfcsOcLPhBQ1cu3fuVOkWKHsGAQFUr13U1WNn8GU+zP0M5VEidISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472794;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Received:From:Date:
	 Mime-Version:Content-Transfer-Encoding:Cc:Subject:References:
	 Content-Type:In-Reply-To:Reply-To:To:Message-Id:User-Agent:
	 X-Lms-Return-Path;
	bh=NH4gflNr/k07c/bMHIFfFOQp47Nsz3Xk829HIlMPjgU=;
	b=j1r1846AaWDeThIWyl3hNioUOFxcSRw+tTLNGHxn83bRqLfCLVX0RsWhEa92LllfpaKm
	 hbw5Hy7b+A1ryA2Z3Gc8atBfUiZuCu48h9VxElOaFh3uv2cjBM4H5AAkEQIRKPRU5/hOn
	 QzW5fXYTMbHoaFkgkkRqxLzzHOZI3q9Ew+Th3kQvF/EmnLATr8RwxuyAEmQLhrZQFWKl0
	 Ga0tjZlZF/A2d9kkEUMMYmKQDKlo4MvCYEzevyvY7JdKzULMLVR8Kkb+Vet1ovjmivZWw
	 h7Ngr/b22l6AdhzllmYutjJR7zzHDmMH06qVJnfWDvnWubcIXK9e592PgyA5qK1GlaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=F+Z7gn1+;
	arc=none smtp.remote-ip=209.127.231.60
Received: from va-2-60.ptr.blmpb.com (va-2-60.ptr.blmpb.com [209.127.231.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B714606A321
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 01:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B714606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=F+Z7gn1+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1797472788; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=NH4gflNr/k07c/bMHIFfFOQp47Nsz3Xk829HIlMPjgU=;
 b=F+Z7gn1+IsveNbXxc2dkH13XPEGCWYc7v8DZ9jlgA983cAjx27kGg7r01gdDWh/wEOORC1
 8lGU8Ig9yf/SaSw0vnd3fQSoKZKV15d2b+6MreCfUwKg+3L9vqeKXCuahEOoOgNLQzBwC+
 hdZO/cc5axEtteWgop1yjSCCSrFb+8+f1R/PY+B++6/WqjXG3HV6gjCwbwliorEwzFLtQA
 u2rA8SX3fDIIJre9zdrMK2O4qD+QYu14jn6kbJTu5LRQhuoBAQMmbeTQLOF9HMbVDeDoDl
 CXeTKceIbQT80884uCYUVR53pKZRLB49AFMaE6o8SsHVCnAixD7MwR3RLm9dAg==
X-Original-From: yu kuai <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Thu, 17 Dec 2026 01:59:46 +0000
From: "yu kuai" <yukuai@fygo.io>
Date: Thu, 17 Dec 2026 09:59:44 +0800
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Cc: "Song Liu" <song@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, <linux-raid@vger.kernel.org>, 
	<syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com>
Subject: Re: [PATCH 0/2] md: fix lockdep deadlocks between md_alloc() and reconfig_mutex
References: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com> <0b6b391f-7a97-46f8-931d-4341b7776f2d@fygo.io> <CAHce4T0aqOBT66xzYi1+gswc_fch3NhncyXPkmsD_AUWUgvMWw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <CAHce4T0aqOBT66xzYi1+gswc_fch3NhncyXPkmsD_AUWUgvMWw@mail.gmail.com>
Reply-To: yukuai@fygo.io
To: "Chris Taylor" <chris.taylor.98@gmail.com>, "yu kuai" <yukuai@fygo.io>
Message-Id: <39539dce-b525-4285-b7d7-aecf997cc2b1@fygo.io>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b234213+b1cedd+vger.kernel.org+yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/12/12 3:55, Chris Taylor =E5=86=99=E9=81=93:
> Hi Yu Kuai,
>
> Thanks for the feedback. I tested initializing reconfig_mutex with a
> per-mddev lockdep key (lockdep_register_key/lockdep_set_class in
> mddev_init() and lockdep_unregister_key in mddev_destroy()) on 7.4.0-rc6
> in QEMU, and unfortunately it doesn't resolve either cycle:
>
> 1. Patch 1/2 (md_misc_wq / md_start_sync) is a real deadlock on the
>     same mddev->reconfig_mutex:
>
>     - Task A (md_ioctl ADD_NEW_DISK on md0): holds md0->reconfig_mutex,
>       calls md_import_device() -> bdev_file_open_by_dev() ->
>       blk_probe_dev(), waiting for major_names_lock.
>     - Task B (md_probe/md_alloc for md1): holds major_names_lock, calls
>       flush_workqueue(md_misc_wq), which globally waits on all queued
>       work on md_misc_wq =E2=80=94 including md0->sync_work.
>     - md_misc_wq worker (md_start_sync for md0): waits for
>       md0->reconfig_mutex.
>
>     Because flush_workqueue(md_misc_wq) blocks on md0->sync_work, a
>     per-mddev key cannot break the cycle (neither at runtime nor in
>     lockdep).

This looks a real deadlock. Introducing a dedicated workqueue looks fine to=
 me.

>
> 2. Patch 2/2 (major_names_lock -> disks_mutex -> reconfig_mutex) still
>     triggers lockdep even with a per-mddev key, because both lock orders
>     happen on the exact same mddev (during its own md_alloc(), and then
>     later during md_ioctl(ADD_NEW_DISK) on that same array):
>
>     [    7.518349] WARNING: possible circular locking dependency detected
>     [    7.518764] 7.4.0-rc6 #15 Not tainted
>     [    7.518884] ------------------------------------------------------
>     [    7.519054] repro_bin/81 is trying to acquire lock:
>     [    7.519225] ffffffff8321ce20 (major_names_lock){+.+.}-{4:4}, at:
> blk_probe_dev+0x17/0xa0
>     [    7.520163]
>     [    7.520163] but task is already holding lock:
>     [    7.520402] ffff8880067a1368 (&mddev->reconfig_key){+.+.}-{4:4},
> at: md_ioctl+0x5fb/0x1280
>     [    7.520660]
>     [    7.520660] which lock already depends on the new lock.
>     [    7.520872]
>     [    7.520872] the existing dependency chain (in reverse order) is:
>     [    7.521084]
>     [    7.521084] -> #2 (&mddev->reconfig_key){+.+.}-{4:4}:
>     [    7.521572]        __mutex_lock+0xbb/0x1150
>     [    7.521695]        md_alloc+0x15f/0x600
>     [    7.521803]        md_probe+0x24/0x80
>     [    7.521905]        blk_probe_dev+0x6d/0xa0
>     [    7.522047]        blk_request_module+0xd/0x60
>     [    7.522221]        blkdev_get_no_open+0x6c/0xb0
>     [    7.522356]        blkdev_open+0x67/0x100
>     ...
>     [    7.523567] -> #1 (disks_mutex){+.+.}-{4:4}:
>     [    7.523877]        __mutex_lock+0xbb/0x1150
>     [    7.524026]        md_alloc+0x30/0x600
>     [    7.524167]        md_probe+0x24/0x80
>     [    7.524287]        blk_probe_dev+0x6d/0xa0
>     ...
>     [    7.525870] -> #0 (major_names_lock){+.+.}-{4:4}:
>     [    7.526476]        __mutex_lock+0xbb/0x1150
>     [    7.526589]        blk_probe_dev+0x17/0xa0
>     [    7.526702]        blk_request_module+0xd/0x60
>     [    7.526824]        blkdev_get_no_open+0x6c/0xb0
>     [    7.526988]        bdev_file_open_by_dev+0x48/0x120
>     [    7.527158]        md_import_device+0x122/0x1e0
>     [    7.527322]        md_add_new_disk+0x2e7/0x4f0
>     [    7.527450]        md_ioctl+0x1090/0x1280

This still looks like a false positive lockdep report, although both lock o=
rders
can occur on the same mddev, but they can't happen concurrently. Because md=
_ioctl
can't hold the same reconfig_mutex before md_alloc hold it and call add_dis=
k.

This is because lockdep can't understand the initialization phases, it just=
 remembers
historical lock dependencies. How about using a separate lockdep subclass f=
or the
acquisition in md_alloc() instead?

>
> That's why the series separates del_work onto md_del_wq (patch 1/2) and
> uses a completion instead of reconfig_mutex around add_disk()/kobject_add=
()
> in md_alloc() (patch 2/2).
>
> Let me know what you think.
>
> Thanks,
> Chris
>
> On Fri, 11 Dec 2026 at 19:39, yu kuai <yukuai@fygo.io> wrote:
>> Hi,
>>
>> =E5=9C=A8 2026/12/10 19:03, Chris Taylor =E5=86=99=E9=81=93:
>>> This 2-patch series resolves the syzbot-reported circular locking
>>> dependency involving md_alloc(), md_misc_wq (md_start_sync),
>>> major_names_lock, and mddev->reconfig_mutex:
>>>
>>>     https://syzkaller.appspot.com/bug?extid=3D13eb8132f7693fe21d7d
>> I don't think this is a real deadlock, the two reconfig_mutex belongs to
>> different mddev, so I'll suggest fixing this by initializing reconfig_mu=
tex with
>> a mddev private lockdep key.
>>
>>> Patch 1/2 moves mddev_delayed_delete (del_work) onto a dedicated
>>> md_del_wq so md_alloc() no longer flushes sync_work (md_start_sync)
>>> while holding major_names_lock.
>>>
>>> Patch 2/2 replaces mddev_lock_nointr(mddev) around add_disk() and
>>> kobject_add() in md_alloc() with a completion (mddev->kobj_ready),
>>> resolving the second lockdep cycle (major_names_lock -> disks_mutex ->
>>> reconfig_mutex) exposed once Patch 1/2 is applied.
>>>
>>> Verification:
>>> - Built on Linux 7.4.0-rc6 (commit 07aa4b02b) with CONFIG_PROVE_LOCKING=
=3Dy,
>>>     CONFIG_MD=3Dy, CONFIG_MD_RAID1=3Dy, CONFIG_BLK_DEV_RAM=3Dy.
>>> - Unpatched kernel reproduces the lockdep circular locking warning in
>>>     QEMU (~7.1s).
>>> - Patch 1/2 alone still triggers the second lockdep cycle through
>>>     disks_mutex -> reconfig_mutex (~7.4s).
>>> - Patches 1/2 + 2/2 pass both a deterministic 3-edge md_ioctl/RAID1
>>>     reproducer and a 30s soak of syzbot's C reproducer with 0 lockdep
>>>     warnings and 0 build warnings.
>>> - Note: dm-raid runtime testing was not performed; mddev_init() marks
>>>     kobj_ready completed so dm-raid paths that bypass md_alloc() do not
>>>     block.
>>>
>>> Tooling disclosure (Documentation/process/generated-content.rst):
>>> - An AI coding assistant (Google Antigravity) assisted with lockdep
>>>     trace analysis, drafting the patches and QEMU reproducer, and
>>>     formatting the changelogs. All patches were compiled, booted, and
>>>     verified under QEMU with CONFIG_PROVE_LOCKING=3Dy, and reviewed by
>>>     the submitter before adding Signed-off-by.
>>>
>>>     drivers/md/md.c | 39 +++++++++++++++++++++++++++++----------
>>>     drivers/md/md.h |  1 +
>>>     2 files changed, 30 insertions(+), 10 deletions(-)
>> --
>> Thanks,
>> Kuai

--=20
Thanks,
Kuai
