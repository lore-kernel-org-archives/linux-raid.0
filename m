Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797018937;
	b=dKAsDYDpQ3LIJqWcVfuPNx4cDg2D83IIqAEB6vzsU0x39oUfz3tHvdWEmX8igUJWKS50
	 imJN3Yvmps4CSi/1wNMgZq6Ti0oES+Nf0NJKCHUpHCSh+rH2ayGzj4wWbcIvDjZFkzueJ
	 jRmhCE8pXOgVWjbvdwHab1w5Bik/KXxONonsMJq7NEU8K06Md1HV/rumC5/1yNwM97X/j
	 pUH55dsiHynFMt8mSxO2Q3L+RBUQTJoTEZbIicKimlsK4GxiMWFjyKd0hfrpxGgI+fg69
	 mdVTnmZhe716GFb4cJKkrEW2DviYg284Y355vcXxM2tqA/I3xjxOx5WnWa0AtZ9oR9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sJojlADtvOoNkvKrpMVUuqOSnWoEmzvjOgdiKbia5oU=;
	b=VGsZpZzN9AIMuc+eUvsWpF5BER9/dasrEEzTHC8IZlszNA/Us4UG5aSMmedRsZGowOrc
	 urzAYxPCOBE400s4WAcikLDK+zCgqIBOfNt+sqX3WfxrBkMzVTMGqRxVRMQ9wNmnaZT+U
	 QIkCJuqWCBA3069wuz7Aj0hD1uagvE4wCi5Y6sBY88fK2MuQzxHZhIhWuP93Wn6KxLFJ0
	 1yC5Gt6nW4tAA/f171+6N4r4VGTKg1cuG6V4kzowbDIqy1yGXKUN8nEgl11db2v2fOxh5
	 jZtGucVPf5kDeBSbcXLAXypMRVhjpdo6e01KzpH+06KnYkEhAMGN6+4j7aVlvVjHEKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnOQgQAM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01182606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 19:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01182606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnOQgQAM
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04ad2c46dso7789855ad.2
        for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 11:55:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797018936; cv=none;
        d=google.com; s=arc-20260327;
        b=J8OaOEim6j8GkRGSkMFCmcPGgJjEI9UXCSUGK80+7Q8Q9niNvv6AbYIl3xce0aoAyA
         nXrNZyjBEA11NlLOe13O6gMCRibkfxePhC0Xk6ECLnE4/nyBrX9PSu+FUG5amWp57uuq
         yY2mCeRfkyRrGW4NIxu+4kkW1wE7q7uGA7hWzmCRA1GhrRBeY3qeCwzszJOeiUhk9cGU
         6SQ1/1ztqz0MxaiKk3Vn3gooSFemcw5G/03ZS9KK04RjUel2Z1D0tqE1rhmyXdkCug33
         DtzhqRuttbyNxeIb2hJHTZa+zEVsr4TZpCKlWXL5/izuDSjr0cRIW6RrBE/S2UuuIrW8
         qfTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sJojlADtvOoNkvKrpMVUuqOSnWoEmzvjOgdiKbia5oU=;
        fh=Uzq6jQthgt7b8DaPIfK2pn/AOQGofPStklKnN8I6HPo=;
        b=JixgN5Ln0tleEIIFnNHxSiHW4kqgpPM/FZGVp0LPQHOwmgu5OTYKj8EANrODaMiDzR
         6Kj26bRsCOhJD4ZCIRDQzzz6h+NAldUC/whz6X2ofuEdJNtIZCKeVZf3nu5HvFJH2jiF
         J3JhxH2S2cWnt2h6L844YKWg+p+TQCQXzwo0e82wMRTb+G1DTBNhEdmLxAXFLK0PKDTT
         U7mDKyFOIAEI87PKFygIm3OHnx+NOwNU0VTdZo4L6k31C32grS1N5hfiR73lktnr1St4
         gPDZLmHroMuv2fGAei1Xuc9QtoPuTK+rjEZJDzd4LVileqjIatLSs4moNvNW/97NhVjc
         gQ8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018936; x=1797623736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJojlADtvOoNkvKrpMVUuqOSnWoEmzvjOgdiKbia5oU=;
        b=tnOQgQAMlMOATXnLt5/ve4bSJPVJFqUnD2Ipug+OGmAfCbf4y3mn02QDgIO17X9Wi/
         v23eK/MYUEFdTh51vrkY04L8Ze5tofkV+onGhGSURH4mFFAC0WIXHLvqTrOXtOphqiPO
         1Ky7lXqT2MU8nUpAkm8viYKcx5np1fOzwIWuGb3TFAymUFfRBttmIgJRZyozF3zEGb2B
         NYIsjzXdxX5Q0AnbktyQdK9BM2dk/pJNV0PZL8rxXwWOMZrpANmt5rn/N3YJLQ0a0bWc
         +Xr2UKUZIrcCcgRVH1EHd8gImbRtWx3Hap5YuWaPzKnh0m1w8cjxAmT2DitwyJfu+/gI
         sqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018936; x=1797623736;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJojlADtvOoNkvKrpMVUuqOSnWoEmzvjOgdiKbia5oU=;
        b=G7A3pF1E1dwLj/G8g5BsMQgkyUV/ujVPKwg83J8a6bsk2+FLnb2j0Rc8ooYYFmjBU5
         4k4zLacRQK0dwmpeAMb8mqhof8wtzYxQpuSMF23aGJsx46x/thq3iwfWFAGc0iVnZ9LY
         WDAYsOl0BAqesPyd+g133Nyhn9eNEXPBxdTEhmKvS71M/KKXEvGCH6VYUHftwF08rGuS
         cUI+ZIqPg2KbhDqmwmPcDeO9frKzi6zeM5DLMuEj4cSaOlg+s3ILXMdAKFtLXS8/I3KW
         oN6geM1KicBWb+VPFv+5+6JdypDvo42Stu4Curib+GsFU0lKqJfXihbNVBBDWtmMa/dC
         +i8w==
