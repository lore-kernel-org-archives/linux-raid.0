Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963205;
	b=aU0/CrocTHHqX5/vrnx3fiCb7xl3eGs77M4Z705jE3Km/6zpsaFuQk59bVXXemLW7wLL
	 UMmIFC1VOr8Xmb1EComsj6M4tYHkEKtlSzSllAXgZycOOoORtagXNDO0zdbKlZsC0cM/i
	 /JzXUNkGOZt7sXNV9aZ/QnnePItI4W1CTqjoBBEncullgrEKd84WXyt3o2DxdtbOHckYs
	 B4xsRa+AwLMNUjBC9XCC8V4FaEJzLog6BHDsQVFFpOBY3Vbnxxvr97p2BI0DDM0dOlMBx
	 zd7FlaiyBsVY4W2EfWuf2N2UYoQuU8S6QDNjCHN3Y1tsL4sVIjg/rTiqj9bObUDbVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963205;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:X-Lms-Return-Path:Cc:From:
	 Date:In-Reply-To:To:Content-Transfer-Encoding:Received:References:
	 Content-Type:Reply-To:Subject:Message-Id:X-Original-From:User-Agent;
	bh=stWDCB1UaUTHSOBS54KnVwVbml3vw6el107O6ctBqPE=;
	b=QLdnC2gFIbJUp927p9b47oaUmrvOIYSlbONH+o2DNxMPkPd6Sb+m7VabHvy6a7mvsqmf
	 5fTkMNTfLlLo+cgrAHiWZsUCCXHIVN8nPeJN6QDxoSHrJhn/2cE5YH/MY76CvxB7iysvi
	 swmR9QmHYXaXUDw12pyFXUV1e6CQvX9JNVA8OlemApo3A+u3ipN5SJrh3W4bln/ofcp+s
	 lew74dwFpFnkM+/ysCfb9ZWOD+cEJe1KV84UzGv18nb/1phr3tBeKaTzxnD1aEr29Cqb1
	 4r3jxmWj0NRj/RGE74QnKS0nDf1NF7crs82nqID8ZDfcJS8wbjr5Av1bTUUOCls2rVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=kAkIWAIh;
	arc=none smtp.remote-ip=209.127.231.46
Received: from va-2-46.ptr.blmpb.com (va-2-46.ptr.blmpb.com [209.127.231.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FC0606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 04:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=kAkIWAIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796963200; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=stWDCB1UaUTHSOBS54KnVwVbml3vw6el107O6ctBqPE=;
 b=kAkIWAIhKVWvFh1Ry+jtERyHxSM2hBbAeytabb2//6iIcweEAHwIaxgT6+PtMOzc+FMel9
 DkeC6UADDiDcOMiZFhPeLrRSNB7YphoMYVWpZMASZGfDBSzxisz+UUqnkquMGnwTOTquOc
 iP5fI2qM79W/Gk2WG8+1x5FtoXOqCHxhSnpyBEKbBnglPurctaXEKPH2hVwJqJUlncBtPN
 uNU1jU2tINKDHNg7t1eXcPBON4J2TPLQmhrvfRNFNI9WNTSHCkjH7PZuUjscNUTa/poRtf
 FCMizEVnVleI0VXh9Jv2cJF/to4sgl4XOXu1QMPslbT/+E9Yijgi2d9+QMnmTA==
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1b7b7f+d39736+vger.kernel.org+yukuai@fygo.io>
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Tomasz Majchrzak" <tomasz.majchrzak@intel.com>, 
	"Shaohua Li" <sh.li@alibaba-inc.com>, <linux-raid@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "yu kuai" <yukuai@fygo.io>
Date: Fri, 11 Dec 2026 12:26:34 +0800
In-Reply-To: <20261204150028.170721-1-mc@raidlab.org>
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 04:26:38 +0000
References: <20261204150028.170721-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8
Reply-To: yukuai@fygo.io
Subject: Re: [PATCH] md/raid5-ppl: flush the member disks for a flush request
Message-Id: <e7809bd2-dde7-4268-970c-fa2a27bb4a83@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
User-Agent: Mozilla Thunderbird

=E5=9C=A8 2026/12/4 23:00, Miroslav Cimerman =E5=86=99=E9=81=93:

> With PPL, ppl_handle_flush_request() completes an empty flush at once
> and clears REQ_PREFLUSH on a write with data. Neither sends a flush to
> the member disks. Commit 1532d9e87e8b ("raid5-ppl: PPL support for disks
> with write-back cache enabled") did this because "PPL assures all data
> is flushed to disk at request completion". PPL does not do that in two
> cases:
>
> - handle_stripe_clean_event() completes the write bios before
>    log_stripe_write_finished() starts the PPL flush of the members.
> - A stripe whose parity disk is not in sync, for example on a degraded
>    array, gets no PPL entry, and PPL starts no flush for it.
>
> In both cases, an fsync can return while the data is still in the
> volatile caches of the members, and a power failure loses it.
>
> Remove ppl_handle_flush_request(). Flush requests then go to
> md_flush_request(), the same path that raid5 without a log uses.
>
> Found with FuzzyRAID, a fault injection tester for RAID.
>
> Fixes: 1532d9e87e8b ("raid5-ppl: PPL support for disks with write-back ca=
che enabled")
> Cc:stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> Reproduced on md-7.5 with null_blk members that have a volatile cache:
> a degraded RAID5 with PPL, a 4 KiB O_DIRECT write and fsync to a stripe
> whose parity disk is missing, then a power-off of the members. Without
> this patch, the block reads back zeros. With it, the block keeps the
> new data.
>
> The cost is one more flush per member disk per flush request, the same
> as on raid5 without a log.
>
> Prepared with help from an LLM.
>
>   drivers/md/raid5-log.h |  3 ---
>   drivers/md/raid5-ppl.c | 10 ----------
>   2 files changed, 13 deletions(-)
Applied

--=20
Thanks,
Kuai
