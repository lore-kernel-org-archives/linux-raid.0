Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981973;
	b=DpY2TGofZ4HcCGmaYa8GZRnl7KsUyMEQCue/h7wz1l7LLnecTr0fIs9UIcuibYv9uoQS
	 UC/eP5mVf7tf+nLtxtLINkrxkR5xtrJRy3opY3FCCAwIdoFgmVw4M2v2VuXROoC6GruiC
	 nYbUSwCqdA+c5d+tGLJrMExo3WETo/8sTQtsGYsjEYswlpXRpD4iVjigGH4bDPOTHTTIW
	 H5mhfcytbjVkOsxsLDJ1G8DdxjqzEGVcAawm0sAHfLuuiU1ACCfKxll8YG65KnHnyIq+2
	 Msp9mIs8S0TXkPKXrZKeHhho4kBX0Fd6cmEJKR4xiVJq1ECuEoltoQ3TztpwYYSQW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981973;
	h=DMARC-Filter:DKIM-Signature:Subject:Message-Id:X-Original-From:To:
	 Received:Content-Type:User-Agent:X-Lms-Return-Path:Cc:Date:References:
	 From:Mime-Version:Content-Transfer-Encoding:In-Reply-To:Reply-To;
	bh=wA6p1x7p0ebIHNegVQmRyWekMDbdjFy5WFLo4LiRdAs=;
	b=Wb28wcvGryyAZTnn2lWiG4GEA9fw+YGTZh9Dzfh8Z+VGQOq14r0mIGY94667xfVqwdgO
	 KyFypCjWjt6pI59RbYc163T8VcZxQWl/isXg4l3/6+inbuUXDqHTwgYlGZ31aHX0QlHMn
	 ZMXR6sro+RnlH58ejM9jYbJMQW3E7n9hdBiBQyW9xOtYEYArCKOJ1TsdNCEGVtyThvC0e
	 40hiVekDJloMN5SkC+wZBHhUU9cPNAkyAeQMVZf00xJAqbHGPtUk5r5a9p9hzwkhycj5k
	 u2Ht9tLs+bSZi7PWobdOTH9558XWZPiEdmr5vUApbBo+J0NrKODv7tZrrpMnTHfB3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=QWWX6fGD;
	arc=none smtp.remote-ip=209.127.231.55
Received: from va-2-55.ptr.blmpb.com (va-2-55.ptr.blmpb.com [209.127.231.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EA5606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 09:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=QWWX6fGD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796981967; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=wA6p1x7p0ebIHNegVQmRyWekMDbdjFy5WFLo4LiRdAs=;
 b=QWWX6fGDMUralb36C7wx3m0Sz5SA3Lg+jxUw4WoBjV8TMFcAy1mgCBbuWNPvmbbRlI1MNg
 oME5aWxPygYj15+jMI/qbAane+PNCI/0kWYlerXDnuXzEsdkQgbZS/xyO6WH3u9I3baR7O
 CfIAuoFqY4MxF47iLyB90wChktMFU+z66JmVIdfOQ+PNR2LiPqZkg1DAsmIevQUTZRYD0V
 UTO/EQqhuofrx7j7mTqWaAk6nNVP9UoZBWvC/OtA6Ea0S7n4+gkVztNdoJgsogdswm07Wj
 0vPBxSTPlinkmQpxSQaRFXc5M5cPD4OsRbTqQ/Nx0T5VimzvxDHOK3fdarEyAQ==
Subject: Re: [PATCH 0/2] md: fix lockdep deadlocks between md_alloc() and reconfig_mutex
Message-Id: <0b6b391f-7a97-46f8-931d-4341b7776f2d@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
To: "Chris Taylor" <chris.taylor.98@gmail.com>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "yu kuai" <yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 09:39:25 +0000
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b1bc4ce+872a7f+vger.kernel.org+yukuai@fygo.io>
Cc: "Xiao Ni" <xiao@kernel.org>, <linux-raid@vger.kernel.org>, 
	<syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com>
Date: Fri, 11 Dec 2026 17:39:22 +0800
References: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com>
From: "yu kuai" <yukuai@fygo.io>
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
In-Reply-To: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com>
Reply-To: yukuai@fygo.io

Hi,

=E5=9C=A8 2026/12/10 19:03, Chris Taylor =E5=86=99=E9=81=93:
> This 2-patch series resolves the syzbot-reported circular locking
> dependency involving md_alloc(), md_misc_wq (md_start_sync),
> major_names_lock, and mddev->reconfig_mutex:
>
>    https://syzkaller.appspot.com/bug?extid=3D13eb8132f7693fe21d7d

I don't think this is a real deadlock, the two reconfig_mutex belongs to
different mddev, so I'll suggest fixing this by initializing reconfig_mutex=
 with
a mddev private lockdep key.

> Patch 1/2 moves mddev_delayed_delete (del_work) onto a dedicated
> md_del_wq so md_alloc() no longer flushes sync_work (md_start_sync)
> while holding major_names_lock.
>
> Patch 2/2 replaces mddev_lock_nointr(mddev) around add_disk() and
> kobject_add() in md_alloc() with a completion (mddev->kobj_ready),
> resolving the second lockdep cycle (major_names_lock -> disks_mutex ->
> reconfig_mutex) exposed once Patch 1/2 is applied.
>
> Verification:
> - Built on Linux 7.4.0-rc6 (commit 07aa4b02b) with CONFIG_PROVE_LOCKING=
=3Dy,
>  =C2=A0 CONFIG_MD=3Dy, CONFIG_MD_RAID1=3Dy, CONFIG_BLK_DEV_RAM=3Dy.
> - Unpatched kernel reproduces the lockdep circular locking warning in
>  =C2=A0 QEMU (~7.1s).
> - Patch 1/2 alone still triggers the second lockdep cycle through
>  =C2=A0 disks_mutex -> reconfig_mutex (~7.4s).
> - Patches 1/2 + 2/2 pass both a deterministic 3-edge md_ioctl/RAID1
>  =C2=A0 reproducer and a 30s soak of syzbot's C reproducer with 0 lockdep
>  =C2=A0 warnings and 0 build warnings.
> - Note: dm-raid runtime testing was not performed; mddev_init() marks
>  =C2=A0 kobj_ready completed so dm-raid paths that bypass md_alloc() do n=
ot
>  =C2=A0 block.
>
> Tooling disclosure (Documentation/process/generated-content.rst):
> - An AI coding assistant (Google Antigravity) assisted with lockdep
>  =C2=A0 trace analysis, drafting the patches and QEMU reproducer, and
>  =C2=A0 formatting the changelogs. All patches were compiled, booted, and
>  =C2=A0 verified under QEMU with CONFIG_PROVE_LOCKING=3Dy, and reviewed b=
y
>  =C2=A0 the submitter before adding Signed-off-by.
>
>  =C2=A0 drivers/md/md.c | 39 +++++++++++++++++++++++++++++----------
>  =C2=A0 drivers/md/md.h | =C2=A01 +
>  =C2=A0 2 files changed, 30 insertions(+), 10 deletions(-)

--=20
Thanks,
Kuai