X-Forwarded-Encrypted: i=1; AL+hErEAm968tdfH8jkHGj58dioXglt7Nhf52T+i5H3kSh2BrPozik6a9EijcbJ0cLjU7CeAWmzL1WCU7EG/@vger.kernel.org
X-Gm-Message-State: AB4q+uEnnXFngHGwvtke7Q+XkWXiWvnKNgp1aDfypxaSvDatS8d+K2aM
	1u5XbOkVH8JbcVSq5TPyL2gj4edHchtVwkq057kqxkk/JutR+H/Buc3jCmqzJuxkeHFkJfcG9pt
	vVXA/woC4KSZR+SIJErHRDDRS5RQKgWs=
X-Gm-Gg: AZFdTZft7evAD2uPHAsN9W1rv0lczVdaI8RGmrbT68YTN9EHK5j4TT5NefDu2149O5+
	bPbirrWH/E330PaMFx3HRlQzT9Xe3xJssLWF3fLEFFjlutilh6mqJZXr6FF22FhLcgqVz6/1t3x
	hIni+XGe12l14OOgJFSEbYBP/QOv1bxXtJnRuD2nEeNU0BnYgSoWhVRmS99s5/TwcmytemJi+/h
	EYFyrih8Qg62C7wWB50FMOVUxVF+DKetS1hMHtJnUwYLvoLN82BH/HY45zT7e4Op+UTelow19p8
	Hhh6atFeTaCCk8+CGgZIcw6t6IbCyUWtip8O9svjARnrQQ9IIN6PbJgZewhicH1EY8lBwIa/VK9
	3XKEYqqGS3FgeRGuAURlSV7hUa7TnQDaeiHXZW3O4YPVKGre5nwHpHJPztiN7LYX/MTrgIZN9fj
	RDwbDzYyyEsGGmA9oNRK355BrYe3cO
