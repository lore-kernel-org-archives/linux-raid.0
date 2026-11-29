Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929795;
	b=E2y+jwM88kJTsddYgsFEuxBX/3lskMU/E3hD+YVkpM7aMWSAxnB1mHYqB53kmGhPi+x4
	 YvYalUXKyodW9842b8yMsZ7nnPfc91ZdqbaLyvvRHXsCwFodkoM3dkXW5t+iVdStI7umT
	 f7ueqcuX5NU6wOToxLMzy21OwF12s/IM7QWFwXGhcMIM0mjkhTViUGCPuoMPX5DB5IYQD
	 dp4HwDUFU3gOU0ZkZ+WcN1yPs5vN8hisnfWECihZ4G1w7aVekZvdLqTIcGTemBWrzr9LZ
	 BDZaj1E1F4tRSDctNUKpkelDOdHXP2anJ4hu+ZkCzxrdtGqyBur0yHCDNkFzELK6lUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929795;
	h=DMARC-Filter:DKIM-Signature:Cc:Message-Id:Content-Transfer-Encoding:
	 X-Lms-Return-Path:X-Original-From:Subject:In-Reply-To:Reply-To:Date:
	 Mime-Version:Content-Type:To:From:User-Agent:Received:References;
	bh=zA/3VUS7dUFb8+nulEdiwj86vnohFXrprw6bK7nWDlE=;
	b=RqmhuK1RjfzCFduFZnTNfMqFgx8TDotBG3/QlNwOrNZCunMk08ZkHJLxZHtbNiZX2wZA
	 y2TnTUZglJx3MCzWc+mYFGDKG3BJ+IdPGkRfz2KwSpO5F09DDhVCPXZn6kzeXu8ateFkS
	 MG0RC+QML2hmYruOv2y50gdK0IMrwH9auhZlezrrse6OT2q5GoinESq6IHQwzcbwZt40W
	 qtWbPvCXy/7OP4mCBgIYbA6A/GZznJDR1pxopEEesur+A/sa/59Z79e940/OzNaycFix2
	 vRgsH8OiFT3xJ28Ckzq+GFXISiIDHWnDUNLTjqqK2E/b/vCBWN7hotgbtj18WOZpRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=bDXFzWD5;
	arc=none smtp.remote-ip=209.127.231.58
