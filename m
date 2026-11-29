Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928293;
	b=odB2aZc3H6zoEo6ObHYmOM83mKzK+3jNBN6sJjPfJHrFz+rrRrkxkZYNmyexzprpvfrE
	 fc6Zz9PuFQ77G+ft0+v23O6l7wqC8L/RJyl2OGsPM5V99OSBRpZbDwl0OdEmT+xNP/cCx
	 KfBLnbTHyIlORd138JMtDwT/rShaRukquEFiyrdqlV4E+T0ZhQjHUv+UNJx3PdoLI+0Ak
	 92NfsiFEyhwiRY8muS+bc9yiRnA4EkD7LH/+9LYY80EZAjDo2AUvFeigYqBfySsWBGEs7
	 ei847GvsTH/l7787PX/QhHwe6yz84sjMe/L+tEpcfN+R9PzAeJRvCU2MbfvmBySfWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928293;
	h=DMARC-Filter:DKIM-Signature:Subject:References:X-Lms-Return-Path:
	 Received:X-Original-From:To:Cc:Message-Id:Mime-Version:
	 Content-Transfer-Encoding:From:Date:In-Reply-To:User-Agent:Reply-To:
	 Content-Type;
	bh=kpT6HQFsEulQwCsk58SoMnPYr5rBo/+U7yXjhfudRlY=;
	b=Wd/7YYRxKapWwUG5Vy468HlJ1PkwfnFq3frfA3gV4W921da8f7wUKS2FmEamVxaMmLlj
	 w6rKmtC2g3EEYJ6YxxGMRLfhmyxTC8/H6H1AVSPRZdKMDu8rOyAyE287e+dn3KTz0NyMV
	 evZDV9cdWGvBHd+uq3joCVs8AX4w/9r69AL1RWrvbyCvxdcNy6IfgT3Mgrj0VYvhK2x6Y
	 WeEG8LjcfNHKvbXlCrmxs630Psm0+VpTdbfPx8MDkVVKH3VEQEL4Ik5Rkh+W2fIACPMTC
	 OwqARt72UzZrvC3QNdZO7h9wntyXtEdZI1alrbZsXwF6eKp37UtEJZoTiim7dwrmP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=aEhY6uWp;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2769606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 04:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2769606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=aEhY6uWp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795928284;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=kpT6HQFsEulQwCsk58SoMnPYr5rBo/+U7yXjhfudRlY=;
 b=aEhY6uWpypSmXnXDPnSGA2MhfWHw+DsM1rYO+xjgcjxRUymdMKaYIGpySjbOrQDdWH7vBy
 ubvClPJCYO2eJDdGO1WCTeEbTWKFuTsF7a6xkCerrQ+nfaM5yFnKx2DN5Sv2dO8H7jLmXN
 NlUIR8MQ88X01RnNLOvqTlEIAu5XtvGC4ktMOLihiTwMMJJQtYo6H4qTloh0Qvt3ZtNXYq
 puu2z4Rz1+q4VW+3+UqsCoNLUQPxguIMKU+erEjKh108Ku1mRT9uDp+lOnVQI4VPZVmTK8
 4P5MV5wN0X9fsYET2b5SxoYUUMeap3/VDMav04bhS/zTjDXOx693JDSLk7g/Tw==
Subject: Re: [PATCH v2] md/raid10: fix stale bi_offset in sync_request_write()
References: <20261126080632.1598653-1-zhouminqiang2@huawei.com>
X-Lms-Return-Path: <lba+26b0bb0db+cd8901+vger.kernel.org+yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 04:58:02 +0000
X-Original-From: yu kuai <yukuai@fygo.io>
To: "Zhou Minqiang" <zhouminqiang2@huawei.com>, <song@kernel.org>, 
	<artur.paszkiewicz@intel.com>, <shli@kernel.org>, <neilb@suse.com>, 
	<axboe@kernel.dk>, "yu kuai" <yukuai@fygo.io>
