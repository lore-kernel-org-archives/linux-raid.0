Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924122;
	b=Y006FxK+fVjM4EmOboCZnrdmJ0QDF0c6C8RqXGC7vy0mmmT4AfHh2Tm7ESATJd7PtGW6
	 3ZyBPwWtyyGlhxRQqq9Hcuv4ANe41EwRU134lboDaLdxZTUYTk97wuJF3V9CDXnhtMXKo
	 nrLmj3AC+ZZD89+15Hb8ybOCxm69pjqCI8KWGbVZWea69P1OuAHyEOcH4HH0ewfUWMByM
	 V2gbAX4JyT3lKN/yf53Yhe98F2t1Ez2OPjK+rFvrnTXnvMJsJY0cukKmVflPoHGWyRf1l
	 od7RZM4RBLjJikE2/6tOM/QjS5Nj/+silCznh+xoVHe6r3aixwr6kO/mYHprM2c01dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924122;
	h=DMARC-Filter:DKIM-Signature:Reply-To:To:Cc:Message-Id:Subject:
	 X-Original-From:From:Mime-Version:Content-Type:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Received:In-Reply-To:Date:User-Agent:
	 References;
	bh=5z8cF5NYVsYfoO3U83fCWBcCe5+kLTWuXyEmBYSaCpU=;
	b=MPIgLXEBkAWTS9+AhDMF4zOBUvoJWr2gSY568JTTZTUyX9ovht36euWkzN3Ckg8pGg72
	 ZzKEPlELvwHX9fYRqC5IxKPy5GwBwVZ0pcthlvYyU5YI382CRCrDdAmwgzyToAVpp5hA9
	 27tAuzLKJjR58aIl8L2fb+RYBbH7vpho4N1z/iquNrhcx3rQbmxE6shqnEKM+3YE1jj4X
	 yr4OIO79Nz/kdGqqCCb3mbh8p1hY0XGuyQ7Xj7dglGf+a02ms2I3Xuuo0MGKZqK554es4
	 PftbkU0TaTQszcDEluqNljFn15rKWa2isxaxX0+1n2pV5dgutztrl5U31ZJRYY5ikJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=lnmz6bov;
	arc=none smtp.remote-ip=209.127.231.54
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBEC606A31C
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 03:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBEC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=lnmz6bov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795924113;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=5z8cF5NYVsYfoO3U83fCWBcCe5+kLTWuXyEmBYSaCpU=;
 b=lnmz6bovtr4rHr3etF0RDqncbB1MWt0EAji48sKs+9hbQzoPOVwltgTys6uE3CROlbClQl
 AaKrp3ZZgK1RywvkoGDxoJ7TMeIzTTXwUSIuOpaEihaojVF9ZDQNgOW4QUYMcGVP8tg13q
 PXqTxooqeojot4FN447nMogxjMkHq0wNTY81tO0yBm8fzVkSl1cv7AZoNNp5qhsqbcR3H+
 QDu4YnAKkDlpx+R9wlvs99yu59a0g78+RgCW+EODSg2ZfuQlYu1c+FVdZROm7/5TxUuwK7
 mJTbPCAEWY1v/fxQCfGYzKKXvBiTvMhlHa+EvOfIYeZBYUBuFJAtfvlu3DcVag==
Reply-To: yukuai@fygo.io
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Cc: <linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Message-Id: <3ea7677f-fd7c-4275-878a-a028b571434e@fygo.io>
Subject: Re: [PATCH] md: wait for a single grace period when stopping an array
X-Original-From: yu kuai <yukuai@fygo.io>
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
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b0ba091+797c76+vger.kernel.org+yukuai@fygo.io>
Content-Transfer-Encoding: quoted-printable
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 03:48:32 +0000
In-Reply-To: <20261121-feat-md-export-array-gp-v1-1-b1925100be19@linux.dev>
Date: Sun, 29 Nov 2026 11:48:27 +0800
User-Agent: Mozilla Thunderbird
References: <20261121-feat-md-export-array-gp-v1-1-b1925100be19@linux.dev>

=E5=9C=A8 2026/11/22 7:59, Qiliang Yuan =E5=86=99=E9=81=93:

> When an array is stopped, export_array() takes the members off
> mddev->disks one by one with md_kick_rdev_from_array(), which unlinks a
> member with list_del_rcu() and calls synchronize_rcu() before handing it
> to mddev_unlock() for kobject_del().
>
> Each member thus waits for a full grace period of its own, so stopping
> an array takes one grace period per member, about 6 ms each in a guest,
> with reconfig_mutex held.
>
> Release the serialization resources of all members first, while
> mddev_destroy_serial_pool() still sees the members that need the pool,
> then unlink all members at once with list_splice_init_rcu() and a single
> synchronize_rcu(). Clear rdev->mddev and the sysfs references only after
> the grace period, so a reader walking mddev->disks never finds a member
> that has already been detached.
>
> Stopping an array made of null_blk devices in a guest with 32 vCPUs,
> base and patched kernels alternating over 2 rounds of 3 runs, median of
> the 6 runs and range in parentheses:
>
>    level, disks           before (ms)         after (ms)   change
>    raid0, 16      132.4 (126.3-147.5)   37.7 (34.5-41.4)     -72%
>    raid1, 8         88.5 (86.3-103.1)   43.7 (40.7-45.4)     -51%
>    raid5, 8         98.8 (97.6-107.3)   57.7 (55.0-59.1)     -42%
>    raid10, 8         87.4 (85.0-89.8)   41.7 (37.8-43.9)     -52%
>
> Signed-off-by: Qiliang Yuan<qiliang.yuan@linux.dev>
> ---
>   drivers/md/md.c | 39 +++++++++++++++++++++++++++++----------
>   1 file changed, 29 insertions(+), 10 deletions(-)
Applied

--=20
Thanks,
Kuai
