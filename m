Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925859;
	b=WzxZTZAJ9gmp9BTK68KWYFbnYkXJBiixo0oGw5nOTmmEdbrQ2EHWC/gp4wWbu6YBVFqe
	 ui5k/9eHsbk8WmA+LzhtIPb6t/EiIMSmJo8QJ8XJXNj3lm7A4PFaQl4jiljHSTyIr3ahk
	 hReYtvkOmaoZWyWrWYqobn0W5P+DcxiXaSbpy41kccCOjqYKXvKzFqR50BApqLWSuRPuF
	 BapM18MnKy+sCXroLPHmQgSk+QqghC5xKqVhJRyj6660AUaLwL3L2fdgh+DjBxQ/Gc9j8
	 afRkwrfPRR+r4DM+0rX9gofcbhSBlJqO7hs42S36TMac85P7yMohv52LdepEV7D7s5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925859;
	h=DMARC-Filter:DKIM-Signature:Date:Content-Type:Received:User-Agent:
	 Message-Id:In-Reply-To:Content-Transfer-Encoding:X-Lms-Return-Path:
	 Reply-To:Cc:Subject:Mime-Version:References:To:From:X-Original-From;
	bh=ASJuQOd6wIIxt3OIHdI+av9itFUkpM/CPuvvZI0dpnE=;
	b=uDDWi7eyXvMog/nvMutUpyIntOZCd+R1p+1IqCN90di6b7EXn9ahQ9NPIjYmDdu7GJJd
	 6mzMOPa6EsTZIlDFRX9Q6naRLaIVGFVypZFtXuqS8FoGJk28EAwx8Q0FlpXQZI+FzedKe
	 iXn0uhfbAEk909S5Xu1hNaRutgnrM6z0KLGcQ2BgDG30pH1+dxeftukgnlHZf/pJZfi/u
	 35BUwz+4WTv7pzb5aYZIt6hdSGmGag+4+OuerXAL2m5510DwHK0oqRTtcYpRYCTysWF5l
	 ZQ7TFlCUAln+WSpo/I2PRcHNdYyZBt9GZny7Wf3dhTny9qDU8BWQcMxCzf1B+ZDs8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=HGe37jdO;
	arc=none smtp.remote-ip=209.127.231.44
Received: from va-2-44.ptr.blmpb.com (va-2-44.ptr.blmpb.com [209.127.231.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E964E606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 04:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E964E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=HGe37jdO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795925854;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=ASJuQOd6wIIxt3OIHdI+av9itFUkpM/CPuvvZI0dpnE=;
 b=HGe37jdOAakBoo+45kSK/2aCT3541RKrI79spGw6uNv7Cl96Tf9DwkpvT7Nkxdn0ZHhWra
 HpyiYgPuNHLv5a5i59IqmY2u9ieI3s41K7T4n1OL/ZZCT5xYoCWrZfcY2fiju6B6gXkR+B
 Y7vGnxvWEgTNwwM9NsSrVu8929Gkx6nu7qkoHaAR8+goHFDjhVC52h3Kg+ZFLtCM9TrZsx
 RXDFKHW3x8zATdrkySIc8ptkoh2odmgz6i1N21UxKhRHu+/tD7EBQbUWrGb1x1SmctL9Pd
 i872e+bgIU4DUQrueqf0u/OqiymY/SIBFaO29RXY3EMU7wdf9psEh5+SfjD0Kw==
Date: Sun, 29 Nov 2026 12:17:28 +0800
Content-Type: text/plain; charset=UTF-8
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 04:17:32 +0000
User-Agent: Mozilla Thunderbird
Message-Id: <4232814c-d0ea-4532-92da-9c4402e3ce1a@fygo.io>
In-Reply-To: <c6d8950738e77f0b5a44c4e00aa7364395dccdff.1795458253.git.bvanassche@acm.org>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b0ba75d+f6bc06+vger.kernel.org+yukuai@fygo.io>
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <stable@vger.kernel.org>, 
	"Patrick Bernier" <patbernier@google.com>
Subject: Re: [PATCH] md/raid5: Fix out-of-bounds access on non-contiguous NUMA nodes
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <c6d8950738e77f0b5a44c4e00aa7364395dccdff.1795458253.git.bvanassche@acm.org>
To: "Bart Van Assche" <bvanassche@acm.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>

Hi,

=E5=9C=A8 2026/11/24 2:24, Bart Van Assche =E5=86=99=E9=81=93:

> Prevent out-of-bounds array accesses in raid5_wakeup_stripe_thread() and
> __get_priority_stripe() on systems with non-contiguous NUMA node IDs.
> alloc_thread_groups() sized the worker_groups array using
> num_possible_nodes(), which returns the count of possible NUMA nodes.
> However, the array is indexed by cpu_to_group(), which maps to
> cpu_to_node() and returns the raw NUMA node ID.
>
> On systems with non-contiguous NUMA node IDs (e.g. POWER9 with nodes 0
> and 8), num_possible_nodes() returns 2 while cpu_to_node() can return 8,
> causing an out-of-bounds access into conf->worker_groups.
>
> Avoid the following crash when group_thread_cnt is set to any non-zero
> value via sysfs:
>
>    BUG: Unable to handle kernel data access at 0x6f776b6f6f625f73
>    NIP: __list_add_valid+0x2c/0x100
>    LR:  raid5_wakeup_stripe_thread+0x258/0x340 [raid456]
>    Call Trace:
>      raid5_wakeup_stripe_thread+0x258/0x340 [raid456]
>      raid5d+0x2a4/0x9c0 [raid456]
>      md_thread+0x108/0x280 [md_mod]
>
> Use nr_node_ids (the highest possible node ID + 1) so that the array is
> correctly sized for indexing by raw NUMA node ID.
>
> Fixes: 851c30c9badf ("raid5: offload stripe handle to workqueue")
> Cc: stable@vger.kernel.org
> Reported-by: Patrick Bernier <patbernier@google.com>

Since there is not report URL followed by Reported-by, this tag is removed.

> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> ---
>   drivers/md/raid5.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
Applied
>
> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index d52adf81065a..c7b4576b8f91 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -7465,7 +7465,7 @@ static int alloc_thread_groups(struct r5conf *conf,=
 int cnt, int *group_cnt,
>   		*worker_groups =3D NULL;
>   		return 0;
>   	}
> -	*group_cnt =3D num_possible_nodes();
> +	*group_cnt =3D nr_node_ids;
>   	size =3D sizeof(struct r5worker) * cnt;
>   	workers =3D kcalloc(size, *group_cnt, GFP_NOIO);
>   	*worker_groups =3D kzalloc_objs(struct r5worker_group, *group_cnt,

--=20
Thanks,
Kuai