Received: from va-2-58.ptr.blmpb.com (va-2-58.ptr.blmpb.com [209.127.231.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30336606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 05:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30336606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=bDXFzWD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795929789;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=zA/3VUS7dUFb8+nulEdiwj86vnohFXrprw6bK7nWDlE=;
 b=bDXFzWD57iUC9MNZ/30P2y+gFPsenKmXtP/b35klM5v2H2Nnsja/c6IO7TwaWDTcLRbUNe
 yB0UraSml1eVmdZapPK+agEe5bljT1fByQSv7XM37nK+f1ZWB4IGeKVN1jBf3w9LvjL/3z
 UkqJZx8kUAKk0iYTL9b96gUz7GBuT6YlyBSKswBWXC2gfEU/zj4ygU7k+oEapu+I1J9q3G
 NINHmhoAFgybKx3+yvY4+ID12DWjkWSsuQBQZCAphBXRHkJOJs3qEur1CyttM0qv/vOgd5
 ku6klGWAZjbl2y1jR8s832j1ZYb15/Qwue3my99vWqJZrv62Hc0m3YdiM2Hhig==
Cc: <magiclinan@didiglobal.com>, <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <dm-devel@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>, 
	<syzbot+a53c2918175b36cfd601@syzkaller.appspotmail.com>, 
	<liyouhong@kylinos.cn>
Message-Id: <08b4204b-6468-4a28-994b-26a325735930@fygo.io>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b0bb6bc+2d0733+vger.kernel.org+yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
Subject: Re: [PATCH v7 0/2] md: fix sync_work vs array teardown races
In-Reply-To: <20261126083210.210866-1-dayou5941@163.com>
Reply-To: yukuai@fygo.io
Date: Sun, 29 Nov 2026 13:23:04 +0800
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Li Youhong" <dayou5941@163.com>, <song@kernel.org>, <agk@redhat.com>, 
	<snitzer@kernel.org>, <mpatocka@redhat.com>, <bmarzins@redhat.com>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 05:23:07 +0000
References: <20261126083210.210866-1-dayou5941@163.com>

=E5=9C=A8 2026/11/26 16:32, Li Youhong =E5=86=99=E9=81=93:

> From: Li Youhong <liyouhong@kylinos.cn>
>
> dm-raid tears down arrays via md_stop(), which cleared mddev->pers
> without waiting for previously queued sync_work. That work could
> then call remove_spares() with pers =3D=3D NULL, or keep using mddev
> after raid_dtr() frees it.
>
> do_md_stop()/md_stop_writes() already call stop_sync_thread() before
> teardown. md_stop() needs the same wait, plus a few related holes
> around work_busy(), MD_RECOVERY_FROZEN on the read-only path, and
> event_work on the raid_ctr() error path.
>
> This series splits the previous combined fix so the work_pending ->
> work_busy change can land on its own.
>
> Li Youhong (2):
>    md: use work_busy() to flush sync_work in stop_sync_thread()
>    md: fix sync_work vs array teardown races
>
>   drivers/md/dm-raid.c |  7 +++++++
>   drivers/md/md.c      | 39 +++++++++++++++++++++++++++++----------
>   2 files changed, 36 insertions(+), 10 deletions(-)
Applied
>
> ---
> v7:
> - Resend v6; the previous v6 mails were not posted as one continuous
>    dependent series. Please ignore that v6 and use this one instead.
> - No code change since v6.
> - v6: https://lore.kernel.org/linux-raid/20261126080821.144057-1-dayou594=
1@163.com/
>
> v6:
> - Split into two patches per review:
>    1/2: only replace work_pending() with work_busy() when flushing
>         sync_work in stop_sync_thread(); Fixes: f52f5c71f3d4.
>    2/2: remaining changes (md_stop wait, idle early-return gated by
>         work_busy(), INTR only when RUNNING, RO FROZEN check,
>         flush event_work on raid_ctr() error path).
> - Keep if (work_busy()) flush_work() in 2/2; do not turn it into an
>    unconditional flush (that would make 1/2 pointless).
> - v5: https://lore.kernel.org/linux-raid/20261112013523.120428-1-dayou594=
1@163.com/
>
> v5:
> - Restore idle early-return in stop_sync_thread() gated by work_busy(),
>    so locked callers keep reconfig_mutex and do not race with do_md_run()=
.
> - Flush event_work before raid_set_free() on the raid_ctr error path
>    (md_stop() may drop the mutex and let md_reap queue it).
> - v4: https://lore.kernel.org/linux-raid/20261111015027.4029184-1-dayou59=
41@163.com
>
> v4:
> - Always flush_work(&sync_work) in stop_sync_thread(); do not delay
>    clearing MD_RECOVERY_RUNNING (that can drop MD_RECOVERY_NEEDED via
>    md_check_recovery, and does not cover the successful sync_thread
>    registration path).
> - v3: https://lore.kernel.org/linux-raid/20261110063045.912703-1-dayou594=
1@163.com
>
> v3:
> - Honour MD_RECOVERY_FROZEN before queueing sync_work on the
>    read-only md_check_recovery() path.
> - (superseded) delayed MD_RECOVERY_RUNNING clear on not_running.
> - v2: https://lore.kernel.org/linux-raid/20261109023055.2164333-1-dayou59=
41@163.com
>
> v2:
> - Drop the pers NULL check in md_start_sync().
> - Call stop_sync_thread() from md_stop() before clearing pers,
>    matching do_md_stop()/md_stop_writes().
> - v1: https://lore.kernel.org/linux-raid/20261106083543.249267-1-dayou594=
1@163.com

--=20
Thanks,
Kuai
