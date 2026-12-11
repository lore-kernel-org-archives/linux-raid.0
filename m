Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968513;
	b=1mWsGcqAothSnNTC2I3nGVlNTzVCzf9p84Ot2ZrluuNx7E0dAZim5EqrMwKPhJ7RBHEy
	 yLMyMDbDRbNHD43rarbBQzO4ESLWlFviSURtXjJUcWMKdYCPK6dtxhqHSRsm5+HrWGXq2
	 Jr7n3mE35zxfpbLuXBdLfHjjXmT03codqwTTh+CvpYJ5Q633kyXsAWATltgglGZKwwn+8
	 SrKZ5DRObxO57VxwvIguA3ZK3Ec5wYuiCw5iW4tytVHOthd+UKnNyPKR7WABRbODdUwMC
	 siqhAFpVKH45i8ewsOBKlG8P9+r8jjpFiNA/jicLfKY5RcbmPoWkl9aZwsdQzAIZ4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968513;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Subject:Message-Id:In-Reply-To:
	 X-Original-From:Reply-To:Date:Mime-Version:References:
	 X-Lms-Return-Path:Content-Type:To:User-Agent:Received:
	 Content-Transfer-Encoding;
	bh=OChGd1GFOjV28GLpuqFCbseqEuwS+hndHShIzHT8LvU=;
	b=pPOtV+CDxXC0fsYB69kfLNeJ1f+ORhC32bfl80urcBx2qRo5y/yyUTFiQP6IXDYpUYGm
	 3HvT1itAoVR12KStd/T9FqgcatcaWy5vt5fPDZLkJ/BETcQBlA/W8FXS8qYc7dy+2biKv
	 JgOMca5E99XFogYE9NWt/e8awH4+ZW7n6tz4//TSbnWgvzTt8roDmpqU45KKE6ocEN6NQ
	 XAy0FruBQ7xP0NlvC0V/T2EpYEBg5x/CDdWgfCkc9/QgqgO4SJefzcDcMMHGftnj+J81z
	 cT0TClD2AyevLn4AgIoW1fkJUsuAxPy5FvRVZyMeHw+OkTVokeRuV9kGcldJ4rFMrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=PgKezFiP;
	arc=none smtp.remote-ip=209.127.231.43
Received: from va-2-43.ptr.blmpb.com (va-2-43.ptr.blmpb.com [209.127.231.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE96B606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 05:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE96B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=PgKezFiP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796968508; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=OChGd1GFOjV28GLpuqFCbseqEuwS+hndHShIzHT8LvU=;
 b=PgKezFiPhpS2krmA1z47zNxo+FtdOYpn6LWrAHVnxSgJhctAj0l8TIm5OByHWcI7HxhmlF
 NIV/F8ykq1NOw/96arY2l71qRtn7prY59/hh5lJPxIaPPAGTeEqi8ZGrmIkgDKYigq3Uzq
 vrKHIv2MpndinGo7WQxlmxDzZa3ONatG2ge10O62SU22whfqo3YagitpKXeu922upUENdZ
 c/+ThZIahYlTKZ3McQtaq9+hqUx5yq18mLrR+vUsV2KofBubpiYQ6Wp1HW4Ty2dwzhGwCr
 H8i4PKCrCzNHB1Dmpfdc6yzz+fLCcoDVT6E3OKfDCcm3FoxzaiqgC9HbknfQQw==
Cc: <linux-raid@vger.kernel.org>
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH 0/2] md/raid0: support I/O polling
Message-Id: <4685396b-8c91-43fb-92a5-a0c5d8f90e95@fygo.io>
In-Reply-To: <20261201021717.135003-1-changfengnan@bytedance.com>
X-Original-From: yu kuai <yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Date: Fri, 11 Dec 2026 13:55:03 +0800
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201021717.135003-1-changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b1b903b+107acc+vger.kernel.org+yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
To: "Fengnan Chang" <changfengnan@bytedance.com>, 
	"Song Liu" <song@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, "yu kuai" <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 05:55:06 +0000
Content-Transfer-Encoding: quoted-printable

Hi,

=E5=9C=A8 2026/12/1 10:17, Fengnan Chang =E5=86=99=E9=81=93:
> This series adds bio polling (REQ_POLLED / io_uring IOPOLL) support to
> MD RAID0 and enables the per-cpu bio cache for MD I/O clones.
>
> Patch 1 implements ->poll_bio for MD and enables it for RAID0. A read
> or write that fits within one chunk maps to a single member clone; the

So this set require the whole bio just fit within one chunk, and I don't th=
ink
make much sense. Do you consider how to enable polling in the more common c=
ase?

> original bio's cookie serializes md_poll_bio() with clone completion, so
> the clone is never freed while it is being polled. Splits, preflushes,
> dm-raid I/O and clone allocations that would need the bioset reserve
> fall back to interrupt completion. BLK_FEAT_POLL is stacked from the
> members, so polling is only advertised when every member supports it.
>
> Patch 2 enables BIOSET_PERCPU_CACHE on io_clone_set, as fs_bio_set and
> DM already do.
>
> Testing on v7.4-rc4:
> - checkpatch --strict clean, W=3D1 clean for md.c/raid0.c, built-in and
>    modular (CONFIG_BLK_DEV_MD=3Dm, CONFIG_MD_RAID0=3Dm, CONFIG_DM_RAID=3D=
m)
>    builds for each patch.
> - null_blk/dm: single-chunk IOPOLL with data verification and ftrace
>    checks, cross-chunk IRQ fallback, mixed poll/non-poll members
>    (array does not advertise polling, IOPOLL gets -EOPNOTSUPP),
>    concurrent IOPOLL+IRQ, dm-linear over RAID0, dm-raid fallback,
>    RAID0 over RAID0, RAID0 over dm-linear, raid0 -> raid10 -> raid0
>    takeover under IOPOLL load, 20 build/IO/stop cycles.
> - 2-NVMe RAID0 (Samsung PM1743, 64 KiB chunk, nvme.poll_queues=3D2):
>    queue routing checked with nvme_setup_cmd tracing; member data queue
>    interrupts drop to 0 with IOPOLL.
>
> 4 KiB random direct io_uring, 1 thread pinned to 1 CPU, median of 3
> runs, whole series, IRQ -> IOPOLL:
>
>    randread  QD1:     16,768 ->    17,178 IOPS (+2.4%),  p99  66.0 ->  65=
.3 us
>    randread  QD64:   610,085 ->   825,083 IOPS (+35.2%), p99 146.4 -> 142=
.3 us
>    randread  QD128:  828,321 -> 1,195,359 IOPS (+44.3%), p99 222.2 -> 199=
.7 us
>    randwrite QD1:    115,081 ->   137,347 IOPS (+19.3%), p99   9.9 ->   8=
.5 us
>    randwrite QD64:   561,470 ->   869,556 IOPS (+54.9%), p99 113.2 ->  88=
.6 us
>    randwrite QD128:  756,321 -> 1,225,247 IOPS (+62.0%), p99 171.0 -> 132=
.1 us
>
> Fengnan Chang (2):
>    md/raid0: support I/O polling
>    md: use a per-cpu cache for I/O clones
>
>   drivers/md/md.c    | 84 ++++++++++++++++++++++++++++++++++++++++++++--
>   drivers/md/md.h    |  3 ++
>   drivers/md/raid0.c |  6 +++-
>   3 files changed, 89 insertions(+), 4 deletions(-)
>
>
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

--=20
Thanks,
Kuai