X-Received: by 2002:a17:902:ceca:b0:2d6:f6ba:263d with SMTP id
 d9443c01a7336-2f47b59a6cdmr36581965ad.7.1797018936146; Fri, 11 Dec 2026
 11:55:36 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com>
 <0b6b391f-7a97-46f8-931d-4341b7776f2d@fygo.io>
In-Reply-To: <0b6b391f-7a97-46f8-931d-4341b7776f2d@fygo.io>
From: Chris Taylor <chris.taylor.98@gmail.com>
Date: Sat, 12 Dec 2026 05:55:24 +1000
X-Gm-Features: Aa3M54ofwAEDC1reZkY0nAP9kugy-Da0WxAx7vDjOFz-2UV6cO9pdUHSGgHVizU
Message-ID: <CAHce4T0aqOBT66xzYi1+gswc_fch3NhncyXPkmsD_AUWUgvMWw@mail.gmail.com>
Subject: Re: [PATCH 0/2] md: fix lockdep deadlocks between md_alloc() and reconfig_mutex
To: yukuai@fygo.io
Cc: Song Liu <song@kernel.org>, Li Nan <magiclinan@didiglobal.com>, 
	Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, 
	syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yu Kuai,

Thanks for the feedback. I tested initializing reconfig_mutex with a
per-mddev lockdep key (lockdep_register_key/lockdep_set_class in
mddev_init() and lockdep_unregister_key in mddev_destroy()) on 7.4.0-rc6
in QEMU, and unfortunately it doesn't resolve either cycle:

1. Patch 1/2 (md_misc_wq / md_start_sync) is a real deadlock on the
   same mddev->reconfig_mutex:

   - Task A (md_ioctl ADD_NEW_DISK on md0): holds md0->reconfig_mutex,
     calls md_import_device() -> bdev_file_open_by_dev() ->
     blk_probe_dev(), waiting for major_names_lock.
   - Task B (md_probe/md_alloc for md1): holds major_names_lock, calls
     flush_workqueue(md_misc_wq), which globally waits on all queued
     work on md_misc_wq =E2=80=94 including md0->sync_work.
   - md_misc_wq worker (md_start_sync for md0): waits for
     md0->reconfig_mutex.

   Because flush_workqueue(md_misc_wq) blocks on md0->sync_work, a
   per-mddev key cannot break the cycle (neither at runtime nor in
   lockdep).

2. Patch 2/2 (major_names_lock -> disks_mutex -> reconfig_mutex) still
   triggers lockdep even with a per-mddev key, because both lock orders
   happen on the exact same mddev (during its own md_alloc(), and then
   later during md_ioctl(ADD_NEW_DISK) on that same array):

   [    7.518349] WARNING: possible circular locking dependency detected
   [    7.518764] 7.4.0-rc6 #15 Not tainted
   [    7.518884] ------------------------------------------------------
   [    7.519054] repro_bin/81 is trying to acquire lock:
   [    7.519225] ffffffff8321ce20 (major_names_lock){+.+.}-{4:4}, at:
blk_probe_dev+0x17/0xa0
   [    7.520163]
   [    7.520163] but task is already holding lock:
   [    7.520402] ffff8880067a1368 (&mddev->reconfig_key){+.+.}-{4:4},
at: md_ioctl+0x5fb/0x1280
   [    7.520660]
   [    7.520660] which lock already depends on the new lock.
   [    7.520872]
   [    7.520872] the existing dependency chain (in reverse order) is:
   [    7.521084]
   [    7.521084] -> #2 (&mddev->reconfig_key){+.+.}-{4:4}:
   [    7.521572]        __mutex_lock+0xbb/0x1150
   [    7.521695]        md_alloc+0x15f/0x600
   [    7.521803]        md_probe+0x24/0x80
   [    7.521905]        blk_probe_dev+0x6d/0xa0
   [    7.522047]        blk_request_module+0xd/0x60
   [    7.522221]        blkdev_get_no_open+0x6c/0xb0
   [    7.522356]        blkdev_open+0x67/0x100
   ...
   [    7.523567] -> #1 (disks_mutex){+.+.}-{4:4}:
   [    7.523877]        __mutex_lock+0xbb/0x1150
   [    7.524026]        md_alloc+0x30/0x600
   [    7.524167]        md_probe+0x24/0x80
   [    7.524287]        blk_probe_dev+0x6d/0xa0
   ...
   [    7.525870] -> #0 (major_names_lock){+.+.}-{4:4}:
   [    7.526476]        __mutex_lock+0xbb/0x1150
   [    7.526589]        blk_probe_dev+0x17/0xa0
   [    7.526702]        blk_request_module+0xd/0x60
   [    7.526824]        blkdev_get_no_open+0x6c/0xb0
   [    7.526988]        bdev_file_open_by_dev+0x48/0x120
   [    7.527158]        md_import_device+0x122/0x1e0
   [    7.527322]        md_add_new_disk+0x2e7/0x4f0
   [    7.527450]        md_ioctl+0x1090/0x1280