Cc: <linux-raid@vger.kernel.org>, <chengzhihao1@huawei.com>, 
	<yangerkun@huawei.com>, <yi.zhang@huawei.com>
Message-Id: <981d54eb-b06e-4ebd-9401-6fae827ad361@fygo.io>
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
From: "yu kuai" <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 12:57:58 +0800
In-Reply-To: <20261126080632.1598653-1-zhouminqiang2@huawei.com>
User-Agent: Mozilla Thunderbird
Reply-To: yukuai@fygo.io
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/11/26 16:06, Zhou Minqiang =E5=86=99=E9=81=93:

> sync_request_write() reuses the bio that completed the resync read (fbio)
> as the source bio of bio_copy_data(). Commit cc57858831e3 ("md/raid10:
> fix data corruption and crash during resync") restored bi_iter.bi_size an=
d
> bi_iter.bi_idx, but missed bi_iter.bi_offset. When bi_offset is non-zero,
> bio_copy_data() starts copying from the middle of the first bvec and
> walks past the end of the bvec table:
>
>      BUG: KASAN: wild-memory-access in bio_copy_data+0x3d4/0x8f0
>      Read of size 1919 at addr 00050880ffff8881 by task md0_raid10/2674
>      CPU: 7 UID: 0 PID: 2674 Comm: md0_raid10 Not tainted
>      Call Trace:
>        bio_copy_data
>        raid10d
>        md_thread
>
> Commit d4aa57a1cac3 ("block: don't bother iter advancing a fully done bio=
")
> added a fast path to bio_advance(): a bio that completes its full length
> returns without calling __bio_advance(), which makes a stale bi_offset
> possible and lets this bug be triggered.
>
> The residue is produced when the block layer splits the resync bio inside
> a merged bvec. The resync bio is built in raid10_sync_request() with a
> series of bio_add_page() calls, and bio_add_page() merges physically
> contiguous pages into one bvec. blk_mq_submit_bio() then passes the bio
> to __bio_split_to_limits(), where bio_may_need_split() checks the merged
> bvec against max_fast_segment_size (4096 bytes on loop), and exceeding
> it forces bio_split_rw() to cut in the middle of the bvec and resubmit
> the remainder. With all 16 resync pages merged into a single bvec:
>
> split 1:  orig 65536 offset=3D0     -> frag 4096 | orig 61440 offset=3D40=
96
> split 2:  orig 61440 offset=3D4096  -> frag 4096 | orig 57344 offset=3D81=
92
> ...
> split 15: orig 8192  offset=3D57344 -> frag 4096 | orig 4096  offset=3D61=
440
> no split: orig 4096  offset=3D61440
>
> After these 15 splits, there is nothing left to cut, so the remaining
> 4096 bytes are submitted as the original bio itself. When it completes,
> blk_update_request() calls bio_advance() with nbytes equal to bi_size,
> which takes the fast path and skips __bio_advance():
>
>      blk_mq_end_request
>        blk_update_request
>          bio_advance(bio, 4096)       /* 4096 =3D=3D bi_size, fast path *=
/
>            bi_size =3D 0                /* bi_offset left at 61440 */
>
> sync_request_write() then resets bi_idx to 0 but keeps bi_offset at
> 61440, so bio_copy_data() starts at offset 61440 of bvec 0 while claiming
> to copy the full 64 KiB, and the crash above follows.
>
> Reuse fbio with bio_reuse() so the iterator always starts at the beginnin=
g
> of the first bvec, and no other field is left stale.
>
> Fixes: cc57858831e3 ("md/raid10: fix data corruption and crash during res=
ync")
> Fixes: d4aa57a1cac3 ("block: don't bother iter advancing a fully done bio=
")
> Signed-off-by: Zhou Minqiang<zhouminqiang2@huawei.com>
> ---
> v2:
>    - use bio_reuse() instead of clearing bi_offset directly
> v1:https://lore.kernel.org/all/20261124060856.559865-1-zhouminqiang2@huaw=
ei.com/
>
>   drivers/md/raid10.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
Applied

--=20
Thanks,
Kuai