That's why the series separates del_work onto md_del_wq (patch 1/2) and
uses a completion instead of reconfig_mutex around add_disk()/kobject_add()
in md_alloc() (patch 2/2).

Let me know what you think.

Thanks,
Chris

On Fri, 11 Dec 2026 at 19:39, yu kuai <yukuai@fygo.io> wrote:
>
> Hi,
>
> =E5=9C=A8 2026/12/10 19:03, Chris Taylor =E5=86=99=E9=81=93:
> > This 2-patch series resolves the syzbot-reported circular locking
> > dependency involving md_alloc(), md_misc_wq (md_start_sync),
> > major_names_lock, and mddev->reconfig_mutex:
> >
> >    https://syzkaller.appspot.com/bug?extid=3D13eb8132f7693fe21d7d
>
> I don't think this is a real deadlock, the two reconfig_mutex belongs to
> different mddev, so I'll suggest fixing this by initializing reconfig_mut=
ex with
> a mddev private lockdep key.
>
> > Patch 1/2 moves mddev_delayed_delete (del_work) onto a dedicated
> > md_del_wq so md_alloc() no longer flushes sync_work (md_start_sync)
> > while holding major_names_lock.
> >
> > Patch 2/2 replaces mddev_lock_nointr(mddev) around add_disk() and
> > kobject_add() in md_alloc() with a completion (mddev->kobj_ready),
> > resolving the second lockdep cycle (major_names_lock -> disks_mutex ->
> > reconfig_mutex) exposed once Patch 1/2 is applied.
> >
> > Verification:
> > - Built on Linux 7.4.0-rc6 (commit 07aa4b02b) with CONFIG_PROVE_LOCKING=
=3Dy,
> >    CONFIG_MD=3Dy, CONFIG_MD_RAID1=3Dy, CONFIG_BLK_DEV_RAM=3Dy.
> > - Unpatched kernel reproduces the lockdep circular locking warning in
> >    QEMU (~7.1s).
> > - Patch 1/2 alone still triggers the second lockdep cycle through
> >    disks_mutex -> reconfig_mutex (~7.4s).
> > - Patches 1/2 + 2/2 pass both a deterministic 3-edge md_ioctl/RAID1
> >    reproducer and a 30s soak of syzbot's C reproducer with 0 lockdep
> >    warnings and 0 build warnings.
> > - Note: dm-raid runtime testing was not performed; mddev_init() marks
> >    kobj_ready completed so dm-raid paths that bypass md_alloc() do not
> >    block.
> >
> > Tooling disclosure (Documentation/process/generated-content.rst):
> > - An AI coding assistant (Google Antigravity) assisted with lockdep
> >    trace analysis, drafting the patches and QEMU reproducer, and
> >    formatting the changelogs. All patches were compiled, booted, and
> >    verified under QEMU with CONFIG_PROVE_LOCKING=3Dy, and reviewed by
> >    the submitter before adding Signed-off-by.
> >
> >    drivers/md/md.c | 39 +++++++++++++++++++++++++++++----------
> >    drivers/md/md.h |  1 +
> >    2 files changed, 30 insertions(+), 10 deletions(-)
>
> --
> Thanks,
> Kuai
